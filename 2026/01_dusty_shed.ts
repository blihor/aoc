import fs from "node:fs/promises";
import { type Comparator, Heap } from "./dsa/heap.ts";

const args = process.argv.slice(2)
const mode = args[0]
const content = await fs.readFile(`inputs/01.${mode}`, "utf-8")
const input = content
  .trim()
  .split("\n")
  .map(Number)
