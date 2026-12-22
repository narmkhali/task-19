DROP SCHEMA IF EXISTS funksiyalar CASCADE;
CREATE SCHEMA funksiyalar;
SET search_path TO funksiyalar, public;

DROP TABLE IF EXISTS satislar;
CREATE TABLE satislar
(
    satis_id     INT PRIMARY KEY,
    mehsul       VARCHAR(50),
    kateqoriya   VARCHAR(30),
    seher        VARCHAR(30),
    satici       VARCHAR(50),
    miqdar       INT,
    qiymet       NUMERIC(10, 2),
    endirim_faiz NUMERIC(5, 2),
    tarix        DATE
);
INSERT INTO satislar (satis_id, mehsul, kateqoriya, seher, satici, miqdar, qiymet, endirim_faiz, tarix)
VALUES (1, ' noutbuk ', 'Texnika', 'Bakı', 'aysel memmedova', 2, 1250.00, 10.00, DATE '2024-01-15'),
       (2, 'MONITOR', 'Texnika', 'Bakı', 'aysel memmedova', 3, 320.50, NULL, DATE '2024-01-28'),
       (3, 'klaviatura', 'Aksesuar', 'Gəncə', 'RAUF ELIYEV', 5, 45.90, 0.00, DATE '2024-02-05'),
       (4, 'Printer', 'Texnika', 'Sumqayıt', 'nigar huseynova', 1, 480.00, 5.00, DATE '2024-02-17'),
       (5, 'telefon ', 'Texnika', 'Bakı', 'Elvin Qasimov', 4, 899.99, 15.00, DATE '2024-03-03'),
       (6, 'tablet', 'Texnika', 'Gəncə', 'RAUF ELIYEV', 2, 640.00, NULL, DATE '2024-03-11'),
       (7, 'kamera', 'Texnika', 'Bakı', 'aysel memmedova', 1, 1250.00, NULL, DATE '2024-03-22'),
       (8, ' kabel', 'Aksesuar', 'Sumqayıt', 'nigar huseynova', 10, 12.50, 0.00, DATE '2024-04-02'),
       (9, 'MONITOR', 'Texnika', 'Şəki', 'Elvin Qasimov', 2, 320.50, NULL, DATE '2024-04-14'),
       (10, 'noutbuk', 'Texnika', 'Gəncə', 'RAUF ELIYEV', 1, 1799.00, 20.00, DATE '2024-04-25'),
       (11, 'klaviatura', 'Aksesuar', 'Bakı', 'Elvin Qasimov', 6, 45.90, NULL, DATE '2024-05-06'),
       (12, 'Telefon', 'Texnika', 'Sumqayıt', 'nigar huseynova', 3, 899.99, NULL, DATE '2024-05-19'),
       (13, 'kabel', 'Aksesuar', 'Bakı', 'aysel memmedova', 8, 12.50, 0.00, DATE '2024-06-01'),
       (14, 'printer', 'Texnika', NULL, 'Elvin Qasimov', 2, 480.00, 10.00, DATE '2024-06-12'),
       (15, 'kamera', 'Texnika', 'Gəncə', 'RAUF ELIYEV', 1, 1150.00, NULL, DATE '2024-06-23'),
       (16, 'tablet ', 'Texnika', 'Bakı', 'nigar huseynova', 4, 640.00, 25.00, DATE '2024-07-04'),
       (17, 'MONITOR ', 'Texnika', 'Sumqayıt', 'aysel memmedova', 5, 299.00, NULL, DATE '2024-07-15'),
       (18, 'qulaqliq', 'Aksesuar', 'Bakı', 'Elvin Qasimov', 7, 89.90, 5.00, DATE '2024-07-27');

-- 1-ci tapşırıq
SELECT satis_id,
       UPPER(TRIM(mehsul))          AS mehsul_adi,
       LENGTH(TRIM(mehsul))         AS herf_sayi,
       LEFT(UPPER(TRIM(mehsul)), 3) AS ilk_uc_herf
FROM satislar
ORDER BY satis_id;

-- 2-ci tapşırıq
SELECT DISTINCT UPPER(TRIM(mehsul)) AS mehsul_adi
FROM satislar
ORDER BY mehsul_adi;

