-- Jawaban Pesanan, item pesanan, dan produk (JOIN bertingkat)
-- Tulis query-mu di bawah tiap penanda. Jangan ubah baris penandanya.
-- Satu soal = satu query, boleh multi-baris, boleh diakhiri titik koma.

-- === SOAL 1 ===
SELECT (SUM(ip.qty * ip.harga)) AS total_pendapatan
FROM item_pesanan ip
JOIN pesanan p ON ip.id_pesanan = p.id_pesanan
WHERE p.status = 'Selesai';

-- === SOAL 2 ===
SELECT pr.kategori, SUM(ip.qty * ip.harga) AS revenue
FROM item_pesanan ip
JOIN pesanan p ON ip.id_pesanan = p.id_pesanan
JOIN produk pr ON ip.sku = pr.sku
WHERE p.status = 'Selesai'
GROUP BY pr.kategori
ORDER BY revenue DESC;

-- === SOAL 3 ===
SELECT ip.id_pesanan, COUNT(DISTINCT ip.sku) AS jumlah_sku
FROM item_pesanan ip
JOIN pesanan p ON ip.id_pesanan = p.id_pesanan
WHERE p.status = 'Selesai'
GROUP BY ip.id_pesanan
ORDER BY jumlah_sku DESC, ip.id_pesanan ASC;

-- === SOAL 4 ===
WITH cte_nilai AS (
    SELECT ip.id_pesanan, SUM(ip.qty * ip.harga) AS nilai
    FROM item_pesanan ip
    JOIN pesanan p ON ip.id_pesanan = p.id_pesanan
    WHERE p.status = 'Selesai'
    GROUP BY ip.id_pesanan)

SELECT 
    id_pesanan, nilai
    FROM cte_nilai
    WHERE nilai > (SELECT AVG(nilai) FROM cte_nilai)
    ORDER BY nilai DESC;

-- === SOAL 5 ===
SELECT pr.sku
FROM produk pr
WHERE NOT EXISTS (SELECT 1 FROM item_pesanan ip WHERE ip.sku = pr.sku AND ip.id_pesanan 
IN (SELECT id_pesanan FROM pesanan WHERE status = 'Selesai'))
ORDER BY sku ASC;

-- === SOAL 6 ===
SELECT pr.kategori, SUM(ip.qty * (ip.harga - pr.harga_modal)) AS margin
FROM item_pesanan ip
JOIN pesanan p ON ip.id_pesanan = p.id_pesanan
JOIN produk pr ON ip.sku = pr.sku
WHERE p.status = 'Selesai'
GROUP BY pr.kategori
ORDER BY margin DESC;

-- === SOAL 7 ===
WITH cte_belanja AS (
    SELECT p.id_pelanggan, SUM(ip.qty * ip.harga) AS total_belanja
    FROM pesanan p
    JOIN item_pesanan ip ON ip.id_pesanan = p.id_pesanan
    WHERE p.status = 'Selesai' 
    GROUP BY p.id_pelanggan 
)

SELECT id_pelanggan, total_belanja
FROM cte_belanja
WHERE total_belanja > (SELECT AVG(total_belanja) FROM cte_belanja)
ORDER BY total_belanja DESC;

-- === SOAL 8 ===

WITH t AS 
    (SELECT pr.kategori, pr.nama_produk, SUM(i.qty) AS total_qty 
    FROM item_pesanan i 
    JOIN pesanan p ON p.id_pesanan = i.id_pesanan 
    JOIN produk pr ON pr.sku = i.sku 
    WHERE p.status = 'Selesai' 
    GROUP BY pr.kategori, pr.nama_produk) 
    
SELECT kategori, nama_produk, total_qty 
FROM (SELECT *, ROW_NUMBER() OVER (PARTITION BY kategori ORDER BY total_qty DESC) AS rn FROM t) 
WHERE rn <= 2 
ORDER BY kategori, total_qty DESC;



-- === SOAL 9 ===
WITH cte_kumulatif AS (
    SELECT p.bulan, SUM(ip.qty * ip.harga) AS revenue
    FROM pesanan p
    JOIN item_pesanan ip ON ip.id_pesanan = p.id_pesanan
    WHERE p.status = 'Selesai'
    GROUP BY p.bulan
)

SELECT bulan, revenue, SUM(revenue) OVER (ORDER BY bulan ASC) AS kumulatif
FROM cte_kumulatif
ORDER BY bulan ASC;

-- === SOAL 10 ===
WITH pv AS 
    (SELECT p.id_pesanan, p.kota, SUM(i.qty * i.harga) AS nilai 
    FROM pesanan p JOIN item_pesanan i ON i.id_pesanan = p.id_pesanan 
    WHERE p.status = 'Selesai' 
    GROUP BY p.id_pesanan, p.kota
), 

k AS (SELECT kota, AVG(nilai) AS rata_kota FROM pv GROUP BY kota)     
SELECT kota, ROUND(rata_kota, 0) AS rata_kota, ROUND(rata_kota - (SELECT AVG(nilai) FROM pv), 0) AS selisih 
FROM k 
ORDER BY kota;

-- === SOAL 11 ===
SELECT 
    ip.id_pesanan,
    SUM(ip.qty) AS total_qty
FROM item_pesanan AS ip
WHERE ip.id_pesanan IN (
    SELECT id_pesanan 
    FROM pesanan 
    WHERE status = 'Selesai'
)
GROUP BY ip.id_pesanan
HAVING COUNT(DISTINCT ip.sku) > 1
ORDER BY total_qty DESC, ip.id_pesanan ASC;

-- === SOAL 12 ===

WITH cte_revenue AS (
    SELECT pr.kategori, SUM(ip.qty * ip.harga) AS revenue
    FROM item_pesanan ip
    JOIN pesanan p ON ip.id_pesanan = p.id_pesanan
    JOIN produk pr ON ip.sku = pr.sku
    WHERE p.status = 'Selesai'
    GROUP BY pr.kategori
)

SELECT kategori, revenue, ROUND(100.0 * revenue / SUM(revenue) OVER (), 2) AS persen
FROM cte_revenue
ORDER BY persen DESC; 
