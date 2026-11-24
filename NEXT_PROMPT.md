# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç. İki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 6 · O3f'nin kapanışında yazıldı. Aşama: **Pencere 6 · O3c - değişmemiş v2.2**. Bu oturum `DEV2A`'yı uygular: F10.2-02, F10.2-03, F10.2-04. İlk cihaz penceresidir. Kurulum ve reboot kullanıcıdadır. `O3d` başlamaz. Özettir; nihai kaynak plan §9.6, Ek A.10, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir. ROM derleme bırakıldı (`DEC-28`). Pencere 6 · O3f bitti: `H3`, temizlik betiği ve iki belge. §9.7 durur. Alt plan değişmedi.

1. **Tek aşama:** §1'de `6` `in_progress`, `6 · O3f` `done`, ilk `pending` `6 · O3c`. `6 · O3i` `blocked` durur ve ilk `pending` değildir. `6+` kalan kuyruktur. Bu oturum `O3d`'yi başlatmaz. `O3c` kendi cihaz penceresini açar ve kapatır.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir. Karar 6, beş kural, 41140 kapısı ve cihaz penceresi sırası yeniden açılmaz.
3. **İş:** `DEV2A`. F10.2-02 braket, F10.2-03 yayımlanmış v2.2 kurulumu, F10.2-04 sensör geçişi ve HAL'in kapalı çıkışı. Görev metni alt planın bu üç maddesidir. Host ağacı düzenlenmez. `setmode.sh` bu commit'teki baytlarıyla kalır. `scripts/agc-trap-clean.sh` telefonda koşmaz.
4. **Cihaz:** adb yalnız orkestratördedir: `platform-tools/adb.exe -s dc27e5d0`. `adb devices` yok. Alt ajan adb çalıştırmaz. Kurulum, reboot, deklanşör ve video kullanıcıdadır. Her cihaz komutu ayrı evet ister. Hayır ise commit yok. Kök diyaloğuna host dokunmaz.
5. **Onay:** cihaz adımı sorulur. Yeni plan onayı sorulmaz. Audit, alt plan, `Main-Planing.md`, Index ve ledger yazılmaz.
6. **Beklenmedik durum:** açılış §3'e uymaz; geçit tabandan sapar; zip md5 `REL` ile uyuşmaz; sensör koruması tutmaz; HAL koruması kapalı çıkmaz; `v2.2` sırasında bir geçiş olur; diff bu oturumun snapshot'ı, plan, PROJECT_LOG ve bu dosya dışında bir dosya gösterir; `setmode.sh` ya da `halpatch.sh` bayt değişir. Commit yok. Kullanıcıya sade dilde iki ya da üç seçenek ve önerin. Bilinen Audit farkı (§3) sapma değildir. `ishtar_cam_modes` hâlâ açıksa sapma değildir. 404 ya da yeniden özel olması kaydedilir ve bu pencereyi durdurmaz. Silme yok. Görünürlük değiştirilmez.
7. **Plan dışı düzenleme yok.** `ishtar-cam-modes/` durur. Fayans kaynakları yazılmaz. `sed -i` yoktur. `.agc` içe aktarma yoktur. Tercih dosyası yazılmaz. Kamera hizmeti bu pencerede durmaz ve başlamaz. Eylem düğmesi, WebUI ve `setmode.sh` çağrılmaz. Fayansa basılmaz. Karo uygulamasına kök izni verilmez.
8. **Kapanış,** beklenmedik durum yoksa sorulmadan: §1'de `6 · O3c` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O3d` için. Commit konusu `Window 6 O3c: unchanged v2.2 bracket for Faz10.2`. FF ve push yok. Ledger'a IMPL satırı yazılmaz. `:112` `planned` kalır.

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe. Snapshot ve Ek A İngilizce kalır.

## 1. Döngü

