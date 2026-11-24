# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç. İki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 6 · O3e'nin kapanışında yazıldı. Aşama: **Pencere 6 · O3g - AGC üçlüsü**. Bu oturum `DEV3`'ü uygular: F10.3-01, onaylı yazım ya da geri yükleme, relaunch ve üç smoke. `Faz10.2` cihaz penceresi kapandı. Bu oturum `O3h`'yi başlatmaz. Özettir; nihai kaynak plan §9.7, Ek A.11, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir. ROM derleme bırakıldı (`DEC-28`). Pencere 6 · O3e bitti: dört mod geçti, `50mp` reddedildi, reboot sonrası `dcgB` durdu. §9.6 durur. Alt plan değişmedi.

1. **Tek aşama:** §1'de `6` `in_progress`, `6 · O3e` `done`, ilk `pending` `6 · O3g`. `6 · O3i` `blocked` durur ve ilk `pending` değildir. `6+` kalan kuyruktur. Bu oturum `O3h`'yi başlatmaz. Sohbet `O3g` bitince durur.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir. Karar 6, beş kural, 41140 kapısı ve cihaz penceresi sırası yeniden açılmaz.
3. **İş:** `DEV3`. F10.3-01 üçlüsü, sonra onaylı temizlik yazımı ya da doğrulanmış geri yükleme, sonra relaunch ve üç smoke: `pre-clean`, `post-clean`, `post-relaunch`. `setmode.sh` çağrılmaz. Kamera yığını durmaz ve başlamaz. Host `setmode.sh` ve `halpatch.sh` bayt-aynı kalır. Zip yeniden derlenmez. Paket yeniden kurulmaz.
4. **Cihaz:** adb yalnız orkestratördedir: `platform-tools/adb.exe -s dc27e5d0`. `adb devices` yok. Alt ajan adb çalıştırmaz. Yazım, diyalog ve AGC'yi başlatıcıdan açmak kullanıcıdadır. `O3e`'deki boşta telefon izni bu oturuma taşınmaz. Her cihaz komutu ayrı evet ister. Hayır ise commit yok. Kök diyaloğuna host dokunmaz.
5. **Onay:** cihaz adımı sorulur. Yeni plan onayı sorulmaz. Audit, alt plan, `Main-Planing.md`, Index ve ledger yazılmaz.
6. **Beklenmedik durum:** açılış §3'e uymaz; geçit tabandan sapar; seri `dc27e5d0` basmaz; sahip ya da etiket W3P04'ten sapar; yedek canlı dosyayla uyuşmaz; ikinci durdurmadan sonra dosya kayarsa yazım ve geri yükleme yoktur; geri yükleme doğrulanamaz. Diff bu oturumun snapshot'ları, plan, PROJECT_LOG ve bu dosya dışında bir dosya gösterirse, ya da `setmode.sh` veya `halpatch.sh` bayt değişirse, commit yok.
   Kullanıcıya sade dilde iki ya da üç seçenek ve önerin. Bilinen Audit farkı (§3) sapma değildir. `ishtar_cam_modes` hâlâ açıksa sapma değildir. `O3e` kayıtlarının alınmamış olması ve akış satırındaki `37` → `38` yeni bir duruş değildir. HAL uyarısı yeni bir duruş değildir. 404 ya da yeniden özel olması kaydedilir ve bu pencereyi durdurmaz. Silme yok. Görünürlük değiştirilmez.
7. **Plan dışı düzenleme yok.** `ishtar-cam-modes/` durur. Fayans kaynakları yazılmaz. `sed -i` yoktur. `.agc` içe aktarma yoktur. Tercih dosyasına resim boyutu ve pin yazılmaz. Eylem düğmesi ve WebUI çağrılmaz. Fayansa basılmaz. Karo uygulamasına kök izni verilmez. `chown` ve `chcon` yoktur. `monkey` yoktur.
8. **Kapanış,** beklenmedik durum yoksa sorulmadan: §1'de `6 · O3g` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O3h` için. Commit konusu `Window 6 O3g: AGC cleanup bracket for Faz10.3`. FF ve push yok. Ledger'a IMPL satırı yazılmaz. `:113` `planned` kalır.

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe. Snapshot ve Ek A İngilizce kalır.

