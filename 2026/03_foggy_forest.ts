import fs from "node:fs/promises";

const args = process.argv.slice(2);
const part = args[0];

const content: string = await fs.readFile(`inputs/03.in`, "utf-8");
const forestMap = content.trim().split("\n");

export function countSquares(map: string[], rotated: boolean = false): number {
  const h = map.length;
  const w = map[0].length;
  let count = 0;
  for (let y = 0; y < h - 1; y++) {
    for (let x = 0; x < w - 1; x++) {
      if (map[y][x] != "#") continue;
      for (let i = 1; y + i < h && x + i < w; i++) {
        const ny = y + i;
        const nx = x + i;
        if (map[y][nx] == "#" && map[ny][x] == "#" && map[ny][nx] == "#") count += 1;
      }
    }
  }

  return count;
}

if (part == 1) {
  const count = countSquares(forestMap);
  console.log(count);
}
