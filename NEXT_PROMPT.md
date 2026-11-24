# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç. İki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 6 · O3a'nın kapanışında yazıldı. Aşama: **Pencere 6 · O3b - Faz10.2 host**. Bu oturum `H2`'yi uygular: yalnız `ishtar-cam-modes/setmode.sh`, F10.2-05 ve F10.2-06. F10.2-01 için PROJECT_LOG §11'e bir cümle yazar ve telefonu ölçmez. `O3f` başlamaz. Özettir; nihai kaynak plan §9.6, Ek A.10, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir. ROM derleme bırakıldı (`DEC-28`). Pencere 6 · O3a bitti: Index `:165` ve `:192`. §9.6 durur. Alt plan değişmedi.

1. **Tek aşama:** §1'de `6` `in_progress`, `6 · O3a` `done`, ilk `pending` `6 · O3b`. `6 · O3i` `blocked` durur ve ilk `pending` değildir. `6+` kalan kuyruktur. Bu oturum `O3f`'yi başlatmaz. Koşu sırası bozulmaz: `O3f`, harfi geç olsa da `O3c`'den öncedir ve bu oturumdan sonradır.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir. Karar 6 bu oturumda yeniden açılmaz. Beş kural, 41140 kapısı ve cihaz penceresi sırası yeniden açılmaz.
3. **İş:** `H2`. Yalnız `ishtar-cam-modes/setmode.sh`. Görev metni Ek A.10'dur: yazara A.10.1 ve A.10.2, incelemeye A.10.1 ve A.10.3 aynen verilir. Orkestratör `setmode.sh` yazmaz. Satır numaraları `6 · O1` ağacındandır (`3b0f39a`); yazar yazmadan önce yeniden ölçer. F10.2-01 bu oturumda bir cümledir: UVC çalışıyor, ext çalışmıyor, iki dosya `vendor_file`, üçü de 2026-11-15 ile aynı. Cümle PROJECT_LOG §11'e yazılır. Telefon yeniden ölçülmez. `Faz10.1` kaydı bu üçlüden ayrılırsa oturum durur.
4. **Cihaz:** adb yok. `adb devices` yok. Ortamda `ANDROID_SERIAL` aranmaz. Kurulum, yeniden başlatma, mod geçişi ve AGC yazımı yok.
5. **Onay kapısı yok:** `H2` kontratın uygulanmasıdır. Yeni plan onayı sorulmaz. Audit, alt plan, `Main-Planing.md`, Index ve ledger yazılmaz.
6. **Beklenmedik durum:** açılış §3'e uymaz; geçit tabandan sapar; P0 ya da P1 kapanışta açıktır; diff `setmode.sh` ve kapanış üçlüsü dışında bir dosya gösterir; `halpatch.sh` bayt değişir. Commit yok. Kullanıcıya sade dilde iki ya da üç seçenek ve önerin. Bilinen Audit farkı (§3) sapma değildir. `ishtar_cam_modes` hâlâ açıksa sapma değildir. 404 ya da yeniden özel olması kaydedilir ve bu host işini durdurmaz. Silme yok. Görünürlük değiştirilmez.
7. **Plan dışı düzenleme yok.** Temizlik betiği, fayans kaynakları, snapshot ve Index yazılmaz. Beş kural alt plana işlenmez. `halpatch.sh` ve iki HAL md5 sabiti durur. Yeni md5 yazılmaz. `vendor.camera-provider-2-7-ext` başlatılmaz. `50mp` ret kolu mod dosyasından (`setmode.sh:204`) ve `lock_acquire`'dan önce çıkar. Mod adları, blob haritası, DCG/LN dışlaması ve video yankı satırları durur.
8. **Kapanış,** beklenmedik durum yoksa sorulmadan: §1'de `6 · O3b` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O3f` için. Commit konusu `Window 6 O3b: setmode retarget for Faz10.2`. FF ve push yok. Ledger'a IMPL satırı yazılmaz. `:112` `planned` kalır.

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe. `setmode.sh` ve Ek A İngilizce kalır.

