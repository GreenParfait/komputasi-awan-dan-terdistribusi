# Jurnal Proses — Tugas 12

## Platform PaaS dipilih

- **Nama platform & alasan:** Kelompok kami menggunakan **PythonAnywhere**. Alasannya karena platform ini langsung mendukung aplikasi berbasis Python/Flask, pengaturan WSGI dan direktori kode cukup sederhana lewat antarmuka web, serta bisa dipakai tanpa harus mendaftarkan kartu kredit.

## Langkah Konfigurasi di Dashboard Platform

1. Mendaftarkan akun gratis di PythonAnywhere, lalu masuk ke menu **Web** untuk membuat aplikasi web baru berbasis Flask.
2. Menyalin repositori GitHub `komputasi-awan-dan-terdistribusi` ke lingkungan PythonAnywhere hingga file proyek berada di path `/home/greenparfait/komputasi-awan-dan-terdistribusi/tugas-12-implementasi-paas/app`.
3. Mengubah pengaturan **Code > Source code** di halaman konfigurasi agar menunjuk ke folder `app` tersebut.
4. Menginstal library yang dibutuhkan sesuai isi `requirements.txt` (`flask==3.0.3` dan `gunicorn==22.0.0`).
5. Mengeklik tombol **Reload greenparfait.pythonanywhere.com** supaya seluruh konfigurasi aktif dan aplikasi mulai berjalan.
6. Memantau masa aktif aplikasi (_Best before date_). Dari dashboard terlihat layanan aktif sampai **14 Januari 2027**, sehingga perlu diperpanjang rutin per bulan lewat tombol _Run until 1 month from today_ agar situs tidak nonaktif saat proses penilaian.

## Kendala saat deploy

- Error build/start yang ditemui dan cara mengatasinya: Tidak menemukan kendala.

## Link aplikasi aktif

- https://greenparfait.pythonanywhere.com/

## Bukti Deployment

**1. Dashboard Konfigurasi PythonAnywhere**
![Dashboard PythonAnywhere](bukti/dashboard.png)

**2. Halaman Utama Aplikasi (`FoodGo - Kelompok Jus Cihuy`)**
![Aplikasi Live](bukti/live_application.png)

**3. Endpoint Health Check (`/health`)**
![Health Status](bukti/health_status.png)

## Tabel Perbandingan

| Aspek                  | Tanggung Jawab Kelompok                                         | Tanggung Jawab Platform (PythonAnywhere) | Keterangan                                    |
| :--------------------- | :-------------------------------------------------------------- | :--------------------------------------- | :-------------------------------------------- |
| Kode & `/health`       | Menulis Flask di `app/app.py`                                   | Menjalankan aplikasi via WSGI            | Kualitas & keamanan kode tetap di pengembang  |
| Dependensi             | Menjaga `requirements.txt` (`flask==3.0.3`, `gunicorn==22.0.0`) | Menyediakan _environment_ Python         | Versi paket rentan tetap jadi risiko tim      |
| Konfigurasi & _reload_ | Arahkan _Source code_ ke `app`, _env var_, klik **Reload**      | Memuat konfigurasi & _restart_ _worker_  | Kesalahan konfigurasi ada di tim              |
| Masa aktif _free tier_ | Cek _Best before date_ (14 Jan 2027) & perpanjang bulanan       | Mengatur _expiry_ akun gratis            | Ketersediaan _free tier_ butuh pemantauan tim |
| Akun & data            | Jaga kredensial & data                                          | Isolasi _tenant_ & keamanan _host_       | Keamanan tidak 100% pindah ke _provider_      |
| Web server & HTTPS     | Siapkan aplikasi HTTP valid                                     | _Reverse proxy_, _routing_, TLS/HTTPS    | Beban _setup_ jaringan berkurang              |
| OS & _hardware_        | Tidak dikelola langsung                                         | _OS patching_, _kernel_, server fisik    | Lapisan paling bawah ditanggung penuh PaaS    |

## Analisis soal 3

Jika suatu saat aplikasi membutuhkan library sistem operasi khusus, hal yang akan terjadi adalah:

1. Instalasi gagal atau ditolak: Pengguna PaaS tidak memiliki hak akses root untuk menjalankan instalasi tingkat OS
2. Keterbatasan sandbox: Lingkungan eksekusi yang terisolasi membatasi perubahan konfigurasi sistem agar tidak mengganggu pengguna lain di server yang sama
3. Aplikasi gagal berjalan (runtime error): Kode yang memanggil library atau binary yang tidak tersedia akan langsung mengalami crash saat dieksekusi

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal    | Tool AI | Prompt yang diberikan                                 | Ringkasan saran/ide AI                                                                | Bagaimana diolah jadi tulisan/kode sendiri                             |
| ---------- | ------- | ----------------------------------------------------- | ------------------------------------------------------------------------------------- | ---------------------------------------------------------------------- |
| ...        | ...     | ...                                                   | ...                                                                                   | ...                                                                    |
| 2026-12-28 | Gemini  | "Jelaskan beda PaaS dan IaaS saat deploy web Python." | Pada PaaS, OS dan web server dikelola penyedia; developer cukup fokus pada kode.      | Dipakai sebagai acuan awal menyusun perbandingan di `README.md`.       |
| 2026-12-28 | Gemini  | "Apa langkah umum deploy Flask ke PythonAnywhere?"    | Urutan dasar: siapkan kode, instal `requirements.txt`, atur path/WSGI, lalu _Reload_. | Diterapkan langsung saat deploy `FoodGo` dan dicatat kendala nyatanya. |
| 2026-12-28 | Gemini  | "Kapan aplikasi lebih cocok di IaaS daripada PaaS?"   | Saat butuh library OS, driver khusus, atau konfigurasi di luar dukungan PaaS.         | Dijadikan bahan diskusi kelompok untuk analisis akhir tugas.           |
