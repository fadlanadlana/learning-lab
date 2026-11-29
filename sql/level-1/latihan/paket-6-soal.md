# Soal SQL Paket 6 — Tiket dukungan pelanggan

Tabel yang tersedia (nama tabel = nama file CSV, tanpa ekstensi):

| Tabel | Kolom |
|---|---|
| `tiket` | id_tiket, tanggal, bulan, kanal, kategori, id_agen, menit_selesai, status |
| `agen` | id_agen, nama, tim, target_tiket |

Catatan: `menit_selesai` = waktu penyelesaian tiket dalam menit. Status: `Selesai`, `Terbuka`, `Eskalasi`. Satu agen belum pernah menangani tiket.

Kerjakan di `paket-6-jawaban.sql` (satu folder dengan berkas ini) di bawah tiap penanda soal. Semua soal level 1 cukup dengan SELECT/WHERE/GROUP BY/JOIN — tidak perlu subquery.

---

### SOAL 1
Jumlah seluruh tiket.
Hasil: 1 kolom, 1 baris.

### SOAL 2
Jumlah tiket per `kanal`, urut dari terbanyak.
Hasil: kolom `kanal`, `jumlah_tiket`. Urutan diuji.

### SOAL 3
5 tiket dengan `menit_selesai` terbesar.
Hasil: kolom `id_tiket`, `kategori`, `menit_selesai`. Urutan diuji (menit menurun).

### SOAL 4
Jumlah tiket berstatus `Terbuka`.
Hasil: 1 kolom, 1 baris.

### SOAL 5
Rata-rata `menit_selesai` untuk kanal `WhatsApp`, dibulatkan 2 desimal.
Hasil: 1 kolom, 1 baris.

### SOAL 6
Jumlah tiket per `bulan`, urut bulan menaik.
Hasil: kolom `bulan`, `jumlah_tiket`. Urutan diuji.

### SOAL 7
Kanal yang jumlah tiketnya di atas 5 (pakai HAVING), urut kanal A-Z.
Hasil: 1 kolom berisi `kanal`. Urutan diuji.

### SOAL 8
Jumlah `kategori` unik.
Hasil: 1 kolom, 1 baris.

### SOAL 9
Per `nama` agen: jumlah tiket yang ditangani, urut jumlah menurun lalu nama A-Z.
Butuh JOIN ke `agen`.
Hasil: kolom `nama`, `jumlah_tiket`. Urutan diuji.

### SOAL 10
Per `tim`: jumlah tiket berstatus `Eskalasi`, urut jumlah menurun lalu tim A-Z.
Butuh JOIN.
Hasil: kolom `tim`, `jumlah_eskalasi`. Urutan diuji.

### SOAL 11
Beri label tiap tiket: `CEPAT` bila `menit_selesai` <= 30, `SEDANG` bila <= 60, sisanya `LAMA`. Hitung jumlah tiket per label, urut label A-Z.
Hasil: kolom `label`, `jumlah_tiket`. Urutan diuji.

### SOAL 12
Agen yang belum pernah menangani tiket sama sekali.
Butuh LEFT JOIN + menyaring baris tanpa pasangan.
Hasil: 1 kolom berisi `nama`. Urutan diuji (nama A-Z).
