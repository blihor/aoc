import { describe, it } from "node:test";
import assert from "node:assert";
import { countSquares } from "./03_foggy_forest.ts";

describe("03-foggy-forest part 1", () => {
  it("1", () => {
    const samples = [
      `
#...#
.....
.....
.....
#...#
`.trim(),
`
.#..#
.....
.....
.#..#
.....
`.trim(),
`
.....
.....
.##..
.##..
.....
`.trim(),
`
#.###
.##.#
##.##
.#.#.
.##.#
`.trim()
    ];

    for (const sample of samples) {
      const map = sample.split("\n");
      const count = countSquares(map);
      assert.equal(count, 1);
    }
  });

  it("2", () => {
    const samples = [
      `
#..#
.##.
.##.
#..#
`.trim(),
`
#...#
.....
..#.#
.....
#.#.#
`.trim(),
`
#...#..
.......
..#...#
.......
#...#..
.......
..#...#
`.trim(),
`
.##..
.##.#
.....
#.##.
..##.
`.trim()
    ];

    for (const sample of samples) {
      const map = sample.split("\n");
      const count = countSquares(map);
      assert.equal(count, 2);
    }
  });

  it("5", () => {
    const sample = 
      `
#.#.#
.....
#.#.#
.....
#.#.#
`.trim();

    const map = sample.split("\n");
    const count = countSquares(map);
    assert.equal(count, 5);
  });
  it("30", () => {
    const sample = 
      `
#####
#####
#####
#####
#####
`.trim();

    const map = sample.split("\n");
    const count = countSquares(map);
    assert.equal(count, 30);
  });
});
