#!/bin/bash

rm -rf exercise/
git -c init.defaultBranch=master init exercise
cd exercise || exit 1

touch file1
git add file1
git commit -m "A: project start"

touch file2
git add file2
git commit -m "B: add second file"

touch file3
git add file3
git commit -m "C: add third file"

touch file4
git add file4
git commit -m "D: add fourth file"

git checkout HEAD~3

echo ""
echo "Setup complete. cd into exercise/ to begin."
