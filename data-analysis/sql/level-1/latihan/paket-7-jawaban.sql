-- Jawaban Kampanye email marketing
-- Tulis query-mu di bawah tiap penanda. Jangan ubah baris penandanya.
-- Setiap query boleh diakhiri titik koma. Satu soal = satu query.

-- === SOAL 1 ===
SELECT 
SUM (terkirim) AS total_terkirim
FROM kampanye_email;

-- === SOAL 2 ===
SELECT
segmen,
SUM (dibuka) AS total_dibuka
FROM kampanye_email
GROUP BY segmen
ORDER BY total_dibuka DESC;

-- === SOAL 3 ===
SELECT 
id_kampanye,
subjek,
diklik
FROM kampanye_email
GROUP BY id_kampanye
ORDER BY diklik DESC
LIMIT 5;

-- === SOAL 4 ===
SELECT
COUNT(unsub) AS jumlah_unsub
FROM kampanye_email
WHERE unsub >= 40;

-- === SOAL 5 ===
SELECT
ROUND(1.0*SUM(dibuka)/SUM(terkirim),4) AS open_rate
FROM kampanye_email
WHERE segmen = 'Loyal';


-- === SOAL 6 ===
SELECT
bulan,
SUM(unsub) AS total_unsub
FROM kampanye_email
GROUP BY bulan
ORDER BY total_unsub;


-- === SOAL 7 ===
SELECT
segmen,
SUM(unsub) AS total_unsub
FROM kampanye_email
GROUP BY segmen
HAVING total_unsub > 100
ORDER BY total_unsub DESC; 

-- === SOAL 8 ===
SELECT
COUNT(DISTINCT subjek) AS jumlah_subjek
FROM kampanye_email;

-- === SOAL 9 ===
SELECT
segmen,
COUNT(*) AS jumlah_kampanye,
SUM(diklik) AS total_diklik
FROM kampanye_email
GROUP BY segmen
ORDER BY total_diklik DESC;

-- === SOAL 10 ===
SELECT
SUM(k.terkirim) AS total_terkirim
FROM kampanye_email k JOIN segmen_master s ON k.segmen = s.segmen
WHERE target_open_rate >= 0.40;

-- === SOAL 11 ===
SELECT
CASE 
WHEN 1.0*diklik/terkirim >= 0.10 THEN 'BAGUS'
WHEN 1.0*diklik/terkirim >= 0.05 THEN 'CUKUP'
ELSE 'LEMAH' END AS label,
COUNT(*) AS jumlah_kampanye
FROM kampanye_email 
GROUP BY label
ORDER BY label ASC;

-- === SOAL 12 ===
SELECT
s.segmen
FROM segmen_master s LEFT JOIN kampanye_email k ON s.segmen = k.segmen 
WHERE k.id_kampanye IS NULL 
ORDER BY k.segmen DESC;

