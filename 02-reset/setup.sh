#!/bin/bash

rm -rf exercise/
git -c init.defaultBranch=master init exercise
cd exercise || exit 1

for i in {1..10}; do
    echo "$i" > "$i.txt"
    git add "$i.txt"
    git commit -m "$i"
done

echo ""
echo "Setup complete. cd into exercise/ to begin."
