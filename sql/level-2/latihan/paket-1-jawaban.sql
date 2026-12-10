-- Jawaban Subquery, CTE, dan window function pada data penjualan
-- Tulis query-mu di bawah tiap penanda. Jangan ubah baris penandanya.
-- Satu soal = satu query, boleh multi-baris, boleh diakhiri titik koma.

-- === SOAL 1 ===
SELECT COUNT(*) AS jumlah_transaksi
FROM penjualan
WHERE revenue > (SELECT AVG(revenue) FROM penjualan);

-- === SOAL 2 ===
SELECT DISTINCT produk
FROM penjualan
WHERE produk IN (SELECT  produk FROM penjualan WHERE region = 'Jabodetabek')
ORDER BY produk;

-- === SOAL 3 ===
WITH cte_revenue AS (
    SELECT region, SUM(revenue) AS total_revenue
    FROM penjualan
    GROUP BY region
)

SELECT region, total_revenue
FROM cte_revenue
WHERE total_revenue > (SELECT AVG(total_revenue) FROM cte_revenue);

-- === SOAL 4 ===
SELECT l.nama_sumber 
FROM lead l
WHERE EXISTS (SELECT 1 FROM lead l2 WHERE l2.nama_sumber = l.nama_sumber AND l2.status = 'Won')
ORDER BY l.nama_sumber ASC;

-- === SOAL 5 ===
SELECT produk
FROM penjualan
WHERE NOT EXISTS (SELECT 1 FROM penjualan WHERE region = 'Sumatera')
ORDER BY produk ASC;

-- === SOAL 6 ===
WITH cte_biaya AS(
    SELECT kanal, SUM(biaya) AS total_biaya
    FROM penjualan
    GROUP BY kanal
)
SELECT kanal, total_biaya
FROM cte_biaya
WHERE total_biaya > (SELECT AVG(total_biaya) FROM cte_biaya)
ORDER BY total_biaya DESC;

-- === SOAL 7 ===
SELECT l.nama_sumber, COUNT(*) AS jumlah_lead, SUM(CASE WHEN status = 'Won' THEN 1 ELSE 0 END) AS jumlah_won, 
ROUND(1.0 * b.biaya_per_lead * COUNT(*), 2) AS total_biaya
FROM lead l
JOIN biaya_lead b ON l.nama_sumber = b.nama_sumber
GROUP BY l.nama_sumber, b.biaya_per_lead
ORDER BY total_biaya DESC;

-- === SOAL 8 ===
SELECT region, id, revenue,
ROW_NUMBER() OVER (PARTITION BY region ORDER BY region ASC) AS rank_revenue
FROM penjualan;

-- === SOAL 9 ===
WITH cte_kumulatif AS (SELECT bulan, SUM(revenue) AS revenue FROM penjualan GROUP BY bulan)
SELECT bulan, revenue,
    SUM(revenue) OVER (ORDER BY bulan) AS kumulatif
FROM cte_kumulatif ORDER BY bulan;

-- === SOAL 10 ===
SELECT bulan, revenue
    LAG(revenue) OVER (ORDER BY bulan) AS selisih
FROM penjualan
ORDER BY bulan;

-- === SOAL 11 ===
WITH cte_persen AS (
    SELECT region, SUM(revenue) AS total_revenue
    FROM penjualan
    GROUP BY region
)
SELECT region, total_revenue,
    ROUND(1.0 * total_revenue / SUM(total_revenue) OVER(), 2) AS persen
FROM cte_persen
ORDER BY persen DESC;

-- === SOAL 12 ===
SELECT COUNT(*) 
FROM penjualan p
WHERE p.revenue > (SELECT AVG(x.revenue) FROM penjualan x WHERE x.region = p.region);
