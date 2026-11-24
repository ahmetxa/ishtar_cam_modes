# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç. İki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 6 · O3d'nin kapanışında yazıldı. Aşama: **Pencere 6 · O3e - kalan modlar**. Bu oturum `DEV2C`'yi uygular: dört mod, bir `50mp`, kullanıcının reboot'u, `post-reboot` ve diff. Bu kapanış `Faz10.2` cihaz penceresini kapatır. Bu oturum `O3g`'yi başlatmaz. Özettir; nihai kaynak plan §9.6, Ek A.10, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir. ROM derleme bırakıldı (`DEC-28`). Pencere 6 · O3d bitti: düzenli paket kuruldu, beş mod geçti. §9.7 durur. Alt plan değişmedi.

1. **Tek aşama:** §1'de `6` `in_progress`, `6 · O3d` `done`, ilk `pending` `6 · O3e`. `6 · O3i` `blocked` durur ve ilk `pending` değildir. `6+` kalan kuyruktur. Bu oturum `O3g`'yi başlatmaz. `O3e` kapanınca cihaz penceresi kapanır. Sohbet `O3e` bitince durur.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir. Karar 6, beş kural, 41140 kapısı ve cihaz penceresi sırası yeniden açılmaz.
3. **İş:** `DEV2C`. Dört mod: `ln2f`, `ln4f`, `dcgA`, `dcgB`. Sonra bir `50mp`. Sonra kullanıcının reboot'u, `post-reboot` ve karşılaştırılan bölümün farkı. Zip yeniden derlenmez. Paket yeniden kurulmaz. `stock`, `ln2`, `ln4`, `ln2s`, `ln4s` yeniden gönderilmez. Host `setmode.sh` bu commit'teki baytlarıyla kalır. `halpatch.sh` bayt-aynı kalır. `scripts/agc-trap-clean.sh` telefonda koşmaz.
4. **Cihaz:** adb yalnız orkestratördedir: `platform-tools/adb.exe -s dc27e5d0`. `adb devices` yok. Alt ajan adb çalıştırmaz. Deklanşör ve video kullanıcıdadır. Reboot kullanıcıdadır. Kullanıcı bu oturumda adb ile reboot isterse o komut ayrıca yazılır. Her cihaz komutu ayrı evet ister. `O3d`'deki boşta telefon izni bu oturuma taşınmaz. Hayır ise commit yok. Kök diyaloğuna host dokunmaz.
5. **Onay:** cihaz adımı sorulur. Yeni plan onayı sorulmaz. Audit, alt plan, `Main-Planing.md`, Index ve ledger yazılmaz.
6. **Beklenmedik durum:** açılış §3'e uymaz; geçit tabandan sapar; canlı `setmode.sh` md5'si host dosyasıyla uyuşmaz; `50mp` çıkış 0 döner; `50mp` mod dosyasını veya yığını değiştirir; reboot'tan sonra önceki mod durmuyordur. Diff bu oturumun snapshot'ı, plan, PROJECT_LOG ve bu dosya dışında bir dosya gösterirse, ya da `setmode.sh` veya `halpatch.sh` bayt değişirse, commit yok.
   Kullanıcıya sade dilde iki ya da üç seçenek ve önerin. Bilinen Audit farkı (§3) sapma değildir. `ishtar_cam_modes` hâlâ açıksa sapma değildir. `O3d` kayıtlarının alınmamış olması yeni bir duruş değildir. HAL uyarısı, stok HAL md5'si uymadığı için, yeni bir duruş değildir. 404 ya da yeniden özel olması kaydedilir ve bu pencereyi durdurmaz. Silme yok. Görünürlük değiştirilmez.
7. **Plan dışı düzenleme yok.** `ishtar-cam-modes/` durur. Fayans kaynakları yazılmaz. `sed -i` yoktur. `.agc` içe aktarma yoktur. Tercih dosyası yazılmaz. Eylem düğmesi ve WebUI çağrılmaz. Fayansa basılmaz. Karo uygulamasına kök izni verilmez. `HAL_STOCK_MD5` değiştirilmez.
8. **Kapanış,** beklenmedik durum yoksa sorulmadan: §1'de `6 · O3e` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O3g` için. Commit konusu `Window 6 O3e: remaining modes for Faz10.2`. FF ve push yok. Ledger'a IMPL satırı yazılmaz. `:112` `planned` kalır. Cihaz penceresi bu kapanışta kapanır.

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe. Snapshot ve Ek A İngilizce kalır.

## 1. Döngü