- Bu oturum `O3c` bitince durur. `O3d` başlamaz. Pencere `O3e` kapanana kadar açık kalmaz: `O3c` kendi penceresini kapatır.
- Bağlam omp Ek A.7 ile ölçülür. 300k'dan sonra yeni görev yok. Grok oturumunda bu sayaç yoktur: iş uzarsa aynı kural uygulanır.
- Yazım 200k'yı bitmeden geçerse doğrulanmış snapshot'larla bölünür. Telefon yarısı eklenmez. `O3d` bu parçaya girmez.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Ontology'de 2 NUL vardır; `grep` orada sessiz kalabilir.

1. Plan §0, §1 (`6 · O3c` satırı), §9.6 `DEV2A` sınırı ve `Faz10.2` VAL. Karar 6, beş kural ve 41140 yalnız durduğunu doğrulamak için.
2. PROJECT_LOG §2.6 ve §11'in son girdisi (`2026-11-24: Pencere 6 · O3f`).
3. Alt plan F10.2-02, F10.2-03, F10.2-04. Satır numaralarını ölç. Metni yeniden yazma.
4. `post-fs-data.sh` içindeki sensör ve `DURDU(HAL)` satırlarını yeniden ölç. Plan `:101-107` ve `:127` der.
5. Ledger satırı yazılmaz. `:112` `planned` kalır.

## 3. Mevcut durum

**Beklenen durum (`6 · O3f` kapanışından sonra):**

- **Git:** dal `integrate/impl-96`, ağaç temiz, 110 commit. Uç konusu `Window 6 O3f: host cleanup script for Faz10.3` (`git log -1 --format=%s --grep '^Window 6 O3f:'`). Etiket yok. 360 izlenen dosya.
- **Yayın (a), push edilmedi:** `origin/main` = yerel `main` = `77b5ded`. `origin/main..HEAD` = 16. `git ls-remote origin` üç ref = `77b5ded`.
- **Yayın (b), push edildi:** `main` = `origin/main` = `integrate/impl-96` = `HEAD`. Üç ref = `HEAD`. `origin/main..HEAD` = 0.
- **Yayın (c):** FF oldu, push olmadı. Yerel `main` = `HEAD`, `origin/main` = `77b5ded`.
- Başka yayın beklenmediktir. Hangisi olduğu kaydedilir.
- **GitHub (`6 · O3f`):** dört depo HTTP 200, 2026-11-24T12:36:15Z. `ishtar_cam_modes` açık (`updated_at` 2026-11-24T08:09:56Z). `ishtar` özel. `android_device_xiaomi_ishtar` ve `android_local_manifests` açık. Bu oturum yeniden ölçer. Hâlâ açık olmak sapma değildir. 404 ya da yeniden özel olması kaydedilir, pencereyi durdurmaz. Silme yok. Görünürlük değiştirilmez.
- **`setmode.sh`:** hostta `vendor.camera-provider` ve `vendor.camera-provider-2-7-ext-uvc` başlar. Ext durur, başlamaz. Bu pencerede telefonda o dosya koşmaz. Yayımlanmış v2.2 kurulur. `halpatch.sh` bayt-aynı. Bu oturum ikisine de yazmaz.
- **F10.2-01:** UVC çalışıyor, ext çalışmıyor, iki dosya `vendor_file`, üçü de 2026-11-15 ile aynı. Cümle PROJECT_LOG §11'dedir. Telefon bu üçlü için yeniden ölçülmez.
- **H3:** `scripts/agc-trap-clean.sh` host fixture'ı geçti. Bu oturum betiği telefonda koşmaz.
- **Audit:** kuyruk aracı hâlâ `READY`, baş `Faz10.1`. Bu bayat metindir. Ledger `:111` `verified`. P0 0, P1 0, P2 6, P3 49. Engel değil.
- **Kararlar (yeniden sorulmaz):** dilim `Faz10.2`–`Faz10.4`. Karar 6 bitti: `:165` ve `:192`. Beş kural §9.6'dadır. 41140 kapısında telefon yarısı durur.
- **Taban:** `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`. IMPL96 probe `1ac46226aff016b5bd1b83c6785851fe29dbe01202edd3f40b1a7a3308243d41`. IMPL96 smoke `dbbf5b4fccc5b2682466e53524b5e93854afdabe39c4b5385612a7c40d60d462`.
- **Index:** 443 satır, LF, NUL 0. `:165` ve `:192` bu oturumda yazılmaz. `:165` 703 bayttır. Satır bölünmez.
- **Sıcak noktalar:** Ontology 455 satır, LF, NUL 2. Comprehension 180 satır, LF. Ledger 663 satır, hepsi CRLF. `:111` `verified`. `:112`–`:115` `planned`.

