# İkinci Beyin — Claude Code için kalıcı hafıza

Claude, ChatGPT, Gemini; hepsi her yeni sohbette seni sıfırdan tanır. Bu depo, Claude Code'a **kendi bilgisayarında, düz Markdown dosyalarında duran** bir hafıza verir.

Claude her oturumun başında kim olduğunu ve dün nerede kaldığınızı okur. Çalışırken kararları, tercihlerini ve öğrendiklerini kendisi not eder. Notlar senin: açıp okuyabilir, düzeltebilir, silebilir, istediğin zaman başka bir yapay zekâya verebilirsin.

> Bu bir "yapay zekâ seni öğreniyor" sistemi değildir. Claude'a her sabah okuyacağı bir defter bırakırsın; o defteri her gün biraz daha o yazar.

## Nasıl çalışır

```
ikinci-beyin/
├── CLAUDE.md          # Kurallar: Claude bu klasörü nasıl kullanacak
├── AGENTS.md          # Aynı kurallar, Codex için
├── Core.md            # Sen kimsin, nasıl çalışmayı seversin (kısa)
├── daylog/            # Her gün için bir günlük: yapılanlar, kararlar, yarım kalanlar
├── notes/             # Projeler, kişiler, kararlar (konu başına bir dosya)
├── knowledge/         # Kalıcı bilgi ve "bu iş nasıl yapılır" tarifleri
├── inbox/             # Ham malzeme at, /derle ile nota dönüşsün
└── .claude/
    ├── settings.json  # Hook'ların tanımı
    ├── hooks/
    │   ├── oturum-baslat.sh   # Açılışta Core.md + son iki günlüğü Claude'a verir
    │   └── gunluk-kontrol.sh  # Bugünün günlüğü yoksa Claude'a hatırlatır
    └── commands/
        ├── kapat.md   # /kapat — günlüğü tamamla
        ├── derle.md   # /derle — günlük ve inbox'u kalıcı notlara çevir
        └── not.md     # /not <bilgi> — doğru nota yaz
```

Üç parça birlikte çalışır:

1. **Kurallar (`CLAUDE.md`)** — Claude Code bu dosyayı her oturumda okur. Ne zaman not alacağını, nereye yazacağını, neyi yazmayacağını anlatır.
2. **Açılış hook'u** — Her oturum başladığında `Core.md` ve son iki günlük otomatik olarak bağlama eklenir. Sen bir şey yazmadan Claude dün nerede kaldığınızı bilir.
3. **Günlük hatırlatıcısı** — Kural dosyası bir emir değil, bir bağlamdır; Claude bazen günlüğe yazmayı unutur. Bu hook, bugünün günlüğü yoksa Claude cevabını bitirdiğinde onu bir kez durdurup yazmasını ister. Hook'u Claude değil, Claude Code çalıştırır; unutmaz.

## Kurulum

Gerekenler: [Claude Code](https://code.claude.com/docs) ve `bash` (macOS/Linux'ta hazır; Windows'ta [Git for Windows](https://git-scm.com/download/win) ile gelir).

```bash
git clone https://github.com/thenonesai/ikinci-beyin.git
cd ikinci-beyin
claude
```

İlk oturumda Claude `Core.md` dosyasının boş olduğunu görür ve sana en fazla üç kısa soru sorar: adın ve ne iş yaptığın, bu beyni ne için kullanacağın, ajanın adı ve üslubu. Gerisi zamanla birikir.

İstersen klasörü [Obsidian](https://obsidian.md) ile de aç: notlar arasındaki `[[bağlantılar]]` grafik olarak görünür.

## Günlük kullanım

- Normal çalış. Claude kalıcı değeri olan şeyleri kendisi not eder.
- Onu düzelttiğinde ("her adımda bana sorma") bunu kural olarak `Core.md` dosyasına yazar.
- Oturumu kapatmadan önce `/kapat` yaz: günlük tamamlanır, yarım kalanlar yazılır.
- Haftada bir `/derle` yaz: günlükler ve `inbox/` kalıcı notlara dönüşür.
- Bir şeyi hemen kaydetmek için: `/not Ayşe'nin doğum günü 3 Mart`.

## Bilmen gerekenler

- **Uyması garanti değil.** `CLAUDE.md` bir bağlamdır; Claude çoğu zaman uyar ama yüzde yüz değil. Kesin olması gereken şeyler için hook kullan.
- **Notlar büyüyünce.** Claude her şeyi her seferinde okuyamaz. `Core.md` dosyasını kısa tut, ayrıntıyı alt notlara bırak; Claude gerektiğinde o notu açar.
- **Uzun günlük.** Claude Code çok uzun hook çıktısını bağlama almaz. Bu yüzden açılış hook'u uzun bir günlüğün yalnızca son bölümünü verir (en yeni işler ve "Yarım kalanlar"); öncesi gerekirse Claude dosyayı açar. Sınırlar `oturum-baslat.sh` dosyasının başında.
- **Gizlilik.** Dosyalar bilgisayarında durur, ama Claude bir notu okuduğunda içeriği modele gönderilir. Şifre, kart numarası, kimlik numarası, API anahtarı yazma; kurallar Claude'a da bunu yasaklar.
- **Yanlış not.** Claude bazen yanlış bir şey not edebilir. Notlar düz yazı; açıp düzelt. Tekrar eden hataları `notes/Sistem Hataları.md` dosyasına yazdır ve kuralları ona göre değiştir.
- **Başkasının kasası.** Hook'lar bilgisayarında komut çalıştırır. Başkasından aldığın bir kasayı açmadan önce `.claude/` klasörüne bak.
- **`.gitignore`** varsayılan olarak günlükleri ve inbox'u Git'e eklemez; kişisel kasanı yanlışlıkla yayımlamayasın diye.

## Codex ile kullanmak

Codex `AGENTS.md` dosyasını okur. Codex'te açılış hook'u olmadığı için `AGENTS.md`, oturum başında `Core.md` ve son iki günlüğü okumasını söyler.

## Esinlenilenler

- Niklas Luhmann'ın Zettelkasten'i: birbirine bağlı notlar.
- Tiago Forte, *Building a Second Brain*: aklında tutmak zorunda olmadığın şeyi dışarıda, düzenli tut.
- Andrej Karpathy'nin "LLM Wiki" fikri: notları yapay zekâ yazar, sen kontrol edersin.

## Lisans

MIT. Dilediğin gibi kullan, değiştir, paylaş.

---

**English:** A tiny, file-based "second brain" for Claude Code. Plain Markdown notes, a `CLAUDE.md` rulebook, a SessionStart hook that loads your profile and the last two daily logs, and a Stop hook that reminds Claude to write today's log. Clone, `cd`, run `claude`. MIT licensed.
