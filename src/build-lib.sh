#!/bin/sh

rm -rf build-lib
rm -rf cxx-playground
mkdir build-lib
mkdir -p cxx-playground/include
mkdir -p cxx-playground/src
mkdir -p cxx-playground/rust
cp ../include/* cxx-playground/include
cxxbridge --header > cxx-playground/rust/cxx.h
cxxbridge main.rs --header > cxx-playground/src/main.rs.h
cxxbridge main.rs  > cxx-playground/src/main.rs.cc  
gcc -I. -I./cxx-playground -c cxx-playground/src/main.rs.cc -o build-lib/main.rs.cc.o
gcc -I. -I./cxx-playground -c blobstore.cc -o build-lib/blobstore.cc.o
ar rcs build-lib/libblobstore.a build-lib/main.rs.cc.o build-lib/blobstore.cc.o