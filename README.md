# Olist E-Ticaret Satış ve Müşteri Memnuniyeti Analizi

Bu projede, Brezilya'nın önde gelen pazaryerlerinden Olist'e ait yaklaşık 100.000 siparişlik gerçek e-ticaret veri seti uçtan uca analiz edilerek yönetici seviyesinde interaktif bir rapor oluşturulmuştur.

## Kullanılan Araçlar
* **SQL Server (SSMS):** İlişkisel tabloların birleştirilmesi (`JOIN`), veri doğrulama ve temel iş metriklerinin sorgulanması
* **Power BI & Power Query:** Veri temizleme, veri modelleme ve interaktif dashboard tasarımı

## Dashboard Görünümü
![Olist E-Ticaret Dashboard](dashboard.png)

## Öne Çıkan Analiz Bulguları
* **Satış Trendi:** Toplam 99.441 siparişte 13,59 Milyon BRL ciro elde edilmiş; aylık bazda en yüksek satış zirvesi Kasım 2017 (Black Friday) döneminde gerçekleşmiştir.
* **Bölgesel Yoğunluk:** Toplam cironun ve sipariş hacminin açık ara en büyük kısmı São Paulo (`SP`) eyaletinde yoğunlaşmakta, onu Rio de Janeiro (`RJ`) ve Minas Gerais (`MG`) takip etmektedir.
* **Ödeme Tercihleri:** Müşterilerin büyük çoğunluğu ödemelerde kredi kartını tercih etmektedir.
* **Müşteri Memnuniyeti:** Genel ortalama müşteri puanı 4,09 / 5,00 seviyesindedir; siparişlerin büyük kısmı 5 yıldız alırken teslimat gecikmeleri düşük puanların ana nedenini oluşturmaktadır.

## Depo İçeriği
* `olist_analiz.sql`: Veri keşfi ve iş sorularına yanıt veren SQL sorguları
* `olist_dashboard.pbix`: İnteraktif Power BI çalışma dosyası