-- 3-cü tapşırıq
SELECT satis_id,
       CONCAT(UPPER(TRIM(mehsul)), ' / ', COALESCE(seher, 'NAMELUM')) AS etiket
FROM satislar
ORDER BY satis_id;

-- 4-cü tapşırıq
SELECT DISTINCT
       LEFT(satici, POSITION(' ' IN satici) - 1)      AS ad,
       SUBSTRING(satici, POSITION(' ' IN satici) + 1) AS soyad
FROM satislar
ORDER BY ad;

-- 5-ci tapşırıq
SELECT satis_id,
       CONCAT(LEFT(UPPER(TRIM(mehsul)), 3), '-',
              TO_CHAR(tarix, 'MM'), '-',
              LPAD(satis_id::text, 3, '0')) AS anbar_kodu
FROM satislar
ORDER BY satis_id;

-- 6-cı tapşırıq
SELECT satis_id,
       qiymet * miqdar                  AS umumi_mebleg,
       ROUND(qiymet * miqdar * 0.18, 2) AS edv,
       CEILING(qiymet)                  AS qiymet_yuxari,
       FLOOR(qiymet)                    AS qiymet_asagi
FROM satislar
ORDER BY umumi_mebleg DESC;

-- 7-ci tapşırıq
SELECT satis_id,
       MOD(miqdar, 2)         AS qaliq,
       ABS(miqdar - 5)        AS ferqin_modulu,
       ROUND(SQRT(qiymet), 2) AS kvadrat_kok
FROM satislar
ORDER BY satis_id;

-- 8-ci tapşırıq
SELECT satis_id,
       ROUND(qiymet * miqdar * (1 - COALESCE(endirim_faiz, 0) / 100.0), 2) AS odenilecek_mebleg
FROM satislar
ORDER BY odenilecek_mebleg DESC;

-- 9-cu tapşırıq
SELECT satis_id,
       UPPER(TRIM(mehsul)) AS mehsul_adi,
       qiymet * miqdar     AS mebleg
FROM satislar
WHERE qiymet * miqdar > (SELECT AVG(qiymet * miqdar) FROM satislar)
ORDER BY mebleg DESC;

-- 10-cu tapşırıq
SELECT satis_id,
       EXTRACT(YEAR FROM tarix)  AS il,
       EXTRACT(MONTH FROM tarix) AS ay,
       EXTRACT(DAY FROM tarix)   AS gun
FROM satislar
ORDER BY satis_id;

-- 11-ci tapşırıq
SELECT satis_id,
       tarix,
       CURRENT_DATE - tarix                 AS kecen_gun,
       (tarix + INTERVAL '30 days')::date   AS zemanet_sonu
FROM satislar
WHERE EXTRACT(MONTH FROM tarix) IN (6, 7)
ORDER BY tarix;

-- 12-ci tapşırıq
SELECT TO_CHAR(DATE_TRUNC('month', tarix), 'MM-YYYY') AS ay,
       COUNT(*)                                       AS satis_sayi,
       SUM(qiymet * miqdar)                           AS dovriyye
FROM satislar
GROUP BY DATE_TRUNC('month', tarix)
ORDER BY DATE_TRUNC('month', tarix);

-- 13-cü tapşırıq
SELECT EXTRACT(DOW FROM tarix) AS gun_nomresi,
       COUNT(*)                AS satis_sayi,
       SUM(qiymet * miqdar)    AS dovriyye
FROM satislar
GROUP BY EXTRACT(DOW FROM tarix)
ORDER BY gun_nomresi;

-- 14-cü tapşırıq
SELECT MIN(tarix)              AS ilk_satis,
       MAX(tarix)              AS son_satis,
       MAX(tarix) - MIN(tarix) AS gun_ferqi,
       COUNT(*)                AS satis_sayi,
       ROUND(SUM(qiymet * miqdar) / COUNT(DISTINCT DATE_TRUNC('month', tarix)), 2) AS ayliq_orta_dovriyye
FROM satislar;