- Bu oturum `O3e` bitince durur. `O3g` başlamaz. `O3e` kapanınca `Faz10.2` cihaz penceresi kapanır.
- Bağlam omp Ek A.7 ile ölçülür. 300k'dan sonra yeni görev yok. Grok oturumunda bu sayaç yoktur: iş uzarsa aynı kural uygulanır.
- Yazım 200k'yı bitmeden geçerse doğrulanmış snapshot'larla bölünür. `O3g` bu parçaya girmez.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Ontology'de 2 NUL vardır; `grep` orada sessiz kalabilir.

1. Plan §0, §1 (`6 · O3e` satırı), §9.6 `DEV2C` sınırı, dört mod, `50mp`, reboot ve diff. Karar 6, beş kural ve 41140 yalnız durduğunu doğrulamak için.
2. PROJECT_LOG §2.6 ve §11'in son girdisi (`2026-11-24: Pencere 6 · O3d`).
3. Alt plan F10.2-07'nin kalan parçası ve F10.2-08. Satır numaralarını ölç. Metni yeniden yazma. Beş mod `O3d`'de bitti.
4. Ledger satırı yazılmaz. `:112` `planned` kalır.

## 3. Mevcut durum

**Beklenen durum (`6 · O3d` kapanışından sonra):**

- **Git:** dal `integrate/impl-96`, ağaç temiz, 112 commit. Uç konusu `Window 6 O3d: edited package and first modes for Faz10.2` (`git log -1 --format=%s --grep '^Window 6 O3d:'`). Etiket yok. 363 izlenen dosya.
- **Yayın (a), push edilmedi:** `origin/main` = yerel `main` = `77b5ded`. `origin/main..HEAD` = 18. `git ls-remote origin` üç ref = `77b5ded`.
- **Yayın (b), push edildi:** `main` = `origin/main` = `integrate/impl-96` = `HEAD`. Üç ref = `HEAD`. `origin/main..HEAD` = 0.
- **Yayın (c):** FF oldu, push olmadı. Yerel `main` = `HEAD`, `origin/main` = `77b5ded`.
- Başka yayın beklenmediktir. Hangisi olduğu kaydedilir.
- **GitHub (`6 · O3d`):** dört depo HTTP 200, 2026-11-24T16:18:33Z–16:18:36Z. `ishtar_cam_modes` açık (`updated_at` 2026-11-24T08:09:56Z). `ishtar` özel. `android_device_xiaomi_ishtar` ve `android_local_manifests` açık. Bu oturum yeniden ölçer. Hâlâ açık olmak sapma değildir. 404 ya da yeniden özel olması kaydedilir, pencereyi durdurmaz. Silme yok. Görünürlük değiştirilmez.
- **Telefon:** düzenli temp paket kurulu. Canlı `setmode.sh` host ile aynı, md5 `ffcd267ee87227e560cc35245671547b`, 10679 bayt. Mod dosyası `ln4s`. Beş mod geçti: `stock`, `ln2`, `ln4`, `ln2s`, `ln4s`. Her birinde sağlayıcı `running`, UVC `running`, ext `stopped`, `cameraserver` `running`. HAL her geçişte `stock` yapılamadı; betik uyarı verdi ve sürdü. `HAL_STOCK_MD5` değişmedi.
- **Kayıt:** `O3d` beş modunda 1080p60 ve 4K60 alınmadı. Telefon boştaydı. Kural 1. Bu pencere o kayıtları yeniden istemez.
- **Host `setmode.sh`:** `vendor.camera-provider` ve `vendor.camera-provider-2-7-ext-uvc` başlar. Ext durur, başlamaz. İlk `O3e` geçişinden önce canlı md5 bir kez daha okunur. Uyuşmazsa dur. Yeniden derleme yok.
- **H3:** `scripts/agc-trap-clean.sh` host fixture'ı geçti. Bu oturum betiği telefonda koşmaz.
- **Audit:** kuyruk aracı hâlâ `READY`, baş `Faz10.1`. Bu bayat metindir. Ledger `:111` `verified`. P0 0, P1 0, P2 6, P3 49. Engel değil.
- **Kararlar (yeniden sorulmaz):** dilim `Faz10.2`–`Faz10.4`. Karar 6 bitti: `:165` ve `:192`. Beş kural §9.6'dadır. 41140 kapısında telefon yarısı durur.
- **Taban:** `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`. IMPL96 probe `1ac46226aff016b5bd1b83c6785851fe29dbe01202edd3f40b1a7a3308243d41`. IMPL96 smoke `dbbf5b4fccc5b2682466e53524b5e93854afdabe39c4b5385612a7c40d60d462`.
- **Index:** 443 satır, LF, NUL 0. `:165` ve `:192` bu oturumda yazılmaz. `:165` 703 bayttır. Satır bölünmez.
- **Sıcak noktalar:** Ontology 455 satır, LF, NUL 2. Comprehension 180 satır, LF. Ledger 663 satır, hepsi CRLF. `:111` `verified`. `:112`–`:115` `planned`.

