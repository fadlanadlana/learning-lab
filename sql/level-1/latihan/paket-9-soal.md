# Soal SQL Paket 9 — Pengiriman dan ongkos kirim

Tabel yang tersedia (nama tabel = nama file CSV, tanpa ekstensi):

| Tabel | Kolom |
|---|---|
| `pengiriman` | id_kirim, tanggal, bulan, kurir, kota_tujuan, berat_kg, ongkir, status |
| `kurir_master` | kurir, layanan, tarif_per_kg |

Catatan: `berat_kg` boleh pecahan, `ongkir` dalam rupiah. Status: `Terkirim`, `Terlambat`, `Proses`. Satu kurir di `kurir_master` belum punya pengiriman.

Kerjakan di `paket-9-jawaban.sql` (satu folder dengan berkas ini) di bawah tiap penanda soal. Semua soal level 1 cukup dengan SELECT/WHERE/GROUP BY/JOIN — tidak perlu subquery.

---

### SOAL 1
Total `ongkir` seluruh pengiriman.
Hasil: 1 kolom, 1 baris.

### SOAL 2
Jumlah pengiriman per `kurir`, urut dari terbanyak lalu kurir A-Z.
Hasil: kolom `kurir`, `jumlah_kirim`. Urutan diuji.

### SOAL 3
5 pengiriman dengan `ongkir` terbesar.
Hasil: kolom `id_kirim`, `kota_tujuan`, `ongkir`. Urutan diuji (ongkir menurun).

### SOAL 4
Jumlah pengiriman berstatus `Terlambat`.
Hasil: 1 kolom, 1 baris.

### SOAL 5
Rata-rata `berat_kg` pengiriman ke kota `Medan`, dibulatkan 2 desimal.
Hasil: 1 kolom, 1 baris.

### SOAL 6
Total `ongkir` per `bulan`, urut bulan menaik.
Hasil: kolom `bulan`, `total_ongkir`. Urutan diuji.

### SOAL 7
Kurir yang jumlah pengirimannya di atas 4 (pakai HAVING), urut kurir A-Z.
Hasil: 1 kolom berisi `kurir`. Urutan diuji.

### SOAL 8
Jumlah kota tujuan yang unik.
Hasil: 1 kolom, 1 baris.

### SOAL 9
Per `layanan` kurir: total `ongkir`, urut terbesar.
Butuh JOIN ke `kurir_master`.
Hasil: kolom `layanan`, `total_ongkir`. Urutan diuji.

### SOAL 10
Total `berat_kg` yang dikirim lewat layanan `Reguler`.
Butuh JOIN.
Hasil: 1 kolom, 1 baris.

### SOAL 11
Beri label tiap pengiriman: `BERAT` bila `berat_kg` >= 10, `SEDANG` bila >= 5, sisanya `RINGAN`. Hitung jumlah pengiriman per label, urut label A-Z.
Hasil: kolom `label`, `jumlah_kirim`. Urutan diuji.

### SOAL 12
Kurir yang terdaftar di `kurir_master` tapi belum punya pengiriman.
Butuh LEFT JOIN + menyaring baris tanpa pasangan.
Hasil: 1 kolom berisi `kurir`. Urutan diuji (kurir A-Z).
