import fs from "node:fs/promises";
import { it } from "node:test";
import assert from "node:assert";

const args = process.argv.slice(2);
const mode = args[0];
const part = args[1];

const instructions = await fs.readFile(`inputs/02.in`, "utf-8");

const waypointsMap = new Map([
  ["r", 0],
  ["o", 1],
  ["y", 2],
  ["g", 3],
  ["b", 4],
  ["v", 5],
])

function getDistance(instructions: string): number {
  let currentPos = waypointsMap.get("r");
  let waypointsNum: number = waypointsMap.size;
  let distance = 0;
  for (const inst of instructions.trim()) {
    const dest = waypointsMap.get(inst);
    assert.notEqual(dest, undefined);
    const traveledDistance = currentPos < dest ? dest - currentPos : waypointsNum - currentPos + dest;
    distance += traveledDistance;
    currentPos = dest;
  }

  return distance;
}

function test() {
  it("obbvb", () => {
    const distance = getDistance("obbvb");
    assert.equal(distance, 16);
  });
  it("roygbv", () => {
    const distance = getDistance("roygbv");
    assert.equal(distance, 11);
  });
  it("vbgyor", () => {
    const distance = getDistance("vbgyor");
    assert.equal(distance, 30);
  });
  it("vvvvvv", () => {
    const distance = getDistance("vvvvvv");
    assert.equal(distance, 35);
  });
}

if (mode == "test") {
  test();
} else {
  const distance = getDistance(instructions);
  console.log(distance);
}