-- 15-ci tapşırıq
SELECT satis_id,
       endirim_faiz               AS endirim_xam,
       COALESCE(endirim_faiz, 0)  AS endirim_nullsuz,
       NULLIF(endirim_faiz, 0)    AS endirim_sifirsiz,
       COALESCE(seher, 'Namelum') AS seher
FROM satislar
ORDER BY satis_id;

-- 16-cı tapşırıq
SELECT satis_id,
       CAST(qiymet AS VARCHAR)                    AS qiymet_metn,
       CONCAT(satis_id, '-', UPPER(TRIM(mehsul))) AS satis_kodu,
       DATE '2024-12-31' - tarix                  AS qalan_gun
FROM satislar
ORDER BY satis_id;

-- 17-ci tapşırıq
SELECT INITCAP(satici)                              AS satici,
       COUNT(*)                                     AS satis_sayi,
       COUNT(endirim_faiz)                          AS endirim_qeyd_olunan,
       COUNT(*) FILTER (WHERE endirim_faiz > 0)     AS endirimli_satis,
       ROUND(COUNT(*) FILTER (WHERE endirim_faiz > 0) * 100.0 / COUNT(*), 1) AS endirimli_faiz
FROM satislar
GROUP BY INITCAP(satici)
ORDER BY endirimli_faiz DESC, satici;

-- 18-ci tapşırıq
SELECT satis_id,
       UPPER(TRIM(mehsul)) AS mehsul_adi,
       qiymet,
       CASE
           WHEN qiymet >= 1000 THEN 'Bahali'
           WHEN qiymet >= 300  THEN 'Orta'
           ELSE 'Ucuz'
       END AS qiymet_kateqoriyasi
FROM satislar
ORDER BY qiymet DESC;

-- 19-cu tapşırıq
SELECT satis_id,
       endirim_faiz,
       CASE
           WHEN endirim_faiz IS NULL OR endirim_faiz = 0 THEN 'Endirim yoxdur'
           WHEN endirim_faiz >= 15 THEN 'Boyuk endirim'
           ELSE 'Kicik endirim'
       END AS endirim_statusu
FROM satislar
ORDER BY satis_id;

-- 20-ci tapşırıq
SELECT COUNT(*)                                                  AS umumi_say,
       SUM(CASE WHEN kateqoriya = 'Texnika' THEN 1 ELSE 0 END)  AS texnika_sayi,
       SUM(CASE WHEN kateqoriya = 'Aksesuar' THEN 1 ELSE 0 END) AS aksesuar_sayi
FROM satislar;

-- 21-ci tapşırıq
SELECT COUNT(*)               AS satis_sayi,
       COUNT(seher)           AS seheri_olan,
       COUNT(DISTINCT satici) AS satici_sayi,
       SUM(qiymet * miqdar)   AS umumi_dovriyye,
       ROUND(AVG(qiymet), 2)  AS orta_qiymet,
       MIN(qiymet)            AS en_ucuz,
       MAX(qiymet)            AS en_bahali
FROM satislar;

-- 22-ci tapşırıq
SELECT COALESCE(seher, 'Namelum') AS seher_adi,
       COUNT(*)                   AS satis_sayi,
       SUM(qiymet * miqdar)       AS dovriyye
FROM satislar
GROUP BY COALESCE(seher, 'Namelum')
ORDER BY dovriyye DESC;

-- 23-cü tapşırıq
SELECT INITCAP(satici)      AS satici,
       COUNT(*)             AS satis_sayi,
       SUM(qiymet * miqdar) AS dovriyye
FROM satislar
WHERE qiymet > 50
GROUP BY INITCAP(satici)
HAVING SUM(qiymet * miqdar) > 5000
ORDER BY dovriyye DESC;

-- 24-cü tapşırıq
SELECT UPPER(TRIM(mehsul))       AS mehsul_adi,
       COUNT(*)                  AS satis_sayi,
       MIN(qiymet)               AS en_ucuz,
       MAX(qiymet)               AS en_bahali,
       MAX(qiymet) - MIN(qiymet) AS ferq
FROM satislar
GROUP BY UPPER(TRIM(mehsul))
HAVING COUNT(*) > 1
ORDER BY ferq DESC, mehsul_adi;

