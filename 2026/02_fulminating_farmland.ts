import fs from "node:fs/promises";
import { it } from "node:test";
import assert from "node:assert";

const args = process.argv.slice(2);
const mode = args[0];
const part = args[1];

let instructions = await fs.readFile(`inputs/02.in`, "utf-8");

const waypoints = "roygbv";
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

function rearrange(instructions: string): string {
  let instValues = [];
  for (const inst of instructions.trim()) {
    let value = waypointsMap.get(inst);
    assert.notEqual(value, undefined);

    value = value == 0 ? 6 : value;
    instValues.push(value);
  }

  for (let i = 1; i < instValues.length; i++) {
    for (let j = i; j > 0 && instValues[j] > instValues[j-1]; j--) {
      [instValues[j], instValues[j-1]] = [instValues[j-1], instValues[j]];
    }
  }

  let rearrenged = "";
  const wayipointsCount = waypoints.length;
  for (const value of instValues) {
    rearrenged += waypoints[value%wayipointsCount];
  }

  return rearrenged;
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
  it("rybryb", () => {
    const rearranged = rearrange("rybryb");
    assert.equal(rearranged, "rrbbyy");
    const distance = getDistance(rearranged);
    assert.equal(distance, 32);
  });
}

if (mode == "test") {
  test();
} else {
  if (part == 2) {
    instructions = rearrange(instructions);
  }
  const distance = getDistance(instructions);
  console.log(distance);
}