## 1. Döngü

- Bu oturum `O3g` bitince durur. `O3h` başlamaz. `Faz10.2` cihaz penceresi kapalıdır. `O3g` `Faz10.3` cihaz penceresini açar ve kapatır.
- Bağlam omp Ek A.7 ile ölçülür. 300k'dan sonra yeni görev yok. Grok oturumunda bu sayaç yoktur: iş uzarsa aynı kural uygulanır.
- Yazım 200k'yı bitmeden geçerse doğrulanmış snapshot'larla bölünür. `O3h` bu parçaya girmez.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Ontology'de 2 NUL vardır; `grep` orada sessiz kalabilir.

1. Plan §0, §1 (`6 · O3g` satırı), §9.7 `DEV3` sınırı, F10.3-01, yazım sırası, üç smoke. Karar 6, beş kural ve 41140 yalnız durduğunu doğrulamak için.
2. PROJECT_LOG §2.6 ve §11'in son girdisi (`2026-11-24: Pencere 6 · O3e`).
3. Alt plan F10.3-01, F10.3-07 ve F10.3-08. Satır numaralarını ölç. Metni yeniden yazma. F10.3-02..06 `O3f`'de bitti.
4. Ledger satırı yazılmaz. `:113` `planned` kalır.

## 3. Mevcut durum

**Beklenen durum (`6 · O3e` kapanışından sonra):**

- **Git:** dal `integrate/impl-96`, ağaç temiz, 113 commit. Uç konusu `Window 6 O3e: remaining modes for Faz10.2` (`git log -1 --format=%s --grep '^Window 6 O3e:'`). Etiket yok. 364 izlenen dosya.
- **Yayın (a), push edilmedi:** `origin/main` = yerel `main` = `77b5ded`. `origin/main..HEAD` = 19. `git ls-remote origin` üç ref = `77b5ded`.
- **Yayın (b), push edildi:** `main` = `origin/main` = `integrate/impl-96` = `HEAD`. Üç ref = `HEAD`. `origin/main..HEAD` = 0.
- **Yayın (c):** FF oldu, push olmadı. Yerel `main` = `HEAD`, `origin/main` = `77b5ded`.
- Başka yayın beklenmediktir. Hangisi olduğu kaydedilir.
- **GitHub (`6 · O3e`):** dört depo HTTP 200, 2026-11-24T17:25:02Z–17:25:05Z. `ishtar_cam_modes` açık (`updated_at` 2026-11-24T08:09:56Z). `ishtar` özel. `android_device_xiaomi_ishtar` ve `android_local_manifests` açık. Bu oturum yeniden ölçer. Hâlâ açık olmak sapma değildir. 404 ya da yeniden özel olması kaydedilir, pencereyi durdurmaz. Silme yok. Görünürlük değiştirilmez.
- **Telefon:** düzenli temp paket kurulu. Canlı `setmode.sh` host ile aynı, md5 `ffcd267ee87227e560cc35245671547b`, 10679 bayt. Mod dosyası `dcgB`. Sensör çeşidi `dcgB`, md5 `ee73da4e…`, boyut 1062250, bağ 1. Dört mod geçti: `ln2f`, `ln4f`, `dcgA`, `dcgB`. `50mp` çıkış 1, mod dosyası `dcgB` kaldı, yığın yeniden başlamadı. Reboot sonrası aynı mod durdu.
- **Kayıt:** `O3d` ve `O3e` modlarında 1080p60 ve 4K60 alınmadı. Telefon boştaydı. Kural 1. Bu pencere o kayıtları yeniden istemez.
- **Akış satırı:** `pre-edit` ile `post-reboot` arasında `camera.hal0` satırı `37 4096 3072 OUTPUT` iken `38 4096 3072 OUTPUT` oldu. Başka akış satırı ayrılmadı. Bu kayıtlı fark yeni bir duruş değildir.
- **H3:** `scripts/agc-trap-clean.sh` host fixture'ı `O3f`'de geçti. Bu oturum fixture'ı yeniden koşmaz. Canlı yazım §9.7 sırasıdır ve ayrı evet ister.
- **Audit:** kuyruk aracı hâlâ `READY`, baş `Faz10.1`. Bu bayat metindir. Ledger `:111` `verified`. P0 0, P1 0, P2 6, P3 49. Engel değil.
- **Kararlar (yeniden sorulmaz):** dilim `Faz10.2`–`Faz10.4`. Karar 6 bitti: `:165` ve `:192`. Beş kural §9.6'dadır. 41140 kapısında telefon yarısı durur.
- **Taban:** `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`. IMPL96 probe `1ac46226aff016b5bd1b83c6785851fe29dbe01202edd3f40b1a7a3308243d41`. IMPL96 smoke `dbbf5b4fccc5b2682466e53524b5e93854afdabe39c4b5385612a7c40d60d462`.
- **Index:** 443 satır, LF, NUL 0. `:165` ve `:192` bu oturumda yazılmaz. `:165` 703 bayttır. Satır bölünmez.
- **Sıcak noktalar:** Ontology 455 satır, LF, NUL 2. Comprehension 180 satır, LF. Ledger 663 satır, hepsi CRLF. `:111` `verified`. `:112`–`:115` `planned`.

