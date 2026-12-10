# Tugas 11 (Pekan 11) — Implementasi IaaS

**Materi terkait:** Infrastructure as a Service (IaaS).

## Studi Kasus

Sebuah perusahaan butuh **server Linux kustom** untuk menjalankan script otomasi internal (mis. backup rutin, pembersihan log, health check) dengan **biaya minimal**.

## Kenapa Docker, Bukan AWS/Azure Free Tier?

Materi IaaS biasanya diajarkan dengan provisioning VM sungguhan di AWS EC2/Azure Free Tier. Di kelas ini, kita **sengaja mengganti dengan Docker container** sebagai simulasi VM, supaya:
- Tidak ada risiko tidak sengaja kena biaya (VM cloud tetap bisa menagih walau "free tier" jika lupa dimatikan, kena data transfer, dsb).
- Tidak perlu kartu kredit/verifikasi identitas untuk daftar akun cloud.
- Semua bisa dikerjakan offline di laptop, kapan saja, tanpa kuota internet besar.

**Konsekuensi yang harus kalian sadari dan analisis** (bagian penting dari penilaian tugas ini): container Docker **bukan virtualisasi penuh** seperti VM sungguhan — container berbagi kernel dengan host, sedangkan VM (baik on-premise via VirtualBox maupun di cloud) punya kernel sendiri yang terisolasi penuh lewat hypervisor. Ini akan kalian bahas di bagian analisis.

## Tugas Kelompok

1. Buat `Dockerfile` yang mensimulasikan "VM Linux kustom" — mulai dari base image OS penuh (bukan `-slim`/`-alpine`), lalu install tools yang dibutuhkan skrip otomasi kalian (mis. `cron`, `rsync`, `curl`).
2. Tulis `provision.sh` — script Bash otomasi **perusahaan** yang benar-benar berguna, pilih salah satu skenario (atau buat versi kalian sendiri, jelaskan di README):
   - **Backup otomatis**: mem-backup sebuah folder ke folder lain terjadwal (pakai `cron`).
   - **Log rotation & cleanup**: menghapus/mengompres log lebih dari N hari.
   - **Health check**: mengecek periodik apakah sebuah service (mis. port tertentu) masih hidup, dan mencatat ke file log jika mati.
3. `Dockerfile` harus meng-copy `provision.sh` ke dalam image dan menjalankannya sebagai bagian dari startup container (simulasi: begitu "VM" menyala, otomasi langsung aktif — seperti *user data script* di EC2).
4. Buktikan otomasi benar-benar berjalan di dalam container (mis. tunjukkan file backup baru muncul, atau log rotation terjadi, atau health check mendeteksi service mati) — screenshot/log di `bukti/`.

## Cara Menjalankan

```bash
docker build -t foodgo-custom-vm .
docker run --rm -it foodgo-custom-vm
```

## Analisis yang Wajib Ditulis di `README.md`

1. Jelaskan mengapa skenario ini termasuk **IaaS** (bukan PaaS/SaaS) — kaitkan dengan siapa yang bertanggung jawab mengelola apa (OS, runtime, aplikasi) di model IaaS.

Merujuk pada standar **NIST SP 800-145** serta konsep *Shared Responsibility Model* dalam materi Pekan 11, skenario penyediaan server Linux kustom (`Ubuntu 22.04`) untuk menjalankan skrip otomasi ini masuk dalam kategori **Infrastructure as a Service (IaaS)**. Alasannya adalah perusahaan menyewa akses ke sumber daya *compute*, *storage*, dan *network* secara *on-demand*, sementara pengelolaan sistem mulai dari lapisan **Operating System ke atas** tetap berada di tangan perusahaan sendiri:

* **Lingkup Penyedia Cloud (Virtualization ke Bawah):** Provider hanya menangani infrastruktur dasar di balik layar, seperti fasilitas *data center*, jaringan fisik (*networking*), perangkat keras server dan *storage*, hingga lapisan virtualisasi (*hypervisor*).
* **Lingkup Consumer / Perusahaan (OS ke Atas):** Karena IaaS memberikan keleluasaan kendali paling besar dibanding PaaS maupun SaaS, beban administrasi teknis secara langsung (*hands-on*) juga paling banyak ditanggung oleh pengguna, mencakup:
  * **Operating System (OS):** Menentukan sendiri *image* OS yang dipakai (`Ubuntu 22.04`), memasang pembaruan sistem/*patch* (`apt-get update`), serta mengatur konfigurasi dan keamanan *host*.
  * **Middleware & Runtime:** Menginstal danF mengonfigurasi layanan latar belakang maupun utilitas sistem secara mandiri (`cron`, `rsync`, `curl`).
  * **Aplikasi & Data:** Merancang dan mengeksekusi skrip otomasi internal (`provision.sh` sebagai simulasi *user data script* dan `backup.sh`), menjadwalkan proses *backup* berkala, serta mengamankan direktori data (`/data/penting` dan `/data/backup`).

**Perbandingannya dengan PaaS & SaaS:**
* Pada model **PaaS**, komponen seperti *runtime* aplikasi, *queue*, atau *managed database* sudah diurus oleh penyedia layanan. Pengguna tidak perlu menyentuh pengaturan OS, melakukan *patching*, atau menginstal paket sistem seperti `cron` dan `rsync`.
* Pada model **SaaS**, pengguna cukup memakai aplikasi yang sudah siap digunakan tanpa memikirkan server, sistem operasi, maupun konfigurasi teknis di bawahnya.

2. Jelaskan **perbedaan Docker container vs VM sungguhan** (isolasi kernel, overhead, use case mana yang lebih cocok untuk container vs VM) — dan kapan simulasi Docker ini **tidak cukup** merepresentasikan IaaS asli (mis. jika perusahaan butuh kernel Linux custom atau OS berbeda dari host).

| Aspek Perbandingan | Docker Container (Simulasi) | Virtual Machine (VM Sungguhan) |
| :--- | :--- | :--- |
| **Isolasi Kernel** | **Berbagi kernel host** (*shared kernel*). Container berjalan sebagai proses terisolasi di atas *container runtime* (Docker) yang menumpang pada *host OS + kernel* milik komputer utama. | **Memiliki guest OS + kernel terpisah.** Setiap VM berdiri sendiri secara penuh dan dipisahkan dari *host* maupun VM lain melalui lapisan **hypervisor**. |
| **Overhead Resource** | **Jauh lebih ringan.** Tidak memuat sistem operasi utuh untuk tiap unitnya sehingga penggunaan RAM dan CPU sangat hemat. | **Relatif lebih berat.** Memerlukan alokasi *resource* tetap untuk menjalankan satu *guest OS* lengkap beserta kernelnya di atas *hypervisor*. |
| **Waktu Startup** | **Sangat cepat aktif**, karena tidak membutuhkan proses *booting* OS dari awal. | **Membutuhkan waktu lebih lama**, karena harus melalui tahap *booting* sistem operasi layaknya komputer fisik. |
| **Use Case Ideal** | Simulasi ringan, arsitektur *microservices*, aplikasi *stateless*, serta lingkungan *testing & development* yang menuntut kecepatan dan efisiensi. | Lingkungan produksi IaaS sesungguhnya yang mewajibkan isolasi keamanan tingkat kernel (*multi-tenant*), aplikasi *legacy*, atau sistem dengan kebutuhan konfigurasi OS tersendiri. |

**Kapan Simulasi Docker Tidak Cukup Merepresentasikan IaaS Asli?**
Dikarenakan tingkat isolasi pada container lebih tipis dibandingkan VM, pendekatan Docker ini tidak lagi memadai untuk menggantikan infrastruktur IaaS asli apabila perusahaan menghadapi situasi berikut:
- **Kebutuhan Kustomisasi Kernel Linux:** Ketika sistem menuntut perubahan parameter kernel, pemasangan modul kernel khusus, atau pemakaian versi kernel yang berbeda dari mesin *host*, hal tersebut mustahil dilakukan di dalam container karena seluruh container berbagi satu kernel *host* yang sama.
- **Sistem Operasi yang Berbeda dari Host:** VM berbasis *hypervisor* sanggup menjalankan *guest OS* yang berbeda jenis dari sistem *host*-nya (contohnya menjalankan *Windows Server* atau distribusi Linux ber-kernel beda di atas satu mesin fisik). Sebaliknya, container Linux hanya dapat berjalan di atas kernel Linux milik *host*.
- **Kebutuhan Isolasi & Jaringan Tingkat Rendah:** Saat perusahaan memerlukan pemisahan beban kerja secara ketat di level *hypervisor*, atau ingin mengelola langsung jaringan virtual (VPC, *subnet*, *security group*) serta memasang *block storage* secara independen.


3. Estimasi kasar: jika ini benar-benar di-deploy ke VM cloud (mis. AWS EC2 t2.micro Free Tier), instance seperti apa yang dibutuhkan dan berapa biayanya jika keluar dari batas free tier?

Apabila skenario otomasi ini benar-benar dijalankan pada layanan *Public IaaS* (misalnya **AWS** yang telah menyediakan *region* di Jakarta), proses pembuatannya mengikuti tahapan *siklus hidup instance*: memilih *image* (`Ubuntu Server 22.04 LTS`), menentukan *instance type*, mengonfigurasi jaringan (`VPC`, `subnet`, `security group`, `IP publik`), memasang *block storage* (`Amazon EBS`), lalu menyisipkan `provision.sh` sebagai **user data script** supaya langsung tereksekusi otomatis begitu *instance* menyala pertama kali.

* **Rekomendasi Spesifikasi Instance:**
  Karena beban kerja pada skenario ini hanya berupa eksekusi *scheduled job* ringan (`cron` dan sinkronisasi berkas lokal via `rsync`), kebutuhan komputasinya sangat rendah dan cukup memakai paket *entry-level*:
  * **Instance Type:** **AWS EC2 `t2.micro`** (1 vCPU, 1 GB RAM) atau generasi terbarunya **`t3.micro`** (2 vCPU, 1 GB RAM).
  * **Storage (Block Storage):** **Amazon EBS (SSD gp3)** berkapasitas **8 GB – 20 GB** untuk menampung OS Ubuntu 22.04 dan penyimpanan arsip *backup* sementara (sebelum dipindahkan ke *Object Storage* seperti Amazon S3 yang tarif per GB-nya jauh lebih ekonomis untuk penyimpanan jangka panjang).

* **Perkiraan Biaya di Luar Batas Free Tier (Skema *On-Demand / Pay-as-you-go*):**
  * **Compute (`t2.micro` / `t3.micro` On-Demand):** Tarifnya berkisar **$0.0116 – $0.0132 per jam** (Region Singapore/Jakarta). Jika server beroperasi nonstop 24/7 dalam sebulan (730 jam), biaya komputasinya berada di angka **$8.47 – $9.64 per bulan** (± **Rp135.000 – Rp155.000/bulan**). *(Catatan: Apabila VM di-**stop** saat tidak digunakan, biaya compute otomatis berhenti, namun kapasitas disk tetap ditagih)*.
  * **Block Storage (Amazon EBS 20 GB):** Berkisar **$0.08 – $0.096 per GB/bulan**, sehingga untuk ukuran 20 GB dikenakan sekitar **$1.60 – $1.92 per bulan** (± **Rp25.000 – Rp30.000/bulan**).
  * **Komponen Biaya Tambahan yang Sering Terlewat:** Penggunaan **IP publik**, *snapshot*, *disk* yang lupa dihapus saat *instance* dimatikan, serta **data transfer keluar** (*egress* ke internet dengan tarif sekitar **$0.09 – $0.12 per GB** setelah melewati kuota gratis 100 GB pertama).
  * **Total Estimasi Kasar:** Berada di rentang **$10 – $11.50 per bulan** (± **Rp160.000 – Rp185.000/bulan**) untuk operasional *On-Demand* penuh 24 jam. Jika beban kerja berjalan rutin dan stabil dalam jangka waktu lama, pengeluaran ini bisa ditekan memakai opsi **Reserved / Commitment** (kontrak 1–3 tahun) atau **Spot / Preemptible** bagi *job* non-kritis yang toleran terhadap interupsi.

## Struktur Submission

```
tugas-11-implementasi-iaas/
├── README.md      # Analisis IaaS + perbedaan Docker vs VM
├── JURNAL.md
├── Dockerfile
├── provision.sh
└── bukti/          # Bukti otomasi berjalan (log, screenshot)
```

## Rubrik Penilaian (Tugas 11)

| Komponen | Bobot | Kriteria |
|---|---|---|
| `Dockerfile` valid & ter-build | 20% | Image berhasil dibangun dari base OS penuh |
| Script otomasi benar-benar berfungsi | 35% | Bukti nyata (log/screenshot) otomasi berjalan sesuai skenario dipilih |
| Analisis IaaS & keterbatasan simulasi Docker | 30% | Paham perbedaan container vs VM, bukan sekadar definisi |
| Proses & kontribusi kelompok | 15% | `JURNAL.md`, commit history |

## Batasan Penggunaan AI (Level 2)

Kebijakan **Level 2 (AI Assisted Idea Generation & Structuring)** berlaku — lihat [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Boleh bertanya opsi skenario otomasi apa saja yang umum dipakai; **tidak boleh** meminta AI menuliskan isi `provision.sh` atau `Dockerfile` secara lengkap. Catat pemakaian AI di "Log Penggunaan AI" pada `JURNAL.md`.

- `JURNAL.md` wajib menjelaskan fungsi tiap bagian `provision.sh` yang kalian tulis, termasuk apa yang terjadi jika salah satu baris dihapus (coba sendiri dan catat hasilnya).
