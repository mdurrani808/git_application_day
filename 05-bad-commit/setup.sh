#!/bin/bash

rm -rf exercise/
git -c init.defaultBranch=master init exercise
cd exercise || exit 1

touch file1
git add file1
git commit -m "File1"

touch file2
git add file2
git commit -m "File2"

touch badfile
git add badfile
git commit -m "File3"

touch file4
git add file4
git commit -m "File4"

touch file5
git add file5
git commit -m "File5"

echo ""
echo "Setup complete. cd into exercise/ to begin."