## 4. Bu oturum: `6 · O3g`

**(a) Açılış.** `git status` temiz; `git log --oneline -8`; `git branch -vv`; uç yukarıdaki gibi; `git rev-list --count HEAD` = 113; `git tag` boş; `git ls-files` = 364. Yayın (a), (b) ya da (c) kaydedilir. Dört depo `gh api` ile ölçülür (`gh` yolu §8).

**(b) Taban.** §7. Sapma beklenmedik durumdur. Audit başının `Faz10.1` kalması sapma değildir. `prose_mentions` artabilir.

**(c) Seri, sorulunca.** `platform-tools/adb.exe -s dc27e5d0 get-serialno` yalnız `dc27e5d0` basar. Başka bir seri basarsa dur. Evet demeden adb yok. `ANDROID_SERIAL` doluysa ve `dc27e5d0` değilse adb yok.

**(d) F10.3-01, ayrı evet.** `platform-tools/adb.exe -s dc27e5d0 shell su -c 'ls -ldZ /data/data/org.codeaurora.snapcam/shared_prefs; ls -lZ /data/data/org.codeaurora.snapcam/shared_prefs/org.codeaurora.snapcam_preferences.xml'`. Sahip `u0_a478` ve etiket kategorileri `c222,c257,c512,c768` değilse dur. Kip bu okumayla kaydedilir. `0660` dayatılmaz. Değer belgelere kopyalanacaksa yalnız sahip, etiket ve kip. Tercih değeri `[value withheld]`.

**(e) Yazım, ayrı evet.** Sıra §9.7'dedir. `pre-clean` smoke, yedek, hostta süzme, ikinci durdurma. Kayma varsa yazım yok ve geri yükleme yok. Kayma yoksa aynı inode'a yazım. Uyuşmazlıkta yedek aynı inode'a döner ve doğrulanır. Sonra `post-clean`. `pidof org.codeaurora.snapcam` yedekte, yazımda ve doğrulamada boştur. Kamera hizmeti durmaz. `setmode.sh` çağrılmaz.

