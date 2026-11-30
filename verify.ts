// Recomputes a rare gif's Merkle root from the file, to check it against the root on its receipt
// (https://gifs.bot-boyz.biz/r/<series>/<no>.svg). Standalone: WebCrypto only, so `bun verify.ts my.gif`, `deno run
// --allow-read verify.ts my.gif` or `node verify.ts my.gif` (Node 23+) all run it.
//
// The root is RFC 6962's Merkle tree hash over the gif's leaves in order: the header (every byte before the first
// frame), then each frame block (a graphic control extension through the end of its image data). The trailer (0x3B)
// is left out. A leaf hashes as SHA-256(0x00 ‖ bytes), a node as SHA-256(0x01 ‖ left ‖ right), splitting n leaves at
// the largest power of two below n. It prints the root, the frame count and how many frames repeat another.
import { readFile } from "node:fs/promises"

const sha256 = async (bytes: Uint8Array<ArrayBuffer>) => new Uint8Array(await crypto.subtle.digest("SHA-256", bytes))

const tagged = (tag: number, ...parts: Array<Uint8Array>) => {
  const out = new Uint8Array(1 + parts.reduce((n, p) => n + p.length, 0))
  out[0] = tag
  let offset = 1

  for (const part of parts) {
    out.set(part, offset)
    offset += part.length
  }

  return out
}

const treeHash = async (leaves: Array<Uint8Array>): Promise<Uint8Array> => {
  if (leaves.length === 1) return leaves[0]!
  let split = 1

  while (split * 2 < leaves.length) split *= 2

  return sha256(tagged(0x01, await treeHash(leaves.slice(0, split)), await treeHash(leaves.slice(split))))
}

const toHex = (bytes: Uint8Array) => Array.from(bytes, (b) => b.toString(16).padStart(2, "0")).join("")

/** The offset just past the data sub-blocks starting at `offset`. */
const skipSubBlocks = (gif: Uint8Array, offset: number) => {
  while (gif[offset] !== 0) {
    if (offset >= gif.length) throw new Error("truncated sub-blocks")
    offset += gif[offset]! + 1
  }

  return offset + 1
}

/** Splits a GIF89a into its header and frame blocks; throws if it isn't one. */
export const split = (gif: Uint8Array) => {
  if (new TextDecoder().decode(gif.subarray(0, 6)) !== "GIF89a") throw new Error("not a GIF89a")

  if (gif[gif.length - 1] !== 0x3b) throw new Error("no trailer")
  const packed = gif[10]!
  let offset = 13 + (packed & 0x80 ? 3 * 2 ** ((packed & 0x07) + 1) : 0)
  let headerEnd: number | undefined
  let frameStart: number | undefined
  const frames: Array<Uint8Array> = []

  while (offset < gif.length - 1) {
    const introducer = gif[offset]!

    if (introducer === 0x21 && gif[offset + 1] === 0xf9) {
      headerEnd ??= offset

      if (frameStart !== undefined) throw new Error("a graphic control extension without its image")
      frameStart = offset
      offset = skipSubBlocks(gif, offset + 2)
    } else if (introducer === 0x21) {
      if (headerEnd !== undefined) throw new Error("an extension between frames")
      offset = skipSubBlocks(gif, offset + 2)
    } else if (introducer === 0x2c) {
      if (frameStart === undefined) throw new Error("an image without a graphic control extension")
      const local = gif[offset + 9]!
      offset += 10 + (local & 0x80 ? 3 * 2 ** ((local & 0x07) + 1) : 0)
      // The LZW minimum code size, then the data.
      offset = skipSubBlocks(gif, offset + 1)
      frames.push(gif.subarray(frameStart, offset))
      frameStart = undefined
    } else {
      throw new Error(`unexpected byte 0x${introducer.toString(16)} at ${offset}`)
    }
  }

  if (headerEnd === undefined || frames.length === 0) throw new Error("no frames")

  return { header: gif.subarray(0, headerEnd), frames }
}

export const verify = async (gif: Uint8Array) => {
  const { header, frames } = split(gif)
  const frameHashes = await Promise.all(frames.map((frame) => sha256(tagged(0x00, frame))))
  const root = await treeHash([await sha256(tagged(0x00, header)), ...frameHashes])
  const distinct = new Set(frameHashes.map(toHex)).size

  return { root: toHex(root), frames: frames.length, duplicates: frames.length - distinct }
}

if (import.meta.main) {
  const path = process.argv[2]

  if (path === undefined) {
    console.error("usage: verify.ts <file.gif>")
    process.exit(2)
  }

  console.log(JSON.stringify(await verify(new Uint8Array(await readFile(path))), null, 2))
}
