#!/bin/bash
#==============================================================================
#GRUP BİLGİLERİ (Grup 3-3 -> Ödev: odev_14)
#S/N | Okul No | Adı Soyadı
#15 | 25903011 | SEMİH ÇELİKEL
#16 | 25903014 | RANA BEDRİYE DAĞTEKİN
#17 | 25904001 | ALAATTİN EFE YURTERİ
#18 | 25904004 | SÜLEYMAN ESER DİNÇ
#19 | 25904007 | ERTÜMEN YAYLA
#20 | 25904010 | EMİRHAN ESENOĞLU
#21 | 25904016 | MEHMET ENES KAYA
#==============================================================================
#==========================================
#Grup Üyeleri:
#(Buraya okul numaraları ve adlar yazılacak)
#==========================================
#9. MADDE: Ekrana biçimli bir bölüm başlığı basan fonksiyonu
baslik_yaz() {
    yankı ""
    yankı "=================================================="
    yankı ">>>1 dolar"
    yankı "=================================================="
}
#--- DİĞER ADIMLARIN ÖRNEK KULLANIMI ---
#1. Adımdan önce çağrımı:
baslik_yaz"1. Argüman Kontrolü"
#(1. çıldırtıcı kodlar buraya gelecek)
#2.Adımdan önce çağrımı:
baslik_yaz"2. Çalışma Dizini Hazırlama"
#(2. çıldırtıcı kodlar buraya gelecek)
#3. Adımdan önce çağrımı:
baslik_yaz"3. İşlem Sayısını Bulma"
#(3. çıldırtıcı kodlar buraya gelecek)
#4. Adımdan önce çağrımı:
baslik_yaz"4. En Fazla Bellek Kullanan Süreç"
#(4. çıldırtıcı kodlar buraya gelecek)
#5. Adımdan önce çağrımı:
baslik_yaz"5. Proses Listesi Analizi"
#(5. çıldırtıcı kodlar buraya gelecek)
#6. Adımdan önce çağrımı:
baslik_yaz"6. Koşullu Durum Değerlendirmesi"
#(6. çıldırtıcı kodlar buraya gelecek)
#7. Adımdan önce çağrımı:
baslik_yaz"7. Arşivleme"
#(7. çıldırtıcı kodlar buraya gelecek)
#8. Adımdan önce çağrımı:
baslik_yaz"8. Ayarı"
#(8. çıldırtıcı kodlar buraya gelecek)
#Bölümün başlığına yazdıran fonksiyon
baslik_yaz() {
    yankı " "
    yankı "======================================="
    yankı " 1 dolar "
    yankı "======================================="
}
#==============================================================================
#GÖREV 1 - ARGÜMAN KONTROLÜ
#==============================================================================
baslik_yaz"GÖREV 1: Argüman Kontrolü"
#Argüman girilmiş mi kontrol edilir
eğer[-z "1 dolar"]; Daha sonra
    yankı "Hata: Bir dizin yolu belirtilmedi!"
    yankı "Kullanım:0 dolar<dizin_yolu>"
    çıkış1
fi
#İlk değişkenlik değişken atanır
RAPOR_YOLU="1 dolar"
#Dizinin mevcut olup olmadığı kontrol edilir
eğer[! -D "$RAPOR_YOLU"]; Daha sonra
    yankı "Hata: belirtilen mevcut dizin değil!"
    çıkış1
fi
yankı "Argüman kontrolü başarılı."
yankı "Hedef dizin:$RAPOR_YOLU"
#==============================================================================
#GÖREV 2 - ÇALIŞMA DİZİNİ HAZIRLAMA
#==============================================================================
baslik_yaz"GÖREV 2: Çalışma Dizini Hazırlama"
#Çalışma dizini
ALISMA_ALANI="$EV/surec_rapor"
#Dizinin eski hali varsa silinir
eğer[-D "$CALISMA_ALANI"]; Daha sonra
    yankı "Eski çalışma dizisi siliniyor..."
    rm -rf"$CALISMA_ALANI"
fi
#Yeni çalışma dizini oluşturmak
mkdir -p"$CALISMA_ALANI"
yankı "Yeni çalışma dizisi şunları içeriyordu:"
yankı "$CALISMA_ALANI"
#==============================================================================
#BİLGİLENDİRME
#==============================================================================
yankı " "
yankı "İlk iki görevi başarıyla tamamlandı."
#==============================================================================
#GÖREV 3 - SÜREÇ SAYISINI BULMA
#==============================================================================
baslik_yaz"GÖREV 3: Süreç Sayısını Bulma"
#ps -e çıkışındaki başlık satırını (tail -n +2 ile) atlayıp,
#toplam süreç sayısını wc -l ile sayıyoruz.
TOPLAM_SUREC=$(ps -e|kuyruk -n +2|wc -l)
#İstemde belirtilen "Toplam süreç: N" formatını yazdırıyoruz.
yankı "Toplam süreç:$TOPLAM_SUREC"
# ==============================================================================
# GÖREV 4 - EN FAZLA BELLEK KULLANAN SÜREÇ (BELLEK CANAVARI)
# ==============================================================================

