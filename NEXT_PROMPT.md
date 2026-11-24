# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç. İki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 6 · O3c'nin kapanışında yazıldı. Aşama: **Pencere 6 · O3d - düzenli paket ve beş mod**. Bu oturum `DEV2B`'yi uygular: zip kapısı, `pre-edit`, kurulum, `stock` `ln2` `ln4` `ln2s` `ln4s`. Pencere `O3e` kapanana kadar cihaz işi açık kalır. Bu oturum `O3e`'yi başlatmaz. Özettir; nihai kaynak plan §9.6, Ek A.10, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir. ROM derleme bırakıldı (`DEC-28`). Pencere 6 · O3c bitti: değişmemiş v2.2 kayıtlı. §9.7 durur. Alt plan değişmedi.

1. **Tek aşama:** §1'de `6` `in_progress`, `6 · O3c` `done`, ilk `pending` `6 · O3d`. `6 · O3i` `blocked` durur ve ilk `pending` değildir. `6+` kalan kuyruktur. Bu oturum `O3e`'yi başlatmaz. `O3d` kapanınca cihaz penceresi `O3e` için açık kalır. Sohbet `O3d` bitince durur.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir. Karar 6, beş kural, 41140 kapısı ve cihaz penceresi sırası yeniden açılmaz.
3. **İş:** `DEV2B`. Zip kapısı, `pre-edit`, kullanıcının kurulumu ve reboot'u, sonra beş mod: `stock`, `ln2`, `ln4`, `ln2s`, `ln4s`. `ln2f`, `ln4f`, `dcgA`, `dcgB`, `50mp`, ikinci reboot ve `post-reboot` bu oturumda yoktur. Host `setmode.sh` bu commit'teki baytlarıyla kalır. `halpatch.sh` bayt-aynı kalır. `scripts/agc-trap-clean.sh` telefonda koşmaz.
4. **Cihaz:** adb yalnız orkestratördedir: `platform-tools/adb.exe -s dc27e5d0`. `adb devices` yok. Alt ajan adb çalıştırmaz. Kurulum, deklanşör ve video kullanıcıdadır. Reboot kullanıcıdadır. Kullanıcı bu oturumda adb ile reboot isterse o komut ayrıca yazılır. Her cihaz komutu ayrı evet ister. Hayır ise commit yok. Kök diyaloğuna host dokunmaz.
5. **Onay:** cihaz adımı sorulur. Yeni plan onayı sorulmaz. Audit, alt plan, `Main-Planing.md`, Index ve ledger yazılmaz.
6. **Beklenmedik durum:** açılış §3'e uymaz; geçit tabandan sapar; modül ağacının yayımlanmış v2.2'ye farkı `setmode.sh` dışında bir dosya gösterir; `tile-app.apk` md5'si v2.2 kopyasından sapar; derleme depo içine yazar; `git status` derlemeden sonra yeni dosya gösterir; canlı `setmode.sh` md5'si host dosyasıyla uyuşmaz; test paketi reboot'undan önce geçiş olur; diff bu oturumun snapshot'ı, plan, PROJECT_LOG ve bu dosya dışında bir dosya gösterir; `setmode.sh` ya da `halpatch.sh` bayt değişir. Commit yok. Kullanıcıya sade dilde iki ya da üç seçenek ve önerin. Bilinen Audit farkı (§3) sapma değildir. `ishtar_cam_modes` hâlâ açıksa sapma değildir. Erken `post-fs-data` satırının logcat'te olmaması bu pencerede yeni bir duruş değildir (§3). 404 ya da yeniden özel olması kaydedilir ve bu pencereyi durdurmaz. Silme yok. Görünürlük değiştirilmez.
7. **Plan dışı düzenleme yok.** `ishtar-cam-modes/` durur. Fayans kaynakları yazılmaz. `sed -i` yoktur. `.agc` içe aktarma yoktur. Tercih dosyası yazılmaz. Eylem düğmesi ve WebUI çağrılmaz. Fayansa basılmaz. Karo uygulamasına kök izni verilmez. `50mp` gönderilmez.
8. **Kapanış,** beklenmedik durum yoksa sorulmadan: §1'de `6 · O3d` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O3e` için. Commit konusu `Window 6 O3d: edited package and first modes for Faz10.2`. FF ve push yok. Ledger'a IMPL satırı yazılmaz. `:112` `planned` kalır. Cihaz penceresi kapanmaz.

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe. Snapshot ve Ek A İngilizce kalır.

## 1. Döngü

