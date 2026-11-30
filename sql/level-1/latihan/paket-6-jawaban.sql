-- Jawaban Tiket dukungan pelanggan
-- Tulis query-mu di bawah tiap penanda. Jangan ubah baris penandanya.
-- Setiap query boleh diakhiri titik koma. Satu soal = satu query.

-- === SOAL 1 ===
SELECT
COUNT(id_tiket) AS total_tiket
FROM tiket;

-- === SOAL 2 ===
SELECT
kanal,
COUNT(id_tiket) AS jumlah_tiket
FROM tiket
GROUP BY kanal
ORDER BY jumlah_tiket DESC;

-- === SOAL 3 ===
SELECT
id_tiket,
kategori,
menit_selesai
FROM tiket
GROUP BY menit_selesai
ORDER BY menit_selesai DESC
LIMIT 5;

-- === SOAL 4 ===
SELECT
COUNT(*) AS jumlah_tiket
FROM tiket
WHERE status = 'Terbuka';

-- === SOAL 5 ===
SELECT 
ROUND(AVG(menit_selesai),2) AS avg_selesai
FROM tiket
WHERE kanal = 'WhatsApp';

-- === SOAL 6 ===
SELECT
bulan,
COUNT(*) AS jumlah_tiket
FROM tiket
GROUP BY bulan
ORDER BY bulan ASC;

-- === SOAL 7 ===
SELECT
kanal
FROM tiket
GROUP BY kanal
HAVING COUNT(*) > 5
ORDER BY kanal ASC;

-- === SOAL 8 ===
SELECT 
COUNT(DISTINCT kategori) AS jumlah_kategori
FROM tiket;

-- === SOAL 9 ===
SELECT
m.nama,
COUNT(*) AS jumlah_tiket
FROM tiket t
JOIN agen m ON m.id_agen = t.id_agen
GROUP BY m.nama
ORDER BY jumlah_tiket DESC,  m.nama ASC;

-- === SOAL 10 ===
SELECT
m.tim,
COUNT(*) AS jumlah_eskalasi
FROM tiket t
JOIN agen m ON m.id_agen = t.id_agen
WHERE status ='Eskalasi'
GROUP BY m.tim
ORDER BY jumlah_eskalasi DESC,  m.tim ASC;

-- === SOAL 11 ===
SELECT CASE
WHEN menit_selesai <= 30 THEN 'CEPAT'
WHEN menit_selesai <= 60 THEN 'SEDANG'
ELSE 'LAMA' END AS label,
COUNT(*) AS jumlah_tiket FROM tiket GROUP BY label
ORDER BY label;

-- === SOAL 12 ===
SELECT
a.nama
FROM agen a LEFT JOIN tiket t ON a.id_agen = t.id_agen 
WHERE t.status IS NULL;
