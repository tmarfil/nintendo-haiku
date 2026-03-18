#!/usr/bin/env python3
# /// script
# requires-python = ">=3.10"
# ///
"""Pick a random Nintendo haiku from the collection."""

import random
from pathlib import Path

haiku_dir = Path(__file__).parent.parent / "haikus"
letter = random.choice("ABCDEFGHIJKLMNÑOPQRSTUVWXYZ")
haiku_file = haiku_dir / f"{letter}.txt"

print(f"--- {letter} ---")
print(haiku_file.read_text())
