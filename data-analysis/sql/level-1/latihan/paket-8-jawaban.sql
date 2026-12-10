-- Jawaban Transaksi gerai toko offline
-- Tulis query-mu di bawah tiap penanda. Jangan ubah baris penandanya.
-- Setiap query boleh diakhiri titik koma. Satu soal = satu query.

-- === SOAL 1 ===
SELECT 
SUM(nilai) AS total_nilai
FROM transaksi_gerai;

-- === SOAL 2 ===
SELECT
g.kota,
SUM(t.nilai) AS total_nilai
FROM transaksi_gerai t 
JOIN gerai g ON g.id_gerai = t.id_gerai
GROUP BY g.kota
ORDER BY total_nilai DESC;

-- === SOAL 3 ===
SELECT
id_transaksi,
id_gerai,
nilai
FROM transaksi_gerai
ORDER BY nilai DESC
LIMIT 5;

-- === SOAL 4 ===
SELECT
COUNT (*) AS jumlah_transaksi
FROM transaksi_gerai
WHERE metode_bayar = 'QRIS';

-- === SOAL 5 ===
SELECT
ROUND(AVG(qty),2) AS avg_transaksi 
FROM transaksi_gerai
WHERE metode_bayar = 'Tunai';

-- === SOAL 6 ===
SELECT
bulan,
SUM(nilai) AS total_nilai
FROM transaksi_gerai
GROUP BY bulan
ORDER BY bulan ASC;

-- === SOAL 7 ===

SELECT g.kota
FROM transaksi_gerai t JOIN gerai g ON g.id_gerai = t.id_gerai GROUP BY g.kota
HAVING SUM(t.nilai) > 2000000 ORDER BY g.kota;

-- === SOAL 8 ===
SELECT
COUNT(DISTINCT id_gerai) AS jumlah_transaksi
FROM transaksi_gerai;

-- === SOAL 9 ===
SELECT
g.nama_gerai,
COUNT(*) AS jumlah_transaksi
FROM transaksi_gerai t JOIN gerai g ON g.id_gerai = t.id_gerai
GROUP BY g.nama_gerai
ORDER BY jumlah_transaksi DESC,g.nama_gerai ASC;

-- === SOAL 10 ===
SELECT 
SUM(t.nilai) AS total_nilai
FROM transaksi_gerai t JOIN gerai g ON g.id_gerai = t.id_gerai
WHERE g.kota IN ('Jakarta','Bandung');

-- === SOAL 11 ===
SELECT
CASE
WHEN nilai >= 1000000 THEN 'BESAR'
ELSE 'KECIL' END AS label,
COUNT(*) AS jumlah_transaksi
FROM transaksi_gerai
GROUP BY label
ORDER BY label ASC;


-- === SOAL 12 ===
SELECT
g.nama_gerai
FROM gerai g LEFT JOIN transaksi_gerai t ON g.id_gerai = t.id_gerai
WHERE id_transaksi IS NULL
ORDER BY g.nama_gerai ASC;
