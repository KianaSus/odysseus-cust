{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  # Daftar paket yang akan dimasukkan ke dalam shell
  buildInputs = with pkgs; [
    python3
    stdenv.cc.cc.lib # Ini yang menyediakan libstdc++.so.6
    zlib             # Sering dibutuhkan oleh numpy/pandas
    glib             # Sering dibutuhkan oleh modul AI/Image
  ];

  # Mengekspor path library agar terbaca oleh wheel dari pip
  shellHook = ''
    export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath [
      pkgs.stdenv.cc.cc.lib
      pkgs.zlib
      pkgs.glib
    ]}:$LD_LIBRARY_PATH
    
    echo "======================================"
    echo "NixOS Python Environment Ready!"
    echo "======================================"
  '';
}
