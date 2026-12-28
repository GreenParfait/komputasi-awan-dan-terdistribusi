# Jurnal Proses — Tugas 12

## Platform PaaS dipilih
- **Nama platform & alasan:** Kelompok kami menggunakan **PythonAnywhere**. Alasannya karena platform ini langsung mendukung aplikasi berbasis Python/Flask, pengaturan WSGI dan direktori kode cukup sederhana lewat antarmuka web, serta bisa dipakai tanpa harus mendaftarkan kartu kredit.

## Langkah Konfigurasi di Dashboard Platform
1. Mendaftarkan akun gratis di PythonAnywhere, lalu masuk ke menu **Web** untuk membuat aplikasi web baru berbasis Flask.
2. Menyalin repositori GitHub `komputasi-awan-dan-terdistribusi` ke lingkungan PythonAnywhere hingga file proyek berada di path `/home/greenparfait/komputasi-awan-dan-terdistribusi/tugas-12-implementasi-paas/app`.
3. Mengubah pengaturan **Code > Source code** di halaman konfigurasi agar menunjuk ke folder `app` tersebut.
4. Menginstal library yang dibutuhkan sesuai isi `requirements.txt` (`flask==3.0.3` dan `gunicorn==22.0.0`).
5. Mengeklik tombol **Reload greenparfait.pythonanywhere.com** supaya seluruh konfigurasi aktif dan aplikasi mulai berjalan.
6. Memantau masa aktif aplikasi (*Best before date*). Dari dashboard terlihat layanan aktif sampai **14 Januari 2027**, sehingga perlu diperpanjang rutin per bulan lewat tombol *Run until 1 month from today* agar situs tidak nonaktif saat proses penilaian.

## Kendala saat deploy
- Error build/start yang ditemui dan cara mengatasinya: ...

## Link aplikasi aktif
- ...

## Bukti Deployment

**1. Dashboard Konfigurasi PythonAnywhere**
![Dashboard PythonAnywhere](bukti/dashboard.png)

**2. Halaman Utama Aplikasi (`FoodGo - Kelompok Jus Cihuy`)**
![Aplikasi Live](bukti/live_application.png)

**3. Endpoint Health Check (`/health`)**
![Health Status](bukti/health_status.png)

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
|---|---|---|---|---|
| ... | ... | ... | ... | ... |
| 2026-12-28 | Gemini | "Jelaskan beda PaaS dan IaaS saat deploy web Python." | Pada PaaS, OS dan web server dikelola penyedia; developer cukup fokus pada kode. | Dipakai sebagai acuan awal menyusun perbandingan di `README.md`. |
| 2026-12-28 | Gemini | "Apa langkah umum deploy Flask ke PythonAnywhere?" | Urutan dasar: siapkan kode, instal `requirements.txt`, atur path/WSGI, lalu *Reload*. | Diterapkan langsung saat deploy `FoodGo` dan dicatat kendala nyatanya. |
| 2026-12-28 | Gemini | "Kapan aplikasi lebih cocok di IaaS daripada PaaS?" | Saat butuh library OS, driver khusus, atau konfigurasi di luar dukungan PaaS. | Dijadikan bahan diskusi kelompok untuk analisis akhir tugas. |