## 1. Döngü

- Bu oturum `O3b` bitince durur. `O3f` başlamaz.
- Bağlam omp Ek A.7 ile ölçülür. 300k'dan sonra yeni görev yok. Grok oturumunda bu sayaç yoktur: iş uzarsa aynı kural uygulanır.
- Yazım 200k'yı bitmeden geçerse §0 adım 7 ile bölünür. Bölünen parça `O3b` olarak `in_progress` kalır. Doğrulanmış bir `setmode.sh` farkı commit edilir. Telefon yarısı eklenmez.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Ontology'de 2 NUL vardır; `grep` orada sessiz kalabilir.

1. Plan §0, §1 (`6 · O3b` satırı), §9.6 `H2` sınırı, F10.2-01, duruşlar ve ortak kurallar. Karar 6 ve 41140 yalnız durduğunu doğrulamak için.
2. PROJECT_LOG §2.6 ve §11'in son girdisi (`2026-11-24: Pencere 6 · O3a`).
3. Ek A.10. Görev metni buradan aynen alınır, yeniden yazılmaz.
4. `setmode.sh` içinde `restart_camera`, `wait_svc`, `50mp` kolu ve `mode` yazımı. Satır numaralarını yazardan önce yeniden ölç.
5. Ledger satırı yazılmaz. `:112` `planned` kalır.

## 3. Mevcut durum

**Beklenen durum (`6 · O3a` kapanışından sonra):**

- **Git:** dal `integrate/impl-96`, ağaç temiz, 108 commit. Uç konusu `Window 6 O3a: Index order for the device window` (`git log -1 --format=%s --grep '^Window 6 O3a:'`). Etiket yok. 359 izlenen dosya.
- **Yayın (a), push edilmedi:** `origin/main` = yerel `main` = `77b5ded`. `origin/main..HEAD` = 14. `git ls-remote origin` üç ref = `77b5ded`. `6 · O3a` açılışta 13 ölçtü. Bu commit on dördüncüyü ekler.
- **Yayın (b), push edildi:** `main` = `origin/main` = `integrate/impl-96` = `HEAD`. Üç ref = `HEAD`. `origin/main..HEAD` = 0.
- **Yayın (c):** FF oldu, push olmadı. Yerel `main` = `HEAD`, `origin/main` = `77b5ded`.
- Başka yayın beklenmediktir. Hangisi olduğu kaydedilir.
- **GitHub (`6 · O3a`):** dört depo HTTP 200, 2026-11-24T08:36:10Z–08:36:13Z. `ishtar_cam_modes` açık. `6 · O2b` onu 08:08:53Z özel ölçmüştü. `updated_at` 2026-11-24T08:09:56Z. Kullanıcı aynı gün açık kalmasına karar verdi. `DEC-27` metni değişmedi. `ishtar` özel. `android_device_xiaomi_ishtar` ve `android_local_manifests` açık. Bu oturum yeniden ölçer. Hâlâ açık olmak sapma değildir. 404 ya da yeniden özel olması kaydedilir, host işini durdurmaz. Silme yok. Görünürlük değiştirilmez.
- **Audit:** kuyruk aracı hâlâ `READY`, baş `Faz10.1`. Bu bayat metindir. Ledger `:111` `verified`. P0 0, P1 0, P2 6, P3 49. Engel değil.
- **Kararlar (yeniden sorulmaz):** dilim `Faz10.2`–`Faz10.4`. Karar 6 bitti: `:165` ve `:192`. Beş kural §9.6'dadır. 41140 kapısında telefon yarısı durur.
- **Taban:** `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`. IMPL96 probe `1ac46226aff016b5bd1b83c6785851fe29dbe01202edd3f40b1a7a3308243d41`. IMPL96 smoke `dbbf5b4fccc5b2682466e53524b5e93854afdabe39c4b5385612a7c40d60d462`.
- **Index:** 443 satır, LF, NUL 0. `:165` "in any order" durur ve aynı cümlede iki koşul vardır. `:192` "side by side" taşımaz; aynı iki koşul vardır. `:287` değişmedi. `:165` 703 bayttır. Satır bölünmez.
- **Sıcak noktalar:** Ontology 455 satır, LF, NUL 2. Comprehension 180 satır, LF. Ledger 663 satır, hepsi CRLF. `:111` `verified`. `:112`–`:115` `planned`.

