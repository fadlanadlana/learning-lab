-- Jawaban Kunjungan pelanggan per kanal (window function)
-- Tulis query-mu di bawah tiap penanda. Jangan ubah baris penandanya.
-- Satu soal = satu query, boleh multi-baris, boleh diakhiri titik koma.

-- === SOAL 1 ===
SELECT kanal, SUM (revenue) AS total_revenue
FROM kunjungan 
GROUP BY kanal
ORDER BY total_revenue DESC;

-- === SOAL 2 ===
WITH t AS (
    SELECT bulan , SUM(revenue) AS revenue
    FROM kunjungan
    GROUP BY bulan
)

SELECT bulan, revenue, SUM(revenue) OVER (ORDER BY bulan) AS kumulatif
FROM t
GROUP BY bulan
ORDER BY bulan ASC;

-- === SOAL 3 ===
WITH t AS (
    SELECT bulan, SUM (revenue) AS revenue
    FROM kunjungan
    GROUP BY bulan
)

SELECT bulan, revenue, 
ROUND(100.0* (revenue - LAG(revenue) OVER (ORDER BY bulan)) / LAG(revenue) OVER (ORDER BY bulan), 2) growth_persen
FROM t
ORDER BY bulan ASC;

-- === SOAL 4 ===
WITH t AS (
    SELECT bulan, kanal, SUM(revenue) as revenue
    FROM kunjungan 
    GROUP BY bulan, kanal
)

SELECT bulan, kanal, revenue, RANK() OVER (PARTITION BY bulan ORDER BY revenue DESC) as peringkat
FROM t
ORDER BY bulan, peringkat;

-- === SOAL 5 ===
SELECT id_pelanggan, bulan, revenue
FROM (SELECT id_pelanggan, bulan, revenue, ROW_NUMBER() OVER (PARTITION BY id_pelanggan ORDER BY revenue DESC) AS rn FROM kunjungan)
WHERE rn=1 ORDER BY id_pelanggan;

-- === SOAL 6 ===
SELECT kanal, bulan, revenue, ROUND(AVG(revenue) OVER (PARTITION BY kanal), 0) AS rata_kanal
FROM kunjungan
ORDER BY kanal, bulan, revenue DESC;


-- === SOAL 7 ===
WITH t AS (
    SELECT kanal, SUM(revenue) as total_revenue
    FROM kunjungan 
    GROUP BY kanal
)

SELECT kanal, total_revenue,DENSE_RANK() OVER (ORDER BY total_revenue DESC) AS peringkat
FROM t
GROUP BY kanal
ORDER BY peringkat ASC; 

-- === SOAL 8 ===
WITH t AS (
    SELECT bulan, kanal, SUM(revenue) AS revenue
    FROM kunjungan
    GROUP BY bulan, kanal)

SELECT bulan, kanal, revenue, FIRST_VALUE(kanal) OVER (PARTITION BY bulan ORDER BY revenue DESC) AS kanal_top
FROM t
ORDER BY bulan, revenue DESC;

-- === SOAL 9 ===
SELECT id_pelanggan, bulan, revenue, SUM(revenue) OVER (PARTITION BY id_pelanggan ORDER BY bulan ASC) AS kumulatif
FROM kunjungan
ORDER BY id_pelanggan ASC, bulan ASC;

-- === SOAL 10 ===
SELECT id_pelanggan, bulan, revenue, revenue - LAG(revenue) OVER (PARTITION BY id_pelanggan ORDER BY bulan ASC) AS selisih
FROM kunjungan
ORDER BY id_pelanggan ASC, bulan ASC;

-- === SOAL 11 ===
SELECT kanal, COUNT(DISTINCT id_pelanggan) AS jumlah_pelanggan
FROM kunjungan
GROUP BY kanal
ORDER BY jumlah_pelanggan DESC, kanal ASC;

-- === SOAL 12 ===
WITH t AS (
    SELECT kanal, SUM(revenue) AS total_revenue
    FROM kunjungan
    GROUP BY kanal
)


SELECT kanal, total_revenue
FROM t
WHERE total_revenue > (SELECT AVG(total_revenue) FROM t)
GROUP BY kanal
ORDER BY total_revenue DESC;
