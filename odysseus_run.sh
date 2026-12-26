#!/usr/bin/env bash

# 1. Pindah ke direktori project
cd ~/odysseus || exit

# 2. Jalankan perintah di dalam environment nix-shell secara otomatis
nix-shell --run "
    echo '=== Mengaktifkan Virtual Environment ==='
    source venv/bin/activate

    echo '=== Menjalankan Uvicorn Server ==='
    python -m uvicorn app:app --host 127.0.0.1 --port 7000
"