## 4. Bu oturum: `6 · O3e`

**(a) Açılış.** `git status` temiz; `git log --oneline -8`; `git branch -vv`; uç yukarıdaki gibi; `git rev-list --count HEAD` = 112; `git tag` boş; `git ls-files` = 363. Yayın (a), (b) ya da (c) kaydedilir. Dört depo `gh api` ile ölçülür (`gh` yolu §8).

**(b) Taban.** §7. Sapma beklenmedik durumdur. Audit başının `Faz10.1` kalması sapma değildir. `prose_mentions` artabilir.

**(c) Canlı betik, sorulunca.** `platform-tools/adb.exe -s dc27e5d0 shell su -c 'md5sum /data/adb/modules/ishtar_cam_modes/setmode.sh'`. Host md5 `ffcd267ee87227e560cc35245671547b` değilse dur. Evet demeden adb yok.

**(d) Dört mod, her biri ayrı evet.** Sıra: `ln2f`, `ln4f`, `dcgA`, `dcgB`. Komut: `platform-tools/adb.exe -s dc27e5d0 shell su -c 'sh /data/adb/modules/ishtar_cam_modes/setmode.sh <mode>'`. Her geçişte kullanıcı kamerayı açar ve 1080p60 ile 4K60 kaydeder. Kayıt modu adıyla yazılır. Düşen kayıt kural 1'dir, duruş değildir. `ln2f`, `ln4f` ve `dcgB` video için stoka dönmeyi söyleyebilir. Bu cümle kaydı kaldırmaz. Mod dosyası her geçişte o adı alır.

**(e) Bir `50mp`, ayrı evet.** Çıkış sıfır değildir. Mod dosyası `dcgB` kalır. Yığın yeniden başlamaz. Çıkış 0, dosya değişimi ya da yeniden başlatma beklenmedik durumdur. `HAL_STOCK_MD5` bu yüzden değiştirilmez.

**(f) Reboot, kullanıcıda.** Ayrı evet. Host reboot etmez. Açılıştan sonra önceki mod durur: dosya `dcgB`, sensör çeşidi `dcgB`. Sonra `ANDROID_SERIAL=dc27e5d0 MSYS_NO_PATHCONV=1 scripts/smoke.sh -o AD`. Betik `.txt` ekler. Ad `YYYYMMDD-HHMM__Faz10.2__post-reboot` biçimindedir. `AD` `snapshots/` ve `.txt` taşımaz.

**(g) Diff.** Yalnız `BEGIN COMPARABLE` ile `END COMPARABLE` arası. Eski snapshot'lar yeniden yazılmaz. Ayrılan her satır yazılır. Tercih değeri kopyalanacaksa `[value withheld]`. Bir sensör geçişinden sonra UVC `running`, ext `running` değil. `wait_svc` duruşu kanıt değildir.

**(h) Kapanış.** Beklenmedik durum yoksa sorulmadan: §1'de `6 · O3e` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O3g` için. `O3g` AGC üçlüsüdür. Bu oturum onu yazmaz ve koşmaz. FF yok. Push yok. Cihaz penceresi kapanır.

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
| Düzenli paket | Kurulu. Canlı betik host ile aynı | `6 · O3d` |
| Beş mod | `stock` `ln2` `ln4` `ln2s` `ln4s`. Dosya `ln4s` | `6 · O3d` |
| O3d kayıtları | Alınmadı. Kural 1. Bu pencere yeniden istemez | kullanıcı, 2026-11-24 |
| Boşta telefon izni | Yalnız `O3d` sohbeti. Bu oturuma taşınmaz | kullanıcı, 2026-11-24 |
| HAL uyarısı | Stok HAL md5 uymadı. Betik sürdü | `6 · O3d` |
| Boş mod dosyası | `O3c` kaydı durur. Stock yolu | kullanıcı, 2026-11-24 |

## 6. Değişmezler

1. AGC'de 50 MP'yi yeni kanıt olmadan açma (`DEC-14`). Geniş RAW tablosunu daraltma.
2. `pref_camera_picturesize_back_key` doğrudan yazılmaz. `sed -i` yok. `.agc` içe aktarma yok. Tercih değeri yazılmaz; kopya gerekirse `[value withheld]`.
3. Kamera yığını yanlış sırada başlatılmaz. `50mp` ile DCG/LN dışlaması kalkmaz. `50mp` bir kez, ret kolundan gönderilir.
4. Ölçmeden iddia yok. AOSPA kanıtı HyperOS 4'e genellenmez.
5. Depoya `camera.qcom.so`, `*.apk`, `*.zip`, `*.keystore`, `blobs/*.bin` girmez. Yeni snapshot girer. Eski snapshot bayt-aynı kalır. Temp paket depoya kopyalanmaz.
6. Sır, kimlik değeri ve başka cihazın serisi yazılmaz. Allowlist yalnız sayım (0).
7. Geçmiş yeniden yazılmaz. Push yalnız `git push origin main integrate/impl-96`, ayrı onayla. Bu oturum push etmez.
8. Komutlar `py -3` ile. `python` ve `python3` yok. Smoke Git Bash'tedir.
9. Ledger, `Main-Planing.md` ve `Autopsy.md` CRLF. Diğerleri LF. Satır sonu dönüştürülmez. `core.autocrlf` açıktır. `setmode.sh` LF kalır. Ledger'ı `git -c core.autocrlf=false add` ile ekle. Bu oturum ledger yazmaz.
10. `Kullanim.txt`, `CHANGELOG.md` ve `docs/release-manifest.md` sürüm prosedürü dışında değişmez.