- Bu oturum `O3d` bitince durur. `O3e` başlamaz. Cihaz penceresi `O3e` kapanana kadar açık kalır: test paketi ve mod döngüsü `O3e`'ye devredilir.
- Bağlam omp Ek A.7 ile ölçülür. 300k'dan sonra yeni görev yok. Grok oturumunda bu sayaç yoktur: iş uzarsa aynı kural uygulanır.
- Yazım 200k'yı bitmeden geçerse doğrulanmış snapshot'larla bölünür. `O3e` bu parçaya girmez.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Ontology'de 2 NUL vardır; `grep` orada sessiz kalabilir.

1. Plan §0, §1 (`6 · O3d` satırı), §9.6 `DEV2B` sınırı, zip paragrafı ve beş mod. Karar 6, beş kural ve 41140 yalnız durduğunu doğrulamak için.
2. PROJECT_LOG §2.6 ve §11'in son girdisi (`2026-11-24: Pencere 6 · O3c`).
3. Alt plan F10.2-07'nin bu oturuma düşen parçası. Satır numarasını ölç. Metni yeniden yazma. Dokuz modun kalan dördü ve `50mp` `O3e`'dedir.
4. Ledger satırı yazılmaz. `:112` `planned` kalır.

## 3. Mevcut durum

**Beklenen durum (`6 · O3c` kapanışından sonra):**

- **Git:** dal `integrate/impl-96`, ağaç temiz, 111 commit. Uç konusu `Window 6 O3c: unchanged v2.2 bracket for Faz10.2` (`git log -1 --format=%s --grep '^Window 6 O3c:'`). Etiket yok. 362 izlenen dosya.
- **Yayın (a), push edilmedi:** `origin/main` = yerel `main` = `77b5ded`. `origin/main..HEAD` = 17. `git ls-remote origin` üç ref = `77b5ded`.
- **Yayın (b), push edildi:** `main` = `origin/main` = `integrate/impl-96` = `HEAD`. Üç ref = `HEAD`. `origin/main..HEAD` = 0.
- **Yayın (c):** FF oldu, push olmadı. Yerel `main` = `HEAD`, `origin/main` = `77b5ded`.
- Başka yayın beklenmediktir. Hangisi olduğu kaydedilir.
- **GitHub (`6 · O3c`):** dört depo HTTP 200, 2026-11-24T15:30:56Z–15:31:02Z. `ishtar_cam_modes` açık (`updated_at` 2026-11-24T08:09:56Z). `ishtar` özel. `android_device_xiaomi_ishtar` ve `android_local_manifests` açık. Bu oturum yeniden ölçer. Hâlâ açık olmak sapma değildir. 404 ya da yeniden özel olması kaydedilir, pencereyi durdurmaz. Silme yok. Görünürlük değiştirilmez.
- **Telefon:** yayımlanmış v2.2 kurulu. `module.version` `v2.2`, `versionCode` 13. `mode.file` boştu. Boş dosyada açılış stock yoluna girer. Sensör bağlı: md5 `EXPECT_MD5`, boyut 1062250, çeşit `stock`, bağ sayısı 1. HAL bağlı değil: md5 iki sabitten biri değil, boyut 27305440, durum `unrecognized`, bağ sayısı 0. `HAL_STOCK_MD5` değişmedi.
- **Günlük:** `post-fs-data.sh` satırları logcat'e düşmedi. İkinci açılışta duran satır `kutucuk uygulamasi: guncel, baslatici=enable`. Bu açılış fayans eklemedi. Dört fayans sayısı ölçülmedi. Erken satırın yokluğu bu pencerede duruş değildir.
- **Host `setmode.sh`:** `vendor.camera-provider` ve `vendor.camera-provider-2-7-ext-uvc` başlar. Ext durur, başlamaz. Telefonda hâlâ yayımlanmış v2.2 vardır. İkisini karıştırma. Test paketi reboot'undan ve md5 tutmasından önce `setmode.sh` çağrılmaz.
- **H3:** `scripts/agc-trap-clean.sh` host fixture'ı geçti. Bu oturum betiği telefonda koşmaz.
- **Audit:** kuyruk aracı hâlâ `READY`, baş `Faz10.1`. Bu bayat metindir. Ledger `:111` `verified`. P0 0, P1 0, P2 6, P3 49. Engel değil.
- **Kararlar (yeniden sorulmaz):** dilim `Faz10.2`–`Faz10.4`. Karar 6 bitti: `:165` ve `:192`. Beş kural §9.6'dadır. 41140 kapısında telefon yarısı durur.
- **Taban:** `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`. IMPL96 probe `1ac46226aff016b5bd1b83c6785851fe29dbe01202edd3f40b1a7a3308243d41`. IMPL96 smoke `dbbf5b4fccc5b2682466e53524b5e93854afdabe39c4b5385612a7c40d60d462`.
- **Index:** 443 satır, LF, NUL 0. `:165` ve `:192` bu oturumda yazılmaz. `:165` 703 bayttır. Satır bölünmez.
- **Sıcak noktalar:** Ontology 455 satır, LF, NUL 2. Comprehension 180 satır, LF. Ledger 663 satır, hepsi CRLF. `:111` `verified`. `:112`–`:115` `planned`.

