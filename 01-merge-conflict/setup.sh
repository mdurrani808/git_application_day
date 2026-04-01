#!/bin/bash

rm -rf exercise/
git -c init.defaultBranch=master init exercise
cd exercise || exit 1

touch greeting.txt
git add greeting.txt
git commit -m "Add file greeting.txt"

echo "hello" > greeting.txt
git add greeting.txt
git commit -m "Add content to greeting.txt"

git checkout -b merge-conflict-branch1
echo "This is a relevant fact" > file.txt
git add file.txt
git commit -m "add relevant fact"

git checkout master
echo "This is an indispensable truth!" > file.txt
git add file.txt
git commit -m "add indispensable truth!"

echo ""
echo "Setup complete. cd into exercise/ to begin."
