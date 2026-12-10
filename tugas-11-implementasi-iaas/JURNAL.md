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
| 10 Desember 2026 | Gemini | *"Uraikan secara mendalam prinsip Shared Responsibility Model di dalam IaaS berdasarkan standar NIST SP 800-145, lalu sertakan contoh nyata aktivitas operasional yang menjadi kewajiban consumer dibandingkan cloud provider pada studi kasus aplikasi web."* | Pemetaan batas wewenang antara penyedia *cloud* (mengelola lapisan *hypervisor*/virtualisasi hingga perangkat keras fisik) dan *consumer* (mengurus lapisan sistem operasi, *runtime*, aplikasi, serta data) merujuk pada NIST SP 800-145. | Diolah sebagai landasan argumentasi. Untuk membuktikan bahwa implementasi otomasi *backup* pada server Ubuntu 22.04 tergolong layanan IaaS, bukan PaaS maupun SaaS. |
| 10 Desember 2026 | Gemini | *"Bandingkan tiga tipe storage pada IaaS (Block Storage, File Storage, dan Object Storage) ditinjau dari struktur arsitektur, metode akses, kecepatan latensi, serta beri masing-masing dua contoh skenario riil beserta produk layanannya di AWS dan GCP."* | Komparasi teknis antara *Block Storage* (Amazon EBS), *File Storage* (Amazon EFS), dan *Object Storage* (Amazon S3) mencakup skenario pemakaian ideal dan efisiensi ongkos penyimpanannya. | diterapkan pada poin ke 3 utnuk menyusun rekomendasi pemakaian Amazon EBS (gp3) bagi penyimpanan OS/arsip *backup* sementara serta Amazon S3 untuk retensi jangka panjang dalam simulasi *deployment cloud*. |
| 10 Desember 2026 | Gemini | *"Simulasikan tahapan siklus hidup pembuatan instance VM di cloud mulai dari penentuan image sampai proses terminate, kemudian jabarkan komponen biaya tersembunyi apa saja yang kerap terabaikan ketika instance dalam kondisi Stopped."* | Penjabaran alur *provisioning* VM (memilih *image*, *instance type*, konfigurasi jaringan, *storage*, dan *user data script*) berikut rincian tarif *On-Demand* serta komponen tagihan yang tetap aktif saat status *Stopped* (seperti alokasi disk EBS dan IP publik). | Dirangkai ulang menjadi penjelasan dan kalkulasi perkiraan kebutuhan spesifikasi serta ongkos *deployment*. |