## 4. Bu oturum: `6 · O3d`

**(a) Açılış.** `git status` temiz; `git log --oneline -8`; `git branch -vv`; uç yukarıdaki gibi; `git rev-list --count HEAD` = 111; `git tag` boş; `git ls-files` = 362. Yayın (a), (b) ya da (c) kaydedilir. Dört depo `gh api` ile ölçülür (`gh` yolu §8).

**(b) Taban.** §7. Sapma beklenmedik durumdur. Audit başının `Faz10.1` kalması sapma değildir. `prose_mentions` artabilir.

**(c) Zip kapısı.** Modül ağacı yayımlanmış v2.2'ye göre yalnız `setmode.sh` ile farklıdır. `tile-app.apk` md5'si v2.2 kopyasıyla aynıdır. Değilse dur. Git Bash'te, depo kökünden: `py -3 scripts/build-release.py --out "$TEMP/ishtar-cam-modes-v2.2-faz102.zip" --manifest "$TEMP/ishtar-cam-modes-v2.2-faz102.md"`. İki yol da depo dışındadır. Bayraksız koşu yoktur. `dist/ishtar-cam-modes-v2.2.zip` ve `docs/release-manifest.md` durur. `git status` yeni dosya göstermez. md5 PROJECT_LOG §11'e kapanışta yazılır. `Faz10.4` düzenlemesi bu ağaçta yoktur.

**(d) Cihaz, sorulunca.** Sıra sabittir. Önce `pre-edit`. Sonra kullanıcı temp paketi kurar ve reboot eder. Sonra canlı `setmode.sh` md5'si host dosyasıyla aynıdır. Değilse dur. Sonra beş mod, her biri ayrı evet: `stock`, `ln2`, `ln4`, `ln2s`, `ln4s`. Komut: `platform-tools/adb.exe -s dc27e5d0 shell su -c 'sh /data/adb/modules/ishtar_cam_modes/setmode.sh <mode>'`. Her geçişte kullanıcı kamerayı açar ve 1080p60 ile 4K60 kaydeder. Kayıt modu adıyla yazılır. Düşen kayıt kural 1'dir, duruş değildir. `post-reboot` bu oturumda alınmaz.

**(e) Kapanış.** Beklenmedik durum yoksa sorulmadan: §1'de `6 · O3d` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O3e` için. `O3e` dört mod, bir `50mp`, reboot ve diff'tir. Bu oturum onu yazmaz ve koşmaz. FF yok. Push yok. Cihaz penceresi açık kalır.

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
| Değişmemiş v2.2 | Kayıtlı. Sensör bağlı, HAL bağlı değil | `6 · O3c` |
| Erken günlük | logcat'e düşmedi. Smoke kaydı yeter | kullanıcı, 2026-11-24 |
| Boş mod dosyası | Stock yolu. Dosyada `stock` kelimesi yok | kullanıcı, 2026-11-24 |

## 6. Değişmezler

1. AGC'de 50 MP'yi yeni kanıt olmadan açma (`DEC-14`). Geniş RAW tablosunu daraltma.
2. `pref_camera_picturesize_back_key` doğrudan yazılmaz. `sed -i` yok. `.agc` içe aktarma yok. Tercih değeri yazılmaz; kopya gerekirse `[value withheld]`.
3. Kamera yığını yanlış sırada başlatılmaz. `50mp` ile DCG/LN dışlaması kalkmaz. Bu pencerede `50mp` gönderilmez.
4. Ölçmeden iddia yok. AOSPA kanıtı HyperOS 4'e genellenmez.
5. Depoya `camera.qcom.so`, `*.apk`, `*.zip`, `*.keystore`, `blobs/*.bin` girmez. Yeni snapshot girer. Eski snapshot bayt-aynı kalır. Temp paket depoya kopyalanmaz.
6. Sır, kimlik değeri ve başka cihazın serisi yazılmaz. Allowlist yalnız sayım (0).
7. Geçmiş yeniden yazılmaz. Push yalnız `git push origin main integrate/impl-96`, ayrı onayla. Bu oturum push etmez.
8. Komutlar `py -3` ile. `python` ve `python3` yok. Smoke ve zip Git Bash'tedir.
9. Ledger, `Main-Planing.md` ve `Autopsy.md` CRLF. Diğerleri LF. Satır sonu dönüştürülmez. `core.autocrlf` açıktır. `setmode.sh` LF kalır. Ledger'ı `git -c core.autocrlf=false add` ile ekle. Bu oturum ledger yazmaz.
10. `Kullanim.txt`, `CHANGELOG.md` ve `docs/release-manifest.md` sürüm prosedürü dışında değişmez.

