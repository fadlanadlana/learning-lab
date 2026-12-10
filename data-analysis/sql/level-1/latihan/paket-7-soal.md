# Soal SQL Paket 7 — Kampanye email marketing

Tabel yang tersedia (nama tabel = nama file CSV, tanpa ekstensi):

| Tabel | Kolom |
|---|---|
| `kampanye_email` | id_kampanye, tanggal, bulan, segmen, subjek, terkirim, dibuka, diklik, unsub |
| `segmen_master` | segmen, jumlah_pelanggan, target_open_rate |

Catatan: `terkirim`, `dibuka`, `diklik`, `unsub` dalam jumlah orang. Open rate = dibuka / terkirim (pecahan, bukan persen). Satu segmen di `segmen_master` belum punya kampanye.

Kerjakan di `paket-7-jawaban.sql` (satu folder dengan berkas ini) di bawah tiap penanda soal. Semua soal level 1 cukup dengan SELECT/WHERE/GROUP BY/JOIN — tidak perlu subquery.

---

### SOAL 1
Total email `terkirim` seluruh kampanye.
Hasil: 1 kolom, 1 baris.

### SOAL 2
Total `dibuka` per `segmen`, urut dari terbesar.
Hasil: kolom `segmen`, `total_dibuka`. Urutan diuji.

### SOAL 3
5 kampanye dengan `diklik` terbanyak.
Hasil: kolom `id_kampanye`, `subjek`, `diklik`. Urutan diuji (diklik menurun).

### SOAL 4
Jumlah kampanye dengan `unsub` minimal 40.
Hasil: 1 kolom, 1 baris.

### SOAL 5
Open rate (dibuka / terkirim) untuk segmen `Loyal`, dibulatkan 4 desimal.
Hasil: 1 kolom, 1 baris.

### SOAL 6
Total `unsub` per `bulan`, urut bulan menaik.
Hasil: kolom `bulan`, `total_unsub`. Urutan diuji.

### SOAL 7
Segmen yang total `unsub`-nya di atas 100 (pakai HAVING), urut total unsub menurun.
Hasil: kolom `segmen`, `total_unsub`. Urutan diuji.

### SOAL 8
Jumlah `subjek` unik.
Hasil: 1 kolom, 1 baris.

### SOAL 9
Per `segmen`: jumlah kampanye dan total `diklik`, urut total diklik menurun.
Hasil: kolom `segmen`, `jumlah_kampanye`, `total_diklik`. Urutan diuji.

### SOAL 10
Total `terkirim` untuk segmen yang `target_open_rate`-nya minimal 0,40 (ambil dari `segmen_master`).
Butuh JOIN.
Hasil: 1 kolom, 1 baris.

### SOAL 11
Beri label tiap kampanye dari click rate (diklik / terkirim): `BAGUS` bila >= 0,10, `CUKUP` bila >= 0,05, sisanya `LEMAH`. Hitung jumlah kampanye per label, urut label A-Z.
Hasil: kolom `label`, `jumlah_kampanye`. Urutan diuji.

### SOAL 12
Segmen yang terdaftar di `segmen_master` tapi belum punya kampanye.
Butuh LEFT JOIN + menyaring baris tanpa pasangan.
Hasil: 1 kolom berisi `segmen`. Urutan diuji (segmen A-Z).