**(f) Relaunch, kullanıcıda.** Kullanıcı AGC'yi başlatıcıdan açar. Ayarlar ekranı açılmaz. `monkey` yoktur. Sonra `post-relaunch`. Başarılı yazımda `prefs.trap.armed` 0 olur. Türetilmiş arka resim boyutu değişmez. İki pin girişi değişmez. Ret ya da geri yüklemede canlı dosya yedekle aynı kalır ve ikinci bir yazım yoktur.

**(g) Diff.** Yalnız `BEGIN COMPARABLE` ile `END COMPARABLE` arası. Eski snapshot'lar yeniden yazılmaz. Ayrılan her satır yazılır. Tercih değeri kopyalanacaksa `[value withheld]`.

**(h) Kapanış.** Beklenmedik durum yoksa sorulmadan: §1'de `6 · O3g` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O3h` için. `O3h` kağıt işidir. Bu oturum onu yazmaz ve koşmaz. FF yok. Push yok.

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
| Dokuz mod | Beşi `O3d`, dördü `O3e`. Dosya `dcgB` | `6 · O3e` |
| `50mp` | Çıkış 1. Dosya `dcgB`. Yığın durdu | `6 · O3e` |
| O3d ve O3e kayıtları | Alınmadı. Kural 1. Bu pencere yeniden istemez | kullanıcı, 2026-11-24 |
| Boşta telefon izni | Yalnız `O3e` sohbeti. Bu oturuma taşınmaz | kullanıcı, 2026-11-24 |
| HAL uyarısı | Stok HAL md5 uymadı. Betik sürdü | `6 · O3d`, `6 · O3e` |
| Akış satırı | `37` iken `38`. Tek satır. Duruş değil | `6 · O3e` |
| Boş mod dosyası | `O3c` kaydı durur. Stock yolu | kullanıcı, 2026-11-24 |

## 6. Değişmezler

1. AGC'de 50 MP'yi yeni kanıt olmadan açma (`DEC-14`). Geniş RAW tablosunu daraltma.
2. `pref_camera_picturesize_back_key` doğrudan yazılmaz. `sed -i` yok. `.agc` içe aktarma yok. Tercih değeri yazılmaz; kopya gerekirse `[value withheld]`.
3. Kamera yığını yanlış sırada başlatılmaz. `50mp` ile DCG/LN dışlaması kalkmaz. `setmode.sh` bu oturumda çağrılmaz.
4. Ölçmeden iddia yok. AOSPA kanıtı HyperOS 4'e genellenmez.
5. Depoya `camera.qcom.so`, `*.apk`, `*.zip`, `*.keystore`, `blobs/*.bin` girmez. Yeni snapshot girer. Eski snapshot bayt-aynı kalır. Temp paket ve AGC yedeği depoya kopyalanmaz.
6. Sır, kimlik değeri ve başka cihazın serisi yazılmaz. Allowlist yalnız sayım (0).
7. Geçmiş yeniden yazılmaz. Push yalnız `git push origin main integrate/impl-96`, ayrı onayla. Bu oturum push etmez.
8. Komutlar `py -3` ile. `python` ve `python3` yok. Smoke Git Bash'tedir.
9. Ledger, `Main-Planing.md` ve `Autopsy.md` CRLF. Diğerleri LF. Satır sonu dönüştürülmez. `core.autocrlf` açıktır. `setmode.sh` LF kalır. Ledger'ı `git -c core.autocrlf=false add` ile ekle. Bu oturum ledger yazmaz.
10. `Kullanim.txt`, `CHANGELOG.md` ve `docs/release-manifest.md` sürüm prosedürü dışında değişmez.

## 7. Doğrulama ve taban

Doğrulayıcı: `C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/scripts/validate_planner_docs.py`