## 7. Doğrulama ve taban

Doğrulayıcı: `C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/scripts/validate_planner_docs.py`

| Kontrol | Taban (`6 · O3c` açılışı, 2026-11-24T15:31Z) |
|---|---|
| `step1`, `step2`, `step3-preflight` `--strict` | Çıkış 0 |
| `--mode all` | Çıkış 0; yalnız `P2:6,P3:49`; `PASS_WITH_WARNINGS`; P0 0, P1 0; 47/47/10 |
| `step3` | Çıkış 0. `--strict` çıkış 1, yalnız `strict_warning` |
| `step4 --strict` | Çıkış 1; `READY`; baş `Faz10.1` (bayat metin, §3) |
| `build-release.py --self-test` | `SELF-TEST: PASS`. sha256 `05e2f57024a11faad28d4d818e507ae5cdbdbb553c8eae721bfbb682c5d55524` |
| Kimlik taraması | `6 · O3c` kapanışı §11'dedir. Kapanış sayısı bu oturumun §11'ine yazılır |
| IMPL96 iki snapshot | Yukarıdaki sha256'lar |
| Ledger | 663 satır, hepsi CRLF |
| Index | 443 satır, LF. Bu oturum Index yazmaz |

Bayraksız `build-release.py` çalıştırılmaz. `O3d` derlemesi yalnız §4(c) komutudur. Smoke: `ANDROID_SERIAL=dc27e5d0 MSYS_NO_PATHCONV=1 scripts/smoke.sh -o AD`. Betik `.txt` ekler. `AD` `snapshots/` ve `.txt` taşımaz. Karşılaştırma yalnız `BEGIN COMPARABLE` ile `END COMPARABLE` arasındadır. Yeni snapshot commit'ten önce `py -3 scripts/hyperos4-probe.py --scan-file` o dosyada. İsabet commit'i durdurur. Yerinde maske yok. Kimlik taraması Ek A.5 betiğidir; değer basmaz.

## 8. Tuzaklar

- `gh` PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- Ledger satırı CRLF korunur. Ontology'de 2 NUL vardır. `grep` sessiz kalabilir.
- AGC tercih değeri kopyalanırsa `[value withheld]` yaz. Bu aşama tercih dosyası okumaz.
- `--grep` satır başına bağlanır (`'^Window 6 O3c:'`).
- `:165` ve `:192` bu oturumda yazılmaz. `:165` 703 bayttır; 600 bayt hedefi için bölünmez.
- `6+` satırı ve `6 · O3i` ilk `pending` değildir. İlk `pending` `6 · O3d`'dir.
- Doğrulayıcının kuyruk başı `Faz10.1` diye kalır. Ledger satırı `verified`. İkisini birden doğru sanma.
- `O3d` beş moddur. `O3e` bu oturumda başlamaz. `50mp` gönderilmez.
- Yayımlanmış v2.2 hâlâ telefondadır. Host `setmode.sh` ondan farklıdır. Reboot'tan önce geçiş eski betiği çalıştırır.
- Fayansa basılmaz. Karo uygulamasına kök izni verilmez. Başlatıcı `enable` ölçüldü. Dört fayans sayısı ölçülmedi.
- `HAL_STOCK_MD5` değiştirilmez. Erken logcat boşluğu F10.2-04'ü yeniden açmaz.
- `ishtar_cam_modes` açıktır. Bunu yeniden sorma. Görünürlüğü sen değiştirme.
- Temp zip ve manifest depo dışındadır. `dist/` ve `docs/release-manifest.md` durur.

## 9. İlk mesajda ne yapmalı

1. §2'yi oku. Açılış, yayın ve dört depoyu ölç.
2. Ağaç ve taban tutuyorsa zip kapısını ölç. Tutarsa temp paketi derle. Sonra `pre-edit` için kullanıcıya sade dille sor. Evet demeden adb yok.
3. Hayırsa ya da sapma varsa commit yok.
4. FF yok. Push yok.

---