## 4. Bu oturum: `6 · O3b`

**(a) Açılış.** `git status` temiz; `git log --oneline -8`; `git branch -vv`; uç yukarıdaki gibi; `git rev-list --count HEAD` = 108; `git tag` boş; `git ls-files` = 359. Yayın (a), (b) ya da (c) kaydedilir. Dört depo `gh api` ile ölçülür (`gh` yolu §8).

**(b) Taban.** §7. Sapma beklenmedik durumdur. Audit başının `Faz10.1` kalması sapma değildir. `prose_mentions` artabilir.

**(c) `H2`.** Yazara A.10.1 ve A.10.2, incelemeye A.10.1 ve A.10.3. Orkestratör farkı okur. Açık P0 ya da P1, `setmode.sh` içinde giderilir. Giderilemezse commit yok. `git diff` kod tarafında yalnız `setmode.sh` gösterir. `halpatch.sh` bayt-aynı kalır. F10.2-01 cümlesi PROJECT_LOG §11'e yazılır. Telefon yok.

**(d) Kapanış.** Beklenmedik durum yoksa sorulmadan: §1'de `6 · O3b` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O3f` için. `O3f`, `H3` ve Ek A.11'dir. Bu oturum onu yazmaz ve koşmaz. FF yok. Push yok.

## 5. Kullanıcı kararları

| Karar | Durum | Kayıt |
|---|---|---|
| K7 HyperOS 4 | Modülü uyarla; Faz 7 ve 8 emekli | `DEC-32` |
| K9 50MP HAL | Hayır, şimdilik | `DEC-33` |
| Pencere 6 · O1 | `Faz10.2`–`10.4`, on üç aşama | plan §9.5 |
| Karar 6 | Bitti. `:165` ve `:192` | `IDX6` |
| Karar 7 | Beş kural §9.6'da. Alt plan durur | `CT6a` |
| 41140 kapısı | Telefon yarısı durur. Kod uydurulmaz | `6 · O3i` `blocked` |
| `-66` | İkinci `DEC-33` yazılmaz | karar 5 |
| `ishtar_cam_modes` | Açık kaldı. `DEC-27` metni durur | kullanıcı, 2026-11-24 |
| FF ve push | Bu oturumda yok | yayın (a) |

## 6. Değişmezler

1. AGC'de 50 MP'yi yeni kanıt olmadan açma (`DEC-14`). Geniş RAW tablosunu daraltma.
2. `pref_camera_picturesize_back_key` doğrudan yazılmaz. `sed -i` yok. `.agc` içe aktarma yok. Tercih değeri yazılmaz; kopya gerekirse `[value withheld]`.
3. Kamera yığını yanlış sırada başlatılmaz. `50mp` ile DCG/LN dışlaması kalkmaz. Bu aşama servis başlatmaz.
4. Ölçmeden iddia yok. AOSPA kanıtı HyperOS 4'e genellenmez.
5. Depoya `camera.qcom.so`, `*.apk`, `*.zip`, `*.keystore`, `blobs/*.bin` girmez.
6. Sır, kimlik değeri ve başka cihazın serisi yazılmaz. Allowlist yalnız sayım (0).
7. Geçmiş yeniden yazılmaz. Push yalnız `git push origin main integrate/impl-96`, ayrı onayla. Bu oturum push etmez.
8. Komutlar `py -3` ile. `python` ve `python3` yok.
9. Ledger, `Main-Planing.md` ve `Autopsy.md` CRLF. Diğerleri LF. Satır sonu dönüştürülmez. `core.autocrlf` açıktır. `setmode.sh` LF kalır. Ledger'ı `git -c core.autocrlf=false add` ile ekle. Bu oturum ledger yazmaz.
10. `Kullanim.txt`, `CHANGELOG.md` ve `docs/release-manifest.md` sürüm prosedürü dışında değişmez.