| Kontrol | Taban (`6 · O3e` açılışı, 2026-11-24T17:25Z) |
|---|---|
| `step1`, `step2`, `step3-preflight` `--strict` | Çıkış 0 |
| `--mode all` | Çıkış 0; yalnız `P2:6,P3:49`; `PASS_WITH_WARNINGS`; P0 0, P1 0; 47/47/10 |
| `step3` | Çıkış 0. `--strict` çıkış 1, yalnız `strict_warning` |
| `step4 --strict` | Çıkış 1; `READY`; baş `Faz10.1` (bayat metin, §3) |
| `build-release.py --self-test` | `SELF-TEST: PASS`. sha256 `05e2f57024a11faad28d4d818e507ae5cdbdbb553c8eae721bfbb682c5d55524` |
| Kimlik taraması | `6 · O3e` kapanışı §11'dedir. Kapanış sayısı bu oturumun §11'ine yazılır |
| IMPL96 iki snapshot | Yukarıdaki sha256'lar |
| Ledger | 663 satır, hepsi CRLF |
| Index | 443 satır, LF. Bu oturum Index yazmaz |

Bayraksız `build-release.py` çalıştırılmaz. Bu oturum paket derlemez. Smoke: `ANDROID_SERIAL=dc27e5d0 MSYS_NO_PATHCONV=1 scripts/smoke.sh -o AD`. Betik `.txt` ekler. `AD` `snapshots/` ve `.txt` taşımaz. Ad `YYYYMMDD-HHMM__Faz10.3__pre-clean`, `post-clean` ve `post-relaunch` biçimindedir. Karşılaştırma yalnız `BEGIN COMPARABLE` ile `END COMPARABLE` arasındadır. Yeni snapshot commit'ten önce `py -3 scripts/hyperos4-probe.py --scan-file` o dosyada. İsabet commit'i durdurur. Yerinde maske yok. Kimlik taraması Ek A.5 betiğidir; değer basmaz.

## 8. Tuzaklar

- `gh` PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- Ledger satırı CRLF korunur. Ontology'de 2 NUL vardır. `grep` sessiz kalabilir.
- AGC tercih değeri kopyalanırsa `[value withheld]` yaz. Tercih dosyası bu oturumda elle yazılmaz. Yazım yalnız süzülmüş betikledir.
- `--grep` satır başına bağlanır (`'^Window 6 O3e:'`).
- `:165` ve `:192` bu oturumda yazılmaz. `:165` 703 bayttır; 600 bayt hedefi için bölünmez.
- `6+` satırı ve `6 · O3i` ilk `pending` değildir. İlk `pending` `6 · O3g`'dir.
- Doğrulayıcının kuyruk başı `Faz10.1` diye kalır. Ledger satırı `verified`. İkisini birden doğru sanma.
- `O3g` AGC üçlüsüdür. `O3h` bu oturumda başlamaz. `setmode.sh` çağrılmaz.
- Telefon düzenli pakettedir, `dcgB` üzerindedir. Yayımlanmış v2.2 geri kurulmaz. Dört mod yeniden gönderilmez.
- Sahip ya da etiket W3P04'ten saparsa dur. `chown` ve `chcon` ile uydurma.
- Fayansa basılmaz. Karo uygulamasına kök izni verilmez. Eylem düğmesi ve WebUI yok.
- `HAL_STOCK_MD5` değiştirilmez. HAL uyarısı F10.2-04'ü yeniden açmaz.
- `ishtar_cam_modes` açıktır. Bunu yeniden sorma. Görünürlüğü sen değiştirme.
- `O3d` ve `O3e` kayıtları alınmadı. Bu pencere onları telafi etmez.
- Eski snapshot bayt-aynı kalır. `post-reboot` yeniden yazılmaz.
- Ayarlar ekranı relaunch değildir. `monkey` yoktur.

## 9. İlk mesajda ne yapmalı

1. §2'yi oku. Açılış, yayın ve dört depoyu ölç.
2. Ağaç ve taban tutuyorsa seri okuması için kullanıcıya sade dille sor. Evet demeden adb yok.
3. Hayırsa ya da sapma varsa commit yok.
4. FF yok. Push yok.

---
