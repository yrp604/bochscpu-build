#!/bin/sh

set -e
set -x

# a branch, tag or full commit hash, a shallow fetch can't resolve
# abbreviated hashes
if [ -z "$BOCHS_REV" ]
then
    BOCHS_REV="HEAD"
fi

# fetch just the revision being built instead of the whole history
git init -q Bochs

cd Bochs

git fetch -q --depth 1 https://github.com/bochs-emu/Bochs.git "$BOCHS_REV"
git checkout -q FETCH_HEAD

cp ../conf/.conf* bochs/
cp -r ../bochscpu bochs/instrument

git apply --ignore-whitespace ../patches/*.patch

# .git is removed below, record which upstream commit this tree is from. It
# ships in the artifact as bochs/BOCHS_COMMIT
git rev-parse HEAD > bochs/BOCHS_COMMIT

rm -rf .git
