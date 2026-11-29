# Soal SQL Paket 8 — Transaksi gerai toko offline

Tabel yang tersedia (nama tabel = nama file CSV, tanpa ekstensi):

| Tabel | Kolom |
|---|---|
| `transaksi_gerai` | id_transaksi, tanggal, bulan, id_gerai, metode_bayar, qty, nilai |
| `gerai` | id_gerai, nama_gerai, kota, target_bulanan |

Catatan: satu baris = satu transaksi di gerai. Metode bayar: `QRIS`, `Tunai`, `Kartu`. Dua gerai belum pernah bertransaksi.

Kerjakan di `paket-8-jawaban.sql` (satu folder dengan berkas ini) di bawah tiap penanda soal. Semua soal level 1 cukup dengan SELECT/WHERE/GROUP BY/JOIN — tidak perlu subquery.

---

### SOAL 1
Total `nilai` seluruh transaksi.
Hasil: 1 kolom, 1 baris.

### SOAL 2
Total `nilai` per `kota` gerai, urut dari terbesar.
Butuh JOIN ke `gerai`.
Hasil: kolom `kota`, `total_nilai`. Urutan diuji.

### SOAL 3
5 transaksi dengan `nilai` terbesar.
Hasil: kolom `id_transaksi`, `id_gerai`, `nilai`. Urutan diuji (nilai menurun).

### SOAL 4
Jumlah transaksi dengan metode bayar `QRIS`.
Hasil: 1 kolom, 1 baris.

### SOAL 5
Rata-rata `qty` per transaksi untuk metode `Tunai`, dibulatkan 2 desimal.
Hasil: 1 kolom, 1 baris.

### SOAL 6
Total `nilai` per `bulan`, urut bulan menaik.
Hasil: kolom `bulan`, `total_nilai`. Urutan diuji.

### SOAL 7
Kota yang total nilainya di atas 2.000.000 (pakai HAVING), urut kota A-Z.
Butuh JOIN.
Hasil: 1 kolom berisi `kota`. Urutan diuji.

### SOAL 8
Jumlah gerai unik yang punya transaksi.
Hasil: 1 kolom, 1 baris.

### SOAL 9
Per gerai: `nama_gerai` dan jumlah transaksinya, urut jumlah menurun lalu nama A-Z.
Butuh JOIN.
Hasil: kolom `nama_gerai`, `jumlah_transaksi`. Urutan diuji.

### SOAL 10
Total `nilai` transaksi di gerai yang kotanya `Jakarta` atau `Bandung` (pakai IN).
Butuh JOIN.
Hasil: 1 kolom, 1 baris.

### SOAL 11
Beri label tiap transaksi: `BESAR` bila `nilai` >= 1.000.000, sisanya `KECIL`. Hitung jumlah transaksi per label, urut label A-Z.
Hasil: kolom `label`, `jumlah_transaksi`. Urutan diuji.

### SOAL 12
Gerai yang belum pernah bertransaksi sama sekali.
Butuh LEFT JOIN + menyaring baris tanpa pasangan.
Hasil: 1 kolom berisi `nama_gerai`. Urutan diuji (nama A-Z).
