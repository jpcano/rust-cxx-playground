#!/bin/sh

# remove output folders to have a clean environment
rm -rf build-lib
rm -rf rust-cxx-playground

# create the empty folders with the proper structure
mkdir build-lib
mkdir -p rust-cxx-playground/include
mkdir -p rust-cxx-playground/src
mkdir -p rust-cxx-playground/rust

# Copy the straightforward C++ header file
cp ../include/blobstore.h rust-cxx-playground/include/blobstore.h

# Generate C++ bindings for Rust boundary
cxxbridge --header > rust-cxx-playground/rust/cxx.h
cxxbridge main.rs --header > rust-cxx-playground/src/main.rs.h
cxxbridge main.rs  > rust-cxx-playground/src/main.rs.cc

# Compile the generated C++ bindings
gcc -I. -I./rust-cxx-playground -c rust-cxx-playground/src/main.rs.cc -o build-lib/main.rs.cc.o
# Compile the straighforward C++ API
gcc -I. -I./rust-cxx-playground -c blobstore.cc -o build-lib/blobstore.cc.o

# Link the object files to create a static library
ar rcs build-lib/libblobstore.a build-lib/main.rs.cc.o build-lib/blobstore.cc.o