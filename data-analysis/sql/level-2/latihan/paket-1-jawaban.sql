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
SELECT m.nama_sumber
FROM master_sumber m
WHERE EXISTS (SELECT 1 FROM lead l2 WHERE l2.kode_sumber = m.kode_sumber AND l2.status = 'Won')
ORDER BY m.nama_sumber ASC;

-- === SOAL 5 ===
SELECT DISTINCT p.produk 
FROM penjualan p 
WHERE NOT EXISTS (SELECT 1 FROM penjualan x WHERE x.produk = p.produk AND x.region = 'Sumatera') 
ORDER BY p.produk;

-- === SOAL 6 ===
WITH cte_biaya AS(
    SELECT kanal, SUM(biaya) AS total_biaya
    FROM kampanye_iklan
    GROUP BY kanal
)
SELECT kanal, total_biaya
FROM cte_biaya
WHERE total_biaya > (SELECT AVG(total_biaya) FROM cte_biaya)
ORDER BY total_biaya DESC;

-- === SOAL 7 ===
SELECT b.nama_sumber, COUNT(*) AS jumlah_lead, SUM(CASE WHEN status = 'Won' THEN 1 ELSE 0 END) AS jumlah_won, 
ROUND(1.0 * b.biaya_per_lead * COUNT(*), 2) AS total_biaya
FROM lead l
JOIN master_sumber b ON l.kode_sumber = b.kode_sumber
GROUP BY b.nama_sumber, b.biaya_per_lead
ORDER BY total_biaya DESC;

-- === SOAL 8 ===
SELECT region, id, revenue 
FROM (SELECT region, id, revenue, ROW_NUMBER() OVER (PARTITION BY region ORDER BY revenue DESC) AS rn FROM penjualan) 
WHERE rn = 1 
ORDER BY region;;

-- === SOAL 9 ===
WITH cte_kumulatif AS (SELECT bulan, SUM(revenue) AS revenue FROM penjualan GROUP BY bulan)
SELECT bulan, revenue,
    SUM(revenue) OVER (ORDER BY bulan) AS kumulatif
FROM cte_kumulatif ORDER BY bulan;

-- === SOAL 10 ===
WITH t AS (SELECT bulan, SUM(revenue) AS revenue 
FROM penjualan GROUP BY bulan) 
SELECT bulan, revenue, revenue - LAG(revenue) OVER (ORDER BY bulan) AS selisih 
FROM t 
ORDER BY bulan;

-- === SOAL 11 ===
SELECT region, SUM(revenue) AS total_revenue, 
ROUND(100.0 * SUM(revenue) / SUM(SUM(revenue)) OVER (), 2) AS persen 
FROM penjualan GROUP BY region ORDER BY persen DESC;

-- === SOAL 12 ===
SELECT COUNT(*) 
FROM penjualan p
WHERE p.revenue > (SELECT AVG(x.revenue) FROM penjualan x WHERE x.region = p.region);
