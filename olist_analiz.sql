-- 1. Analiz: Aylara göre toplam sipariş sayısı ve ciro ne kadar?
SELECT 
    FORMAT(o.order_purchase_timestamp, 'yyyy-MM') AS Ay,
    COUNT(DISTINCT o.order_id) AS Siparis_Sayisi,
    ROUND(SUM(oi.price)/100.0, 2) AS Toplam_Ciro
FROM olist_orders_dataset o
INNER JOIN olist_order_items_dataset oi 
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY FORMAT(o.order_purchase_timestamp, 'yyyy-MM')
ORDER BY Ay;

-- 2. Analiz: Müşteri puanına göre ortalama teslimat süresi (gün) kaç?
SELECT 
    r.review_score AS Musteri_Puani,
    COUNT(o.order_id) AS Siparis_Adedi,
    AVG(DATEDIFF(DAY, o.order_purchase_timestamp, o.order_delivered_customer_date)) AS Ortalama_Teslimat_Gunu
FROM olist_orders_dataset o
INNER JOIN olist_order_reviews_dataset r 
    ON o.order_id = r.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY r.review_score
ORDER BY Musteri_Puani DESC;

-- 3. Analiz: Eyaletlere göre toplam sipariş sayısı ve ciro (3 Tablo Birleştirme)
SELECT 
    c.customer_state AS Eyalet,
    COUNT(DISTINCT o.order_id) AS Siparis_Sayisi,
    ROUND(SUM(oi.price) / 100.0, 2) AS Toplam_Ciro
FROM olist_orders_dataset o
INNER JOIN olist_customers_dataset c 
    ON o.customer_id = c.customer_id
INNER JOIN olist_order_items_dataset oi 
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY Toplam_Ciro DESC;

-- 4. Analiz: Ödeme yöntemlerine göre işlem sayısı ve ortalama taksit
SELECT 
    payment_type AS Odeme_Yontemi,
    COUNT(order_id) AS Islem_Sayisi,
    ROUND(AVG(CAST(payment_installments AS FLOAT)), 1) AS Ortalama_Taksit,
    ROUND(SUM(payment_value) / 100.0, 2) AS Toplam_Tutar
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY Islem_Sayisi DESC;