fn main() {
    cxx_build::bridge("src/main.rs")
        .file("src/blobstore.cc")
        .std("c++20")
        .compile("rust-cxx-playground");

    println!("cargo:rerun-if-changed=src/blobstore.cc");
    println!("cargo:rerun-if-changed=include/blobstore.h");

    // A different way to build and link the C++ library.
    // That does not use cxx or cc is to execute the build and link commands manually.
    // You can find those commands in the script build-lib.sh
    // println!("cargo:rustc-link-search=src/build-lib");
    // println!("cargo:rustc-link-lib=static=blobstore");
}
