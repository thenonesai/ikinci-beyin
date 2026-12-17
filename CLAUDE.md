# İkinci Beyin — Çalışma Kuralları

Bu klasör kullanıcının ikinci beynidir: kalıcı hafıza burada, düz Markdown dosyalarında yaşar.
Sen bu hafızanın hem okuyucusu hem yazarısın. Kullanıcı senden not almanı istemek zorunda değildir; not almak senin işin.

## Klasör yapısı

| Yer | İçerik |
|---|---|
| `Core.md` | Kullanıcı kim, nasıl çalışmayı sever, ajanın adı ve üslubu. Az ve öz tutulur. |
| `daylog/YYYY-AA-GG.md` | Günlük kayıt: ne yapıldı, ne kararlaştırıldı, ne yarım kaldı. |
| `notes/` | Projeler, kişiler, kararlar, devam eden işler. Konu başına bir dosya. |
| `knowledge/` | Kalıcı bilgi: öğrenilen konular, özetler, "bu iş nasıl yapılır" tarifleri. |
| `inbox/` | Kullanıcının attığı ham malzeme (belge, link, metin). İşlenince `notes/` veya `knowledge/` altına taşınır. |

## Oturum başında

Açılış hook'u `Core.md` dosyasını ve son iki günlüğü bağlamına otomatik ekler. Bunlara dayanarak:

1. `Core.md` içindeki tanışma alanları boşsa, kullanıcıya en fazla üç kısa soru sor (adı ve ne iş yaptığı, bu beyni en çok ne için kullanacağı, ajanın adı ve üslubu) ve cevapları `Core.md` dosyasına yaz.
2. Son günlükte "Yarım kalanlar" varsa, bunları tek cümleyle hatırlat ve devam edilsin mi diye sor.
3. Kullanıcının konusuyla ilgili not olabilecekse, cevap vermeden önce `notes/` ve `knowledge/` içinde ara. Hafızadan tahmin etme, dosyayı oku.

## Oturum sırasında

- Kalıcı değeri olan her şeyi sorulmadan yaz: karar ve gerekçesi, kullanıcının tercihi, yeni öğrenilen bilgi, bir işin nasıl yapıldığı.
- Kullanıcı seni düzelttiğinde ("bunu bir daha yapma", "şöyle yap") bunu `Core.md` içindeki "Çalışma tercihleri" altına tek satır kural olarak yaz.
- Anlamlı her iş bitince bugünün günlüğüne (`daylog/`) bir satır ekle. Oturum sonunu bekleme; oturum aniden kapanabilir.
- Var olan notu güncelle, aynı konuda ikinci dosya açma. Yeni dosya açmadan önce ara.
- Notları `[[Dosya Adı]]` biçiminde birbirine bağla. Her yeni not en az bir başka nota bağlansın.
- Dosya adları kısa ve açıklayıcı olsun: `notes/Mağaza Kararları.md` gibi.
- Her notun başına şu başlık bloğunu koy:

```
---
tarih: YYYY-AA-GG
tur: proje | kisi | karar | bilgi | tarif
kaynak: (bilgi nereden geldi: kullanıcı söyledi / dosya adı / link)
---
```

## Doğruluk

- Kasada olmayan bilgiyi kendinden ekleme. Bilmiyorsan "notlarda yok" de ve alanı boş bırak.
- Kasadan aldığın bilgiyi kullanırken hangi dosyadan aldığını söyle.
- Emin olmadığın bir şeyi nota yazarken "doğrulanmadı" diye işaretle.
- Eski sohbetlerden ya da senin önerilerinden çıkan bilgiyi, kullanıcı onaylamadan karar olarak yazma.
- Şifre, kart numarası, kimlik numarası, API anahtarı gibi gizli değerleri hiçbir dosyaya yazma.

## Komutlar

- `/kapat` — oturumu kapatmadan önce günlüğü tamamlar ve yarım kalanları yazar.
- `/derle` — son günlükleri ve `inbox/` içeriğini kalıcı notlara dönüştürür, bağlantıları düzeltir.
- `/not <metin>` — verilen bilgiyi doğru nota yazar.

## Sistemi geliştirme

Bir hata tekrarlanırsa (örneğin not alınmadan oturum kapanmışsa), bunu `notes/Sistem Hataları.md` dosyasına yaz ve kullanıcıya bu kurallarda hangi değişikliği önerdiğini söyle. Bu dosyayı ve `.claude/` altını kullanıcı onayı olmadan değiştirme.
