-- Kurum Aracı Tahsis Sistemi - sorgular
-- Örnek veriyle aynı sonucu vermesi için dönem ve "şimdi" değeri sabit yazılmıştır.
-- Gerçek kullanımda bunlar ekrandan gelir / datetime('now','localtime') olur.

-- S-1 | R-01 Aylık Araç Kullanım Raporu (İ-10) | LEFT JOIN + GROUP BY
-- LEFT JOIN: o ay hiç kullanılmayan araçlar da 0 km ile listelenir.
SELECT a.plaka                                             AS "Plaka",
       a.marka_model                                       AS "Araç",
       COUNT(th.tahsis_id)                                 AS "Görev",
       COALESCE(SUM(th.donus_km - th.cikis_km), 0)         AS "Toplam km",
       COALESCE(ROUND(AVG(th.donus_km - th.cikis_km), 1), 0) AS "Ort. km",
       COALESCE(SUM(th.iade_zamani > t.bitis_zamani), 0)   AS "Geç iade"
  FROM arac a
  LEFT JOIN tahsis th ON th.arac_id = a.arac_id
                     AND th.iade_zamani IS NOT NULL
                     AND strftime('%Y-%m', th.teslim_zamani) = '2026-11'
  LEFT JOIN talep t   ON t.talep_id = th.talep_id
 GROUP BY a.arac_id, a.plaka, a.marka_model
 ORDER BY "Toplam km" DESC, a.plaka;

-- S-2 | R-02 Birim Km Kotası Raporu (İ-11) | JOIN + GROUP BY
SELECT b.birim_adi                                         AS "Birim",
       COUNT(th.tahsis_id)                                 AS "Görev",
       COALESCE(SUM(th.donus_km - th.cikis_km), 0)         AS "Kullanılan km",
       b.aylik_km_kotasi                                   AS "Kota (km)",
       ROUND(100.0 * COALESCE(SUM(th.donus_km - th.cikis_km), 0)
             / b.aylik_km_kotasi, 1)                       AS "Kullanım %",
       CASE WHEN COALESCE(SUM(th.donus_km - th.cikis_km), 0) > b.aylik_km_kotasi
            THEN 'Aşıldı' ELSE 'Uygun' END                 AS "Sonuç"
  FROM birim b
  LEFT JOIN kullanici k ON k.birim_id = b.birim_id
  LEFT JOIN talep t     ON t.kullanici_id = k.kullanici_id
  LEFT JOIN tahsis th   ON th.talep_id = t.talep_id
                       AND th.iade_zamani IS NOT NULL
                       AND strftime('%Y-%m', th.teslim_zamani) = '2026-11'
 GROUP BY b.birim_id, b.birim_adi, b.aylik_km_kotasi
 ORDER BY "Kullanım %" DESC;

-- S-3 | R-03 Geciken İadeler Listesi (İ-09) | JOIN
SELECT th.tahsis_id                                        AS "Tahsis no",
       a.plaka                                             AS "Plaka",
       k.ad_soyad                                          AS "Personel",
       b.birim_adi                                         AS "Birim",
       t.bitis_zamani                                      AS "Planlanan iade",
       ROUND((julianday('2026-12-24 17:00') - julianday(t.bitis_zamani)) * 24, 1)
                                                           AS "Gecikme (saat)"
  FROM tahsis th
  JOIN talep t     ON t.talep_id = th.talep_id
  JOIN kullanici k ON k.kullanici_id = t.kullanici_id
  JOIN birim b     ON b.birim_id = k.birim_id
  JOIN arac a      ON a.arac_id = th.arac_id
 WHERE th.teslim_zamani IS NOT NULL
   AND th.iade_zamani IS NULL
   AND t.bitis_zamani < '2026-12-24 17:00'
 ORDER BY t.bitis_zamani;

-- S-4 | E-05 ekranı: 18 numaralı talebe tahsis edilebilecek araçlar (İ-06, İ-07) | NOT EXISTS
SELECT a.plaka         AS "Plaka",
       a.marka_model   AS "Araç",
       a.koltuk_sayisi AS "Koltuk",
       a.guncel_km     AS "Güncel km",
       a.muayene_bitis AS "Muayene bitiş"
  FROM arac a
  JOIN talep t ON t.talep_id = 18
 WHERE a.durum = 'AKTIF'
   AND a.muayene_bitis >= date(t.bitis_zamani)
   AND a.koltuk_sayisi >= t.yolcu_sayisi
   AND NOT EXISTS (SELECT 1
                     FROM tahsis th
                     JOIN talep eski ON eski.talep_id = th.talep_id
                    WHERE th.arac_id = a.arac_id AND th.iade_zamani IS NULL
                      AND eski.baslangic_zamani < t.bitis_zamani
                      AND eski.bitis_zamani     > t.baslangic_zamani)
 ORDER BY a.koltuk_sayisi, a.guncel_km;
