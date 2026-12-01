import fs from "node:fs/promises";
import { type Comparator, Heap } from "./dsa/heap.ts";

const args = process.argv.slice(2);
const mode = args[0];
const part = args[1];

const content = await fs.readFile(`inputs/01.${mode}`, "utf-8");
const input = content
  .trim()
  .split("\n")
  .map(Number);

const entryCountMap = new Map<number, number>();

for (const id of input) {
  if (!entryCountMap.has(id)) entryCountMap.set(id, 0);

  const qty: number = entryCountMap.get(id);
  entryCountMap.set(id, qty + 1);
}

const comp: Comparator<number[]> = (a: number[], b: number[]) => {
  const res = a[1] > b[1] ? 1 : a[1] < b[1] ? - 1 : 0;

  return part == 1 ? res : -res;
};
const heap: Heap<number[]> = new Heap<number[]>(comp);
heap.fromArray([...entryCountMap.entries()]);

let res = 1;
for (let i = 0; i < 3; i++) {
  const key = heap.pop();
  if (key) res *= key[0];
}

console.log(res);
