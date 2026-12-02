# Jurnal Proses — Tugas 10

## Setup Nginx & multi-instance

- Kendala saat konfigurasi upstream:
  - `proxy_pass` masih berisi placeholder `__ISI_NAMA_UPSTREAM__`.
    - Solusi: diganti sesuai nama upstream yaitu `http://app_backend`.
  - `load_test.py` error `IndentationError` karena baris `# with semaphore:`.
    - Solusi: `with semaphore:` di-uncomment, loop `join` per batch dihapus agar concurrency dibatasi semaphore.
  - Saat scale-up, `app4` tidak ikut menerima request padahal container sudah jalan.
    - Penyebab: `nginx.conf` hanya dibaca saat nginx start, `up -d` tidak me-restart nginx.
    - Solusi: `docker compose restart nginx`.

## Hasil Load Test Horizontal (3 instance)

![Load test 3 instance](bukti/3_instances.png)

#### Distribusi request per instance:

| Instance  | Jumlah request |
| --------- | -------------- |
| app1      | 100            |
| app2      | 100            |
| app3      | 100            |
| **Total** | **300**        |

- ERROR: 0, durasi: 2,62 detik.

## Hasil Setelah Scale-up (4 instance)

![Docker compose ps 4 instance](bukti/4_instances.png)

#### Distribusi request per instance:

| Instance  | Jumlah request |
| --------- | -------------- |
| app1      | 75             |
| app2      | 75             |
| app3      | 75             |
| app4      | 75             |
| **Total** | **300**        |

- ERROR: 0, durasi: 1,07 detik.

## Hasil Vertical Scaling (1 instance besar)

![Docker compose ps vertical](bukti/vertical.png)

#### Distribusi request per instance:

| Instance  | Jumlah request |
| --------- | -------------- |
| app1      | 300            |
| **Total** | **300**        |

#### Perbandingan Horizontal vs Vertical

| Skenario   | Instance | Resource    | Durasi | ERROR |
| ---------- | -------- | ----------- | ------ | ----- |
| Horizontal | 3        | default     | 2,62 s | 0     |
| Horizontal | 4        | default     | 1,07 s | 0     |
| Vertical   | 1        | 2 CPU, 1 GB | 4,08 s | 0     |

- Latensi/kegagalan dibanding horizontal: vertical paling lambat dengan durasi (4,08 s) karena semua request menumpuk di satu instance, meski tidak ada kegagalan pada 300 request.

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
| ------- | ------- | --------------------- | ---------------------- | ------------------------------------------ |

| 01-12-2026 | Gemini | Studi kasus: Situs web tiket konser "TicketGo" mogok total karena tidak mampu menangani lonjakan 1 juta pengguna dalam 1 menit saat penjualan tiket dibuka (fenomena thundering herd). Server tunggal mereka kehabisan koneksi dan CPU 100% dalam hitungan detik. Mengapa fenomena thundering herd bisa terjadi dan bagaimana load balancing bisa membantu? | Mengapa Fenomena Thundering Herd Bisa Terjadi? 1. Pemicu serentak pada satu waktu 2.Single point of failure dan kapasitas terbatas 3. Kontensi sumber daya dan lock 4. Kurangnya lapisan penyangga. Membantu dengan Distribusi trafik horizontal, Isolasi kegagalan (health check), Terminasi koneksi dan buffering, Integrasi dengan proteksi lonjakan. | Dipahami |

| 02-12-2026 | Gemini | "Uraikan cara kerja Cloud Auto-Scaling (misalnya AWS Auto Scaling Group) dalam menggantikan scale-up manual di Docker Compose melalui kolaborasi Metric Collector, Auto-Scaler, dan Health Check." | pengertian tentang Metric Collector, Auto-Scaler, dan Health Check | Menggunakan penjelasan alur kerja ketiga komponen sebagai landasan teori |
