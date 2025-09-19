-- DVD Rental Veritabanı SQL Sorguları
-- Tarih: 19 Eylül 2025

-- =====================================================
-- SORU 1: Film tablosunda replacement_cost BETWEEN 12.99 AND 16.99
-- =====================================================

-- Film tablosundaki tüm sütunları, replacement_cost değeri 12.99'dan büyük eşit 
-- ve 16.99'dan küçük eşit olan kayıtlar için listele
SELECT * 
FROM film 
WHERE replacement_cost BETWEEN 12.99 AND 16.99
ORDER BY replacement_cost;

-- =====================================================
-- SORU 2: Actor tablosunda first_name IN ('Penelope', 'Nick', 'Ed')
-- =====================================================

-- Actor tablosundan first_name ve last_name sütunlarını,
-- first_name değeri 'Penelope', 'Nick' veya 'Ed' olan kayıtlar için listele
SELECT first_name, last_name 
FROM actor 
WHERE first_name IN ('Penelope', 'Nick', 'Ed')
ORDER BY first_name, last_name;

-- =====================================================
-- SORU 3: Film tablosunda multiple IN koşulları
-- =====================================================

-- Film tablosundaki tüm sütunları,
-- rental_rate 0.99, 2.99, 4.99 VE replacement_cost 12.99, 15.99, 28.99 
-- olan kayıtlar için listele
SELECT * 
FROM film 
WHERE rental_rate IN (0.99, 2.99, 4.99) 
  AND replacement_cost IN (12.99, 15.99, 28.99)
ORDER BY rental_rate, replacement_cost;

-- =====================================================
-- BONUS: Sonuçları analiz etmek için sayım sorguları
-- =====================================================

-- Soru 1 için toplam kayıt sayısı
SELECT COUNT(*) as total_films_between_cost
FROM film 
WHERE replacement_cost BETWEEN 12.99 AND 16.99;

-- Soru 2 için toplam kayıt sayısı
SELECT COUNT(*) as total_actors_with_names
FROM actor 
WHERE first_name IN ('Penelope', 'Nick', 'Ed');

-- Soru 3 için toplam kayıt sayısı
SELECT COUNT(*) as total_films_matching_criteria
FROM film 
WHERE rental_rate IN (0.99, 2.99, 4.99) 
  AND replacement_cost IN (12.99, 15.99, 28.99);
