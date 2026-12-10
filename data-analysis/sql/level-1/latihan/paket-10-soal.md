# Soal SQL Paket 10 — Invoice langganan berbayar

Tabel yang tersedia (nama tabel = nama file CSV, tanpa ekstensi):

| Tabel | Kolom |
|---|---|
| `invoice` | id_invoice, tanggal, bulan, id_pelanggan, paket, status, nilai |
| `paket_master` | paket, harga_bulanan, target_upgrade |

Catatan: `status` invoice: `Lunas`, `Tertunda`, `Gagal`. Paket `Addon` ada di `paket_master` tapi belum pernah ditagihkan. Satu pelanggan bisa punya beberapa invoice.

Kerjakan di `paket-10-jawaban.sql` (satu folder dengan berkas ini) di bawah tiap penanda soal. Semua soal level 1 cukup dengan SELECT/WHERE/GROUP BY/JOIN — tidak perlu subquery.

---

### SOAL 1
Total `nilai` invoice berstatus `Lunas`.
Hasil: 1 kolom, 1 baris.

### SOAL 2
Jumlah invoice per `status`, urut dari terbanyak lalu status A-Z.
Hasil: kolom `status`, `jumlah_invoice`. Urutan diuji.

### SOAL 3
5 invoice dengan `nilai` terbesar.
Hasil: kolom `id_invoice`, `paket`, `nilai`. Urutan diuji (nilai menurun).

### SOAL 4
Jumlah invoice berstatus `Tertunda`.
Hasil: 1 kolom, 1 baris.

### SOAL 5
Rata-rata `nilai` invoice paket `Pro`, dibulatkan 0 desimal.
Hasil: 1 kolom, 1 baris.

### SOAL 6
Total `nilai` per `bulan`, urut bulan menaik.
Hasil: kolom `bulan`, `total_nilai`. Urutan diuji.

### SOAL 7
Paket yang total nilai invoice-nya di atas 1.500.000 (pakai HAVING), urut paket A-Z.
Hasil: 1 kolom berisi `paket`. Urutan diuji.

### SOAL 8
Jumlah pelanggan unik yang punya invoice.
Hasil: 1 kolom, 1 baris.

### SOAL 9
Per `paket`: jumlah invoice dan total nilai, urut total nilai menurun.
Hasil: kolom `paket`, `jumlah_invoice`, `total_nilai`. Urutan diuji.

### SOAL 10
Total `nilai` invoice untuk paket yang `harga_bulanan`-nya minimal 400.000 (ambil dari `paket_master`).
Butuh JOIN.
Hasil: 1 kolom, 1 baris.

### SOAL 11
Beri label tiap invoice: `BESAR` bila `nilai` >= 400.000, sisanya `KECIL`. Hitung jumlah invoice per label, urut label A-Z.
Hasil: kolom `label`, `jumlah_invoice`. Urutan diuji.

### SOAL 12
Paket yang terdaftar di `paket_master` tapi belum pernah punya invoice.
Butuh LEFT JOIN + menyaring baris tanpa pasangan.
Hasil: 1 kolom berisi `paket`. Urutan diuji (paket A-Z).
