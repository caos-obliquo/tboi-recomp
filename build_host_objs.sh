#!/bin/sh
set -e
cd "$(dirname "$0")"
clang --target=x86_64-linux-gnu -O1 -c lifted/0x004223a0.ll -o remill-harness/0x004223a0.host.o
clang --target=x86_64-linux-gnu -O1 -c lifted/0x00430a60.ll -o remill-harness/0x00430a60.host.o
clang --target=x86_64-linux-gnu -O1 -c lifted/0x004d5850.ll -o remill-harness/0x004d5850.host.o
clang --target=x86_64-linux-gnu -O1 -c lifted/0x004431a0.ll -o remill-harness/0x004431a0.host.o
clang --target=x86_64-linux-gnu -O1 -c lifted/0x0040a300.ll -o remill-harness/0x0040a300.host.o
clang --target=x86_64-linux-gnu -O1 -c lifted/0x00416840.ll -o remill-harness/0x00416840.host.o
clang --target=x86_64-linux-gnu -O1 -c lifted/0x006b3500.ll -o remill-harness/0x006b3500.host.o
echo ALL_HOST_OBJ_OK
