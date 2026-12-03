#!/usr/bin/env sh

rm -rf .clj-kondo/.cache
echo "Cache uninitialized, no reported warnings:"
clj-kondo --lint src/bug/foo.cljs

echo ""
echo "Analyzing required namespace:"
clj-kondo --lint src/bug/bar.cljs

echo ""
echo "-----"
echo ""
echo "Cache initialized, clj-kondo report :unresolved-var warning instead of :unresolved-symbol"
clj-kondo --lint src/bug/foo.cljs