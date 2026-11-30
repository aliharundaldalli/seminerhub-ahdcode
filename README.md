# SeminerHub — AhdCode ile Sıfırdan Web Sitesi

"AhdCode ile Sıfırdan Web Sitesi" video serisinde adım adım yazılan **SeminerHub** projesinin kodları.
Her klasör, aynı adlı videonun **sonundaki** proje durumudur. Bir yerde takılırsanız kendi kodunuzu
ilgili klasörle karşılaştırabilirsiniz.

Bütün kod AhdCode **v2.12.0** ile yazıldı ve her klasör `ahdcode check app.ahd` ile hatasız derlenir.

## Videolar

Oynatma listesi: **[SeminerHub — AhdCode ile Sıfırdan Web Sitesi](https://www.youtube.com/playlist?list=PLJMqS_WgFM34)** · tüm AhdCode eğitimleri: [ahdcode.org](https://ahdcode.org/tr/tutorials)

| # | Video | Süre | Kod |
| --- | --- | --- | --- |
| 1 | [Kurulum ve ilk adımlar](https://youtu.be/wp_PCJ5NwdM) | 10:53 | [`part-1/`](part-1) |
| 2 | [Menü, çerçeve, yeni sayfa ve kart](https://youtu.be/_bjHhaCXgPc) | 14:44 | [`part-2/`](part-2) |
| 3 | [Veritabanı, kayıt formu ve parola](https://youtu.be/LPt4XYW8mNw) | 20:36 | [`part-3/`](part-3) |
| 4 | [Güvenlik testleri, giriş ve yaka kartı](https://youtu.be/UhzKLrIF0PI) | 18:54 | [`part-4/`](part-4) |
| 5 | [Organizatör paneli ve karekod doğrulama](https://youtu.be/21EaIyWP42Y) | 18:25 | [`part-5/`](part-5) |
| 6 | [E-posta, raporlar ve yayına alma](https://youtu.be/l9Uy2BZKXew) | 18:32 | [`part-6/`](part-6) |
| 7 | [Tasarım: menü, ana sayfa, kartlar ve yaka kartı](https://youtu.be/p-wdM_iNCno) | 9:34 | [`part-7/`](part-7) |

## Klasörler

| Klasör | Video | Bu videoda eklenenler |
| --- | --- | --- |
| `part-1/` | Part 1 | Kurulum (`ahdcode init web` → Basic), ilk değişiklik |
| `part-2/` | Part 2 | Menü, ortak çerçeve ve alt bilgi, Seminerler sayfası, seminer kartı, stil |
| `part-3/` | Part 3 | SQLite veritabanı ve migration'lar, kayıt formu, doğrulama, parola özeti (Argon2id) |
| `part-4/` | Part 4 | Güvenlik testleri, giriş/çıkış ve oturum, hesap sayfası, seminer seçimi, PDF yaka kartı, yetki (403) |
| `part-5/` | Part 5 | Roller ve organizatör paneli, seminer ekleme, kayıt silme, karekod doğrulama sayfası |
| `part-6/` | Part 6 | Hoş geldin e-postası, anket, grafik, Excel raporu, kalıcı oturumlar, yayına hazırlık |
| `part-7/` | Part 7 | Tasarım: koyu menü (giriş durumuna göre değişen), başlık alanı, seminer kartları, alt bilgi; çerçeveli yaka kartı (LaTeX) |
| `cozumler/` | — | Videolardaki **alıştırmaların çözümleri** (aşağıda) |

## Çalıştırma

```bash
cd part-6                        # ya da istediğiniz klasör
cp .env.example .env             # ayarlar (gerçek .env depoya konmaz)
```

`part-3` ve sonrası veritabanı kullanır. Veritabanı dosyası depoda yoktur; tabloları siz kurarsınız:

```bash
mkdir storage
ahdcode migrate up --db storage/seminerhub.db
```

`.env` dosyasına `DB_PATH=storage/seminerhub.db` satırını ekleyin, sonra:

```bash
ahdcode dev app.ahd
```

**İlk organizatör** (`part-5` ve sonrası): siteye kayıt olun, sonra kendinizi elle organizatör yapın:

```bash
sqlite3 storage/seminerhub.db "UPDATE katilimcilar SET rol = 'organizator' WHERE eposta = 'sizin@adresiniz';"
```

**E-posta** (`part-6`): `.env`'deki `MAIL_*` ayarları boşsa site e-posta göndermeden çalışır.
Gerçek gönderim için Gmail uygulama şifresi kullanın; asıl Gmail parolanızı asla yazmayın.

## Alıştırmalar ve çözümleri (`cozumler/`)

Videolarda "yolu gösterdik, yazmayı size bırakıyoruz" dediğimiz alıştırmalar. Önce kendiniz deneyin,
sonra karşılaştırın. Çözümlü satırlar kodda `// Çözüm (alıştırma)` yorumuyla işaretli.

| Alıştırma | Çözüm |
| --- | --- |
| Giriş yapmışken menüde hâlâ "Kayıt ol" görünüyor; organizatöre "Panel" bağlantısı yok | `Layouts/Main.ahd` artık isteğe bağlı `context` alır ve `Components/Navbar.ahd`'ye giriş durumunu ve rolü iletir. Sayfalar `mainLayout(…, 200, context)` ile çağırır. |
| Kapıda "geldi" diye işaretlemek | `migrations/0008_add_giris_to_katilimcilar`, `Pages/Verify.ahd` (düğmeyi yalnızca organizatör görür, `POST /dogrula/isaretle`), panelde "Giriş" sütunu |
| HTML e-posta | `Services/WelcomeMail.ahd`: `withHtml`; metin `Web.UI` ile kurulduğu için ad kaçışlanır |
| Yaka kartını e-postaya eklemek | `Services/BadgeMail.ahd` (`withAttachment`), seminer seçilince `Pages/Account.ahd` gönderir |
| Seminer formunda hata olunca yazılanlar kaybolmasın | `Pages/Admin.ahd`: `adminView(context, old, errors, status)`; hata olunca 422 ile yeniden çizilir |

`cozumler/` için ayrıca bir migration daha uygulanır (`ahdcode migrate up` hepsini sırayla uygular).