-- 25-ci tapşırıq
SELECT COALESCE(seher, 'Namelum')                      AS seher_adi,
       STRING_AGG(DISTINCT UPPER(TRIM(mehsul)), ', ')  AS mehsullar
FROM satislar
GROUP BY COALESCE(seher, 'Namelum')
ORDER BY seher_adi;

-- 26-cı tapşırıq
SELECT satis_id,
       UPPER(TRIM(mehsul))                       AS mehsul_adi,
       qiymet,
       ROW_NUMBER() OVER (ORDER BY qiymet DESC)  AS sira_nomresi,
       RANK()       OVER (ORDER BY qiymet DESC)  AS rank_yeri,
       DENSE_RANK() OVER (ORDER BY qiymet DESC)  AS dense_rank_yeri
FROM satislar
ORDER BY sira_nomresi;

-- 27-ci tapşırıq
SELECT COALESCE(seher, 'Namelum') AS seher_adi,
       satis_id,
       qiymet * miqdar            AS mebleg,
       RANK() OVER (PARTITION BY COALESCE(seher, 'Namelum')
                    ORDER BY qiymet * miqdar DESC) AS seher_sirasi
FROM satislar
ORDER BY seher_adi, seher_sirasi;

-- 28-ci tapşırıq
SELECT satis_id,
       qiymet * miqdar AS mebleg,
       ROUND(qiymet * miqdar * 100 / SUM(qiymet * miqdar) OVER (), 2) AS pay_faiz
FROM satislar
ORDER BY pay_faiz DESC;

-- 29-cu tapşırıq
SELECT satis_id,
       tarix,
       qiymet * miqdar                             AS mebleg,
       LAG(qiymet * miqdar)  OVER (ORDER BY tarix) AS evvelki_mebleg,
       LEAD(qiymet * miqdar) OVER (ORDER BY tarix) AS sonraki_mebleg,
       qiymet * miqdar - LAG(qiymet * miqdar) OVER (ORDER BY tarix) AS evvelkinden_ferq,
       SUM(qiymet * miqdar)  OVER (ORDER BY tarix) AS yigilan_cem
FROM satislar
ORDER BY tarix;

-- 30-cu tapşırıq
SELECT satis_id,
       qiymet * miqdar                                 AS mebleg,
       NTILE(4) OVER (ORDER BY qiymet * miqdar DESC)   AS ceyrek
FROM satislar
ORDER BY mebleg DESC;

-- 31-ci tapşırıq
SELECT t.satis_id, t.mehsul_adi, t.qiymet
FROM (SELECT satis_id,
             UPPER(TRIM(mehsul))                      AS mehsul_adi,
             qiymet,
             DENSE_RANK() OVER (ORDER BY qiymet DESC) AS yer
      FROM satislar) AS t
WHERE t.yer = 2
ORDER BY t.satis_id;

-- 32-ci tapşırıq
SELECT t.satici, t.satis_id, t.mehsul_adi, t.mebleg
FROM (SELECT INITCAP(satici)     AS satici,
             satis_id,
             UPPER(TRIM(mehsul)) AS mehsul_adi,
             qiymet * miqdar     AS mebleg,
             ROW_NUMBER() OVER (PARTITION BY satici ORDER BY qiymet * miqdar DESC, satis_id) AS r
      FROM satislar) AS t
WHERE t.r = 1
ORDER BY t.mebleg DESC;

-- 33-cü tapşırıq
SELECT t.tarix, t.mebleg, t.evvelki_mebleg, t.mebleg - t.evvelki_mebleg AS ferq
FROM (SELECT tarix,
             qiymet * miqdar                            AS mebleg,
             LAG(qiymet * miqdar) OVER (ORDER BY tarix) AS evvelki_mebleg
      FROM satislar) AS t
WHERE t.evvelki_mebleg IS NOT NULL
ORDER BY ferq ASC
LIMIT 1;

