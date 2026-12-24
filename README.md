# Kurum Aracı Tahsis Sistemi

Sistem Analizi ve Tasarımı dersi dönem sonu ödevi.

- **Hazırlayan:** Enes ÇALIŞKAN, 2501022003
- **Öğretim elemanı:** Tuncay Sevindik
- **Teslim tarihi:** 25.12.2026

Kurgusal Kuzey Yaka Altyapı Hizmetleri A.Ş.'nin 8 havuz aracı için talep, onay, tahsis, teslim ve iade sürecini yöneten sistemin analizi, tasarımı ve çalışan veritabanı. Üç rol (personel, birim amiri, filo sorumlusu), altı tablo ve sekiz ekran içerir.

## Klasörler

| Klasör | İçerik |
|---|---|
| `rapor/` | Sistem Tasarım Dosyası (PDF) |
| `diyagramlar/` | Mermaid kaynakları (`.mmd`) ve PNG/SVG çıktıları |
| `ekranlar/` | Google Stitch ile üretilen sekiz ekran (`E-01` – `E-08`) ve kullanılan istemler (`stitch-istemleri.md`) |
| `veritabani/` | Tablolar, örnek veri, sorgular ve test betiği |

Ekranlar Google Stitch’te iki istemle üretilmiş, görüntüler üzerinde elle düzenleme yapılmamıştır.

## Veritabanını çalıştırma

Python 3 yeterlidir, ek paket gerekmez. Komut tabloları boş bir veritabanında kurar, örnek veriyi yükler, dört sorguyu ve 20 testi çalıştırır:

```
python veritabani/testler.py
```

`sqlite3` komut satırı aracıyla:

```
sqlite3 arac.db ".read veritabani/01-tablolar.sql" ".read veritabani/02-ornek-veri.sql" ".read veritabani/03-sorgular.sql"
```

Yapay zekâ kullanımı raporun Ek D bölümünde belirtilmiştir.