## 7. Doğrulama ve taban

Doğrulayıcı: `C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/scripts/validate_planner_docs.py`

| Kontrol | Taban (`6 · O3d` açılışı, 2026-11-24T16:18Z) |
|---|---|
| `step1`, `step2`, `step3-preflight` `--strict` | Çıkış 0 |
| `--mode all` | Çıkış 0; yalnız `P2:6,P3:49`; `PASS_WITH_WARNINGS`; P0 0, P1 0; 47/47/10 |
| `step3` | Çıkış 0. `--strict` çıkış 1, yalnız `strict_warning` |
| `step4 --strict` | Çıkış 1; `READY`; baş `Faz10.1` (bayat metin, §3) |
| `build-release.py --self-test` | `SELF-TEST: PASS`. sha256 `05e2f57024a11faad28d4d818e507ae5cdbdbb553c8eae721bfbb682c5d55524` |
| Kimlik taraması | `6 · O3d` kapanışı §11'dedir. Kapanış sayısı bu oturumun §11'ine yazılır |
| IMPL96 iki snapshot | Yukarıdaki sha256'lar |
| Ledger | 663 satır, hepsi CRLF |
| Index | 443 satır, LF. Bu oturum Index yazmaz |

Bayraksız `build-release.py` çalıştırılmaz. Bu oturum paket derlemez. Smoke: `ANDROID_SERIAL=dc27e5d0 MSYS_NO_PATHCONV=1 scripts/smoke.sh -o AD`. Betik `.txt` ekler. `AD` `snapshots/` ve `.txt` taşımaz. Karşılaştırma yalnız `BEGIN COMPARABLE` ile `END COMPARABLE` arasındadır. Yeni snapshot commit'ten önce `py -3 scripts/hyperos4-probe.py --scan-file` o dosyada. İsabet commit'i durdurur. Yerinde maske yok. Kimlik taraması Ek A.5 betiğidir; değer basmaz.

## 8. Tuzaklar

- `gh` PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- Ledger satırı CRLF korunur. Ontology'de 2 NUL vardır. `grep` sessiz kalabilir.
- AGC tercih değeri kopyalanırsa `[value withheld]` yaz. Tercih dosyası yazılmaz.
- `--grep` satır başına bağlanır (`'^Window 6 O3d:'`).
- `:165` ve `:192` bu oturumda yazılmaz. `:165` 703 bayttır; 600 bayt hedefi için bölünmez.
- `6+` satırı ve `6 · O3i` ilk `pending` değildir. İlk `pending` `6 · O3e`'dir.
- Doğrulayıcının kuyruk başı `Faz10.1` diye kalır. Ledger satırı `verified`. İkisini birden doğru sanma.
- `O3e` dört mod, bir `50mp`, reboot ve difftir. `O3g` bu oturumda başlamaz.
- Telefon düzenli pakettedir, `ln4s` üzerindedir. Yayımlanmış v2.2 geri kurulmaz.
- `50mp` ret koludur. Çıkış 0 duruştur. Mod dosyası `dcgB` kalır.
- Fayansa basılmaz. Karo uygulamasına kök izni verilmez. Eylem düğmesi ve WebUI yok.
- `HAL_STOCK_MD5` değiştirilmez. HAL uyarısı F10.2-04'ü yeniden açmaz.
- `ishtar_cam_modes` açıktır. Bunu yeniden sorma. Görünürlüğü sen değiştirme.
- `O3d` kayıtları alınmadı. Bu pencere onları telafi etmez.
- Eski snapshot bayt-aynı kalır. `pre-edit` yeniden yazılmaz.

## 9. İlk mesajda ne yapmalı

1. §2'yi oku. Açılış, yayın ve dört depoyu ölç.
2. Ağaç ve taban tutuyorsa canlı betiğin özeti için kullanıcıya sade dille sor. Evet demeden adb yok.
3. Hayırsa ya da sapma varsa commit yok.
4. FF yok. Push yok.

---