## 4. Bu oturum: `6 · O3c`

**(a) Açılış.** `git status` temiz; `git log --oneline -8`; `git branch -vv`; uç yukarıdaki gibi; `git rev-list --count HEAD` = 110; `git tag` boş; `git ls-files` = 360. Yayın (a), (b) ya da (c) kaydedilir. Dört depo `gh api` ile ölçülür (`gh` yolu §8).

**(b) Taban.** §7. Sapma beklenmedik durumdur. Audit başının `Faz10.1` kalması sapma değildir. `prose_mentions` artabilir.

**(c) Zip kapısı.** `dist/ishtar-cam-modes-v2.2.zip` md5'si Ek A.2 `REL` (`e95789572311cc95266d3ab4045cdcba`) ile aynıdır. Değilse dur. Zip yeniden derlenmez. `docs/release-manifest.md` durur.

**(d) Cihaz, sorulunca.** Sıra sabittir. Önce `pre-v22`. Modül yoksa `module.version` ve `mode.file` boştur; boş sensör ve HAL özeti yokluktur, koruma kırığı değildir. Sonra kullanıcı yayımlanmış v2.2'yi kurar ve reboot eder. Sonra günlük: sensör bağlar, `DURDU(HAL)` `post-fs-data.sh` içinde, HAL bağ yok. `post-v22` içinde `mode.file` `stock` olur. Geçiş yoktur. Bir geçiş olursa `init.svc.vendor.camera-provider-2-7-ext` yazılır ve kullanıcı reboot eder.

**(e) Kapanış.** Beklenmedik durum yoksa sorulmadan: §1'de `6 · O3c` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O3d` için. `O3d`, düzenli pakettir. Bu oturum onu yazmaz ve koşmaz. FF yok. Push yok.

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
| Değişmemiş v2.2 | Fayans yok, kök izni yok | kural 3 |

## 6. Değişmezler

1. AGC'de 50 MP'yi yeni kanıt olmadan açma (`DEC-14`). Geniş RAW tablosunu daraltma.
2. `pref_camera_picturesize_back_key` doğrudan yazılmaz. `sed -i` yok. `.agc` içe aktarma yok. Tercih değeri yazılmaz; kopya gerekirse `[value withheld]`.
3. Kamera yığını yanlış sırada başlatılmaz. `50mp` ile DCG/LN dışlaması kalkmaz. Bu pencerede geçiş yoktur.
4. Ölçmeden iddia yok. AOSPA kanıtı HyperOS 4'e genellenmez.
5. Depoya `camera.qcom.so`, `*.apk`, `*.zip`, `*.keystore`, `blobs/*.bin` girmez. Yeni snapshot girer. Eski snapshot bayt-aynı kalır.
6. Sır, kimlik değeri ve başka cihazın serisi yazılmaz. Allowlist yalnız sayım (0).
7. Geçmiş yeniden yazılmaz. Push yalnız `git push origin main integrate/impl-96`, ayrı onayla. Bu oturum push etmez.
8. Komutlar `py -3` ile. `python` ve `python3` yok. Smoke Git Bash'tedir.
9. Ledger, `Main-Planing.md` ve `Autopsy.md` CRLF. Diğerleri LF. Satır sonu dönüştürülmez. `core.autocrlf` açıktır. `setmode.sh` LF kalır. Ledger'ı `git -c core.autocrlf=false add` ile ekle. Bu oturum ledger yazmaz.
10. `Kullanim.txt`, `CHANGELOG.md` ve `docs/release-manifest.md` sürüm prosedürü dışında değişmez.

