#!/usr/bin/env bun
import { readFileSync } from "fs";
import { join, dirname } from "path";

const letters = "ABCDEFGHIJKLMNÑOPQRSTUVWXYZ";
const letter = letters[Math.floor(Math.random() * letters.length)];
const haikuDir = join(dirname(import.meta.filename), "..", "haikus");
const haiku = readFileSync(join(haikuDir, `${letter}.txt`), "utf-8");

console.log(`--- ${letter} ---`);
console.log(haiku);
