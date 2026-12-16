# Level 1 · Dari satu tayangan sampai peringkat kampanye

Kerjakan di [jawaban.py](jawaban.py). Semua angka rupiah tanpa simbol, semua rasio berupa
pecahan (`0.02` berarti 2%). Jangan bulatkan hasil. Gunakan parameter fungsi, bukan angka tetap.

## A. Berapa hasil dari biaya iklan kita?

### 1. `ctr(klik, impresi)` · Pembagian dan `if`

Iklan yang tampil lebih sering punya lebih banyak peluang diklik. Agar adil, ukur proporsi
klik per tayangan (**click-through rate**, CTR): klik dibagi impresi. Kembalikan angka.
Jika impresi nol, kembalikan `None` karena belum ada kesempatan klik.

Coba: `ctr(2, 100)` → `0.02`. Bedakan nol klik dari nol tayangan.

### 2. `cpa(biaya, konversi)` · Memilih penyebut

Tim ingin tahu biaya untuk memperoleh satu konversi (**cost per acquisition**, CPA).
Kembalikan biaya dibagi jumlah konversi. Tanpa konversi, kembalikan `None`.
Ingat: biaya nol dengan konversi positif berbeda dari tidak ada konversi.

### 3. `baca_csv(path)` · Teks menjadi angka

Baca [kampanye_iklan.csv](data/kampanye_iklan.csv) dari `path` yang diberikan.
Gunakan `csv.DictReader` dan UTF-8. Kembalikan **list berisi satu dict per baris**,
tanpa baris judul, urutan asli. Pertahankan semua nama kolom.

- Teks: `tanggal`, `id_kampanye`, `nama_kampanye`, `kanal`.
- Bilangan bulat (`int`): `impresi`, `klik`, `biaya`, `konversi`, `revenue`.

Contoh cara membaca struktur: jika `contoh = [{"kanal": "Meta", "klik": 8}]`,
maka `contoh[0]["kanal"]` mengambil nama kanal. Di bawah ini, `rows` selalu berbentuk
seperti hasil pembacaan CSV iklan, tetapi bisa berupa sebagian data.

### 4. `total_revenue(rows)` · Akumulasi

Berapa pendapatan yang diatribusikan ke iklan? Kembalikan jumlah `revenue` seluruh baris,
atau `0` untuk list kosong. Coba mulai dari variabel penampung dan perbarui di dalam `for`.
Jangan kurangi biaya: yang ditanya pendapatan, bukan laba.

## B. Apakah angka rata-rata mewakili hari biasa?

### 5. `klik_kanal(rows, kanal)` · Filter

Kembalikan list angka `klik` dari kanal yang namanya sama persis dengan parameter `kanal`.
Pertahankan urutan input, termasuk nilai berulang. Jika tidak ada, kembalikan `[]`.
Petunjuk: gunakan `for`, `if`, dan `.append()`.

### 6. `pusat_klik(angka)` · Mean dan median

Input berupa list klik tidak kosong, seperti hasil nomor 5. Kembalikan dict dengan kunci
`mean` (jumlah dibagi banyaknya pengamatan) dan `median` (nilai tengah setelah diurutkan;
jika genap, rata-rata dua nilai tengah). Boleh gunakan modul `statistics`.

Coba dengan `[8, 9, 10, 90]`. Jika klik tertinggi naik lagi, ukuran mana yang lebih stabil?

### 7. `sebaran_biaya(angka)` · Rentang

Untuk list biaya iklan tidak kosong, kembalikan dict dengan kunci `min`, `max`, `range`.
Rentang = nilai maksimum dikurangi minimum. Coba juga jika hanya ada satu hari.
Dua kanal bisa punya biaya rata-rata sama tetapi rentang berbeda.

### 8. `modus_status(leads)` · Frekuensi kategori

Input berupa list dict dari [lead.csv](data/lead.csv). Status apa yang paling sering muncul?
Kembalikan **list** semua nama `status` yang frekuensinya tertinggi, A–Z, tanpa duplikat.
Jika seri, jangan hanya ambil yang muncul pertama. Petunjuk: `statistics.multimode` atau dict penghitung.

## C. Kampanye mana yang menghasilkan konversi?

### 9. `konversi_per_kanal(rows)` · Kelompok dan total

Buat dict `{nama_kanal: total_konversi}` untuk setiap kanal dalam input. Baris baru dengan
kanal yang sama menambah total sebelumnya. Untuk input kosong kembalikan `{}`.
Ini setara dengan `GROUP BY kanal` dan `SUM(konversi)` di SQL.

### 10. `ctr_total(rows)` · Rasio gabungan

Kembalikan total klik dibagi total impresi. Jika total impresi nol, kembalikan `None`.
Coba bandingkan dua hari: 2 klik dari 100 impresi dan 9 klik dari 900 impresi.
Rata-rata sederhana dari CTR harian memberi bobot sama ke dua hari. Apakah itu cocok
jika yang ingin diukur adalah peluang klik dari seluruh tayangan?

### 11. `roas_total(rows)` · Efisiensi belanja

Berapa rupiah pendapatan iklan untuk tiap rupiah biaya (**return on ad spend**, ROAS)?
Kembalikan total `revenue` dibagi total `biaya`, atau `None` jika total biaya nol.
ROAS adalah kelipatan, bukan persentase laba. Biaya produk belum diperhitungkan.

### 12. `top_kampanye(rows, n)` · Agregasi dan urutan

Tim kreatif ingin meninjau `n` kampanye dengan volume konversi tertinggi. Jumlahkan
`konversi` per `id_kampanye`, lalu kembalikan **list tuple** `(id_kampanye, total_konversi)`.
Urutkan total menurun; jika seri, ID A–Z. Ambil paling banyak `n` ID berbeda (`n` positif).

Contoh bentuk, bukan data asli: `[("KM-X", 12), ("KM-Y", 8)]`.

**Refleksi (tidak dinilai):** Jika manajer ingin menaikkan anggaran kampanye nomor satu,
metrik mana yang ingin kamu periksa dulu selain jumlah konversi? Mengapa?