-- 34-cü tapşırıq
WITH ayliq AS (
    SELECT DATE_TRUNC('month', tarix)::date AS ay,
           SUM(qiymet * miqdar)             AS dovriyye
    FROM satislar
    GROUP BY DATE_TRUNC('month', tarix)::date
)
SELECT TO_CHAR(ay, 'MM-YYYY')           AS ay_adi,
       dovriyye,
       LAG(dovriyye) OVER (ORDER BY ay) AS evvelki_dovriyye,
       ROUND((dovriyye - LAG(dovriyye) OVER (ORDER BY ay)) * 100
             / LAG(dovriyye) OVER (ORDER BY ay), 1) AS artim_faizi
FROM ayliq
ORDER BY ay;

-- 35-ci tapşırıq
SELECT TO_CHAR(t.tarix, 'MM-YYYY') AS ay, t.satis_id, t.tarix, t.mehsul_adi
FROM (SELECT satis_id,
             tarix,
             UPPER(TRIM(mehsul)) AS mehsul_adi,
             ROW_NUMBER() OVER (PARTITION BY DATE_TRUNC('month', tarix) ORDER BY tarix) AS r
      FROM satislar) AS t
WHERE t.r = 1
ORDER BY t.tarix;

-- 36-cı tapşırıq
SELECT t.satis_id, t.mehsul_adi, t.mebleg, t.yigilan_cem,
       ROUND(t.yigilan_cem * 100 / t.umumi_cem, 2) AS yigilan_faiz
FROM (SELECT satis_id,
             UPPER(TRIM(mehsul)) AS mehsul_adi,
             qiymet * miqdar     AS mebleg,
             SUM(qiymet * miqdar) OVER (ORDER BY qiymet * miqdar DESC, satis_id
                                        ROWS UNBOUNDED PRECEDING) AS yigilan_cem,
             SUM(qiymet * miqdar) OVER () AS umumi_cem
      FROM satislar) AS t
WHERE t.yigilan_cem - t.mebleg < t.umumi_cem * 0.5
ORDER BY t.mebleg DESC;

-- 37-ci tapşırıq
SELECT COALESCE(seher, 'Namelum') AS seher_adi,
       SUM(qiymet * miqdar)       AS dovriyye,
       ROUND(SUM(qiymet * miqdar) * 100 / SUM(SUM(qiymet * miqdar)) OVER (), 1) AS pay_faiz
FROM satislar
GROUP BY COALESCE(seher, 'Namelum')
ORDER BY dovriyye DESC;

-- 38-ci tapşırıq
SELECT t.satici, t.evvelki_tarix, t.sonraki_tarix, t.sonraki_tarix - t.evvelki_tarix AS fasile_gun
FROM (SELECT INITCAP(satici) AS satici,
             LAG(tarix) OVER (PARTITION BY satici ORDER BY tarix) AS evvelki_tarix,
             tarix AS sonraki_tarix
      FROM satislar) AS t
WHERE t.evvelki_tarix IS NOT NULL
ORDER BY fasile_gun DESC, t.evvelki_tarix
LIMIT 3;

-- 39-cu tapşırıq
SELECT t.seher, t.satis_id, t.qiymet, ROUND(t.seher_ortasi, 2) AS seher_orta_qiymeti
FROM (SELECT COALESCE(seher, 'Namelum') AS seher,
             satis_id,
             qiymet,
             AVG(qiymet) OVER (PARTITION BY seher) AS seher_ortasi
      FROM satislar) AS t
WHERE t.qiymet > t.seher_ortasi
ORDER BY t.seher, t.qiymet DESC;

-- 40-cı tapşırıq
SELECT UPPER(satici) AS satici_adi,
       COUNT(*)      AS satis_sayi,
       ROUND(SUM(qiymet * miqdar * (1 - COALESCE(endirim_faiz, 0) / 100.0)), 2) AS xalis_dovriyye,
       ROUND(AVG(qiymet), 1) AS orta_qiymet,
       CASE
           WHEN SUM(qiymet * miqdar) >= 6000 THEN 'Ulduz'
           WHEN SUM(qiymet * miqdar) >= 5000 THEN 'Yaxsi'
           ELSE 'Zeif'
       END AS status
FROM satislar
GROUP BY UPPER(satici)
HAVING COUNT(*) >= 3
ORDER BY xalis_dovriyye DESC;