baslik_yaz "GÖREV 4: En Yüksek Bellek (%MEM) Kullanım Süreci"

# Başlık satırını atlayıp gerçek süreçleri bellek sütununa göre sıralar ve en yüksek olanı seçer
BELLEK_CANAVARI=$(ps aux | tail -n +2 | sort -nk 4 | tail -n 1)
SUREC_ADI=$(echo "$BELLEK_CANAVARI" | awk '{print $11}')
BELLEK_YUZDESI=$(echo "$BELLEK_CANAVARI" | awk '{print $4}')

# Bilgiler raporlanıyor
echo "En Fazla Bellek Tüketen Süreç: $SUREC_ADI"
echo "Kullanılan Bellek Yüzdesi: %$BELLEK_YUZDESI"
#==============================================================================
#GÖREV 5 - SÜREÇ LİSTESİ ANALİZİ
#==============================================================================
baslik_yaz"GÖREV 5: Süreç Listesi Analizi"
UZET_DOSYASI="$CALISMA_ALANI/surec_ozeti.txt"
#Eski özet dosyası varsa temizle
> "$OZET_DOSYASI"
#Verilen dizideki tüm .txt tara
için dosya içinde "$RAPOR_YOLU"/*.txt; Yapmak
    #Dizinin boşsa hata vermemesi için kontrol
    [-F "$dosya"]|| devam etmek
    #Dosyanın içindeki "bash" ifadelerinin miktarını bul
    BASH_SAYISI=$(grep -c"vurmak" "$dosya")
    #Sonucu özet dosyasına ekle
    yankı "$(temel ad"$dosya"):$BASH_SAYISIbash süreci" >> "$OZET_DOSYASI"
Tamamlandı
#Birleştirilen özet miktarın çıktısı
yankı "Süreç tamamlayıcısı:"
kedi"$OZET_DOSYASI"
#==============================================================================
#GÖREV 6 - KOŞULLU DURUM DEĞERLENDİRMESİ
#==============================================================================
baslik_yaz"GÖREV 6: Koşullu Durum Değerlendirmesi"
#Görev 3'te tanımlanmış TOPLAM_SUREC değişkeninin kontrolü
#-gt (büyüktür) operatörüyle 200'den büyük mü diye bakılır
eğer["$TOPLAM_SUREC" -gt200]; Daha sonra
    #Süreç sayısı 200'den büyükse istenilen metin yazdırılır
    yankı "SİSTEM YÜKÜ: AĞIR"
başka
    #Süreç sayısı 200 veya daha az istenen metin yazdırılır
    yankı "SİSTEM YÜKÜ: HAFİF"
fi
#==============================================================================
#GÖREV 7 - ARŞİVLEME
#==============================================================================
baslik_yaz"GÖREV 7: Arşivleme"
#Güncel tarih bilgisi YYYYAAGG formatında atanır
TARIH=$(tarih +%Y%m%d)
#Arşivlenenlerin adı ve konumu belirlendi
ARSIV_DOSYASI="$CALISMA_ALANI/surec_yedek_$TARIH.tar.gz"
#Kritik Kontrol: İlgili dizide hiç .txt dosyası var mı bakılır
eğerls"$RAPOR_YOLU"/*.txt>/dev/null2>&1; Daha sonra
    #.txt dosyaları varsa tar arşivi oluşturulur
    #cd ile arşive mutlak yolun yazılması engellenir
    (CD"$RAPOR_YOLU" &&tar -czf"$ARSIV_DOSYASI" *.txt)
    yankı "Arşivleme işlemi başarıyla tamamlandı."
    yankı "Arşiv yeri:$ARSIV_DOSYASI"
başka
    #Dizide hiç .txt dosyası yoksa boş arşiv üretilir
    tar -czf"$ARSIV_DOSYASI"--dosyalar /dev/null'dan
    yankı "Uyarı: belirtilen dizide .txt dosyası oluştu, boş arşiv mevcut."
fi
#==============================================================================
#GÖREV 8 - ARŞİV İZİNLERİ
#==============================================================================
#Arşivlenmelerinin izinlerini rw-r--r-- (644) yapar