## 7. Doğrulama ve taban

Doğrulayıcı: `C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/scripts/validate_planner_docs.py`

| Kontrol | Taban (`6 · O3a` açılışı, 2026-11-24T08:36Z) |
|---|---|
| `step1`, `step2`, `step3-preflight` `--strict` | Çıkış 0 |
| `--mode all` | Çıkış 0; yalnız `P2:6,P3:49`; `PASS_WITH_WARNINGS`; P0 0, P1 0; 47/47/10 |
| `step3` | Çıkış 0. `--strict` çıkış 1, yalnız `strict_warning` |
| `step4 --strict` | Çıkış 1; `READY`; baş `Faz10.1` (bayat metin, §3) |
| `build-release.py --self-test` | `SELF-TEST: PASS`; sha256 `407fb9be180d96ff0fc6d409d27ad35d4b3de10e0ea3dea8e53a1daee33cb2e0` |
| Kimlik taraması | Açılışta `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=32`. Kapanış sayısı §11'de. |
| IMPL96 iki snapshot | Yukarıdaki sha256'lar |
| Ledger | 663 satır, hepsi CRLF |
| Index | 443 satır, LF. Bu oturum Index yazmaz |

Bayraksız `build-release.py` çalıştırılmaz. Kimlik taraması Ek A.5 betiğidir; değer basmaz. Kapanışta `git diff --stat` yalnız `setmode.sh`, plan, PROJECT_LOG ve bu dosyadır. `halpatch.sh` diff'i boştur.

## 8. Tuzaklar

- `gh` PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- Ledger satırı CRLF korunur. Ontology'de 2 NUL vardır. `grep` sessiz kalabilir.
- AGC tercih değeri kopyalanırsa `[value withheld]` yaz. Bu aşama tercih dosyası okumaz.
- `--grep` satır başına bağlanır (`'^Window 6 O3a:'`).
- `:165` ve `:192` bu oturumda yazılmaz. `:165` 703 bayttır; 600 bayt hedefi için bölünmez.
- `6+` satırı ve `6 · O3i` ilk `pending` değildir. İlk `pending` `6 · O3b`'dir.
- Doğrulayıcının kuyruk başı `Faz10.1` diye kalır. Ledger satırı `verified`. İkisini birden doğru sanma.
- `O3f`, harfi geç olsa da `O3c`'den önce koşar. Bu oturum `O3f`'yi başlatmaz.
- `H4`, `O3d` zip md5'sini yazmadan başlamaz. Bu oturum zip derlemez.
- `wait_svc` boş özellikte `stopped` için başarı döndürebilir (`setmode.sh:110-124`). Durmuş bekleme kanıt değildir.
- Ext adı durdurulabilir, başlatılmaz. Başlayan sağlayıcılar `vendor.camera-provider` ve `vendor.camera-provider-2-7-ext-uvc` olur.
- `ishtar_cam_modes` açıktır. Bunu yeniden sorma. Görünürlüğü sen değiştirme.

## 9. İlk mesajda ne yapmalı

1. §2'yi oku. Açılış, yayın ve dört depoyu ölç.
2. Ağaç ve taban tutuyorsa `H2`'yi A.10 ile yazdır, incelet, F10.2-01 cümlesini işle ve kapan. Adb yok. Yeni onay yok.
3. Sapma varsa commit yok.
4. FF yok. Push yok.

---
