# Jurnal Proses — Tugas 11

## Pemilihan skenario otomasi

- Skenario dipilih & alasan: Skenario yang dipilih ialah **1. Backup otomatis terjadwal** karena untuk mengamankan file operasional penting (`/data/penting`, seperti `laporan.txt` dan `menu.csv`) menggunakan `rsync` dan `cron` ke direktori tujuan ber-timestamp (`/data/backup/backup-YYYYMMDD-HHMMSS`) secara berkala dan pembersihan backup jika lebih dari 7 hari.

## Kendala saat build/run

- Saat pertama kali di run, terjadi error `exec ./provision.sh: no such file or directory` karena ada kesalahan sedikit pada kode.

## Bukti otomasi berjalan

- Ringkasan hasil (detail lengkap di folder bukti/): Simulasi berhasil dijalankan dengan bukti seperti berikut.
  ![Hasil](bukti/bukti%20simulasi.png)

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
| ------- | ------- | --------------------- | ---------------------- | ------------------------------------------ |
| ...     | ...     | ...                   | ...                    | ...                                        |
