-- Yeşil Market ürün kataloğu (İçerik: Dilara Bakır)
-- veritabani.sql içe aktarıldıktan sonra çalıştırılır. Tekrar çalıştırılırsa ürünler çoğalmaz.
SET NAMES utf8mb4;
USE yesil_market;

-- Var olan 6 ürünün açıklamaları ve fotoğrafları (adlar ve fiyatlar aynı kalır)
UPDATE urunler SET aciklama = 'Günlük taze toplanmış, sulu ve kokulu tarla domatesi.', resim_yolu = 'img/domates.jpg' WHERE ad = 'Domates';
UPDATE urunler SET aciklama = 'İnce kabuklu, çıtır çıtır. Salataya da cacığa da yakışır.', resim_yolu = 'img/salatalik.jpg' WHERE ad = 'Salatalık';
UPDATE urunler SET aciklama = 'Mis kokulu, sert ve sulu gerçek Amasya elması.', resim_yolu = 'img/elma-amasya.jpg' WHERE ad = 'Elma (Amasya)';
UPDATE urunler SET aciklama = 'Kızartması da yemeği de güzel olan sarı patates.', resim_yolu = 'img/patates.jpg' WHERE ad = 'Patates';
UPDATE urunler SET aciklama = 'Bol sulu Finike portakalı. Hem sıkmalık hem sofralık.', resim_yolu = 'img/portakal-finike.jpg' WHERE ad = 'Portakal (Finike)';
UPDATE urunler SET aciklama = 'Taze ve diri yapraklı ıspanak. Yemeklik ve böreklik.', resim_yolu = 'img/ispanak.jpg' WHERE ad = 'Ispanak';

-- Yeni 9 ürün (hepsi kiloyla satılır)
INSERT INTO urunler (ad, kategori, kilo_fiyati, aciklama, resim_yolu)
SELECT y.ad, y.kategori, y.kilo_fiyati, y.aciklama, y.resim_yolu
FROM (
  SELECT 'Kuru Soğan' AS ad, 'sebze' AS kategori, 45.00 AS kilo_fiyati, 'Her yemeğin temeli, sert ve kuru yemeklik soğan.' AS aciklama, 'img/kuru-sogan.jpg' AS resim_yolu
  UNION ALL SELECT 'Havuç', 'sebze', 45.00, 'Tatlı ve kıtır havuç. Çiğ de yenir, yemeğe de girer.', 'img/havuc.jpg'
  UNION ALL SELECT 'Biber (Dolmalık)', 'sebze', 95.00, 'Etli ve diri, tam dolmalık yeşil biber.', 'img/dolmalik-biber.jpg'
  UNION ALL SELECT 'Patlıcan', 'sebze', 130.00, 'Parlak kabuklu kemer patlıcan. Kızartmalık ve yemeklik.', 'img/patlican.jpg'
  UNION ALL SELECT 'Pırasa', 'sebze', 55.00, 'Tam mevsiminde, zeytinyağlı yemeklik taze pırasa.', 'img/pirasa.jpg'
  UNION ALL SELECT 'Muz (Yerli)', 'meyve', 100.00, 'Akdeniz''den gelen, tatlı ve kokulu yerli muz.', 'img/muz.jpg'
  UNION ALL SELECT 'Mandalina', 'meyve', 55.00, 'Kolay soyulan, tatlı ve sulu kış mandalinası.', 'img/mandalina.jpg'
  UNION ALL SELECT 'Limon', 'meyve', 45.00, 'Bol sulu limon. Çorbaya, salataya, çaya.', 'img/limon.jpg'
  UNION ALL SELECT 'Nar', 'meyve', 75.00, 'Kırmızı taneli, tatlı ve bol sulu nar.', 'img/nar.jpg'
) AS y
WHERE NOT EXISTS (SELECT 1 FROM urunler u WHERE u.ad = y.ad);