## 7. Doğrulama ve taban

Doğrulayıcı: `C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/scripts/validate_planner_docs.py`

| Kontrol | Taban (`6 · O3f` açılışı, 2026-11-24T12:36Z) |
|---|---|
| `step1`, `step2`, `step3-preflight` `--strict` | Çıkış 0 |
| `--mode all` | Çıkış 0; yalnız `P2:6,P3:49`; `PASS_WITH_WARNINGS`; P0 0, P1 0; 47/47/10 |
| `step3` | Çıkış 0. `--strict` çıkış 1, yalnız `strict_warning` |
| `step4 --strict` | Çıkış 1; `READY`; baş `Faz10.1` (bayat metin, §3) |
| `build-release.py --self-test` | `SELF-TEST: PASS`. sha256 `05e2f57024a11faad28d4d818e507ae5cdbdbb553c8eae721bfbb682c5d55524` |
| Kimlik taraması | `6 · O3f` kapanışı §11'dedir. Kapanış sayısı bu oturumun §11'ine yazılır |
| IMPL96 iki snapshot | Yukarıdaki sha256'lar |
| Ledger | 663 satır, hepsi CRLF |
| Index | 443 satır, LF. Bu oturum Index yazmaz |

Bayraksız `build-release.py` çalıştırılmaz. Smoke: `ANDROID_SERIAL=dc27e5d0 MSYS_NO_PATHCONV=1 scripts/smoke.sh -o AD`. Betik `.txt` ekler. `AD` `snapshots/` ve `.txt` taşımaz. Karşılaştırma yalnız `BEGIN COMPARABLE` ile `END COMPARABLE` arasındadır. Yeni snapshot commit'ten önce `py -3 scripts/hyperos4-probe.py --scan-file` o dosyada. İsabet commit'i durdurur. Yerinde maske yok. Kimlik taraması Ek A.5 betiğidir; değer basmaz.

## 8. Tuzaklar

- `gh` PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- Ledger satırı CRLF korunur. Ontology'de 2 NUL vardır. `grep` sessiz kalabilir.
- AGC tercih değeri kopyalanırsa `[value withheld]` yaz. Bu aşama tercih dosyası okumaz.
- `--grep` satır başına bağlanır (`'^Window 6 O3f:'`).
- `:165` ve `:192` bu oturumda yazılmaz. `:165` 703 bayttır; 600 bayt hedefi için bölünmez.
- `6+` satırı ve `6 · O3i` ilk `pending` değildir. İlk `pending` `6 · O3c`'dir.
- Doğrulayıcının kuyruk başı `Faz10.1` diye kalır. Ledger satırı `verified`. İkisini birden doğru sanma.
- `O3c` penceresinde geçiş yoktur. `O3d` beş moddur ve bu oturumda başlamaz.
- Değişmemiş v2.2 kurulu iken fayansa basılmaz ve kök izni verilmez. İlk açılış dört fayans eklerse bu kaydedilir.
- `HAL_STOCK_MD5` bu yüzden değiştirilmez. HAL koruması kapalı çıkmazsa alt plan durur.
- `ishtar_cam_modes` açıktır. Bunu yeniden sorma. Görünürlüğü sen değiştirme.
- Host `setmode.sh` O3b'de yeniden hedeflendi. Telefona giden paket yayımlanmış v2.2'dir. İkisini karıştırma.

## 9. İlk mesajda ne yapmalı

1. §2'yi oku. Açılış, yayın ve dört depoyu ölç.
2. Ağaç ve taban tutuyorsa zip md5'sini ölç. Uyuşursa kullanıcıya kurulumu sade dille sor. Evet demeden adb yok.
3. Hayırsa ya da sapma varsa commit yok.
4. FF yok. Push yok.

---
