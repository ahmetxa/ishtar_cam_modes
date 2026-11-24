# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç. İki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 6 · O3b'nin kapanışında yazıldı. Aşama: **Pencere 6 · O3f - Faz10.3 host**. Bu oturum `H3`'ü uygular: `scripts/agc-trap-clean.sh`, `docs/phase3-preconditions.md`, `docs/agc-12mp-configuration.md`. İş F10.3-02..06'dır. Orkestratör `--fixture` koşar. `O3c` başlamaz. Özettir; nihai kaynak plan §9.7, Ek A.11, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir. ROM derleme bırakıldı (`DEC-28`). Pencere 6 · O3b bitti: `setmode.sh` F10.2-05 ve F10.2-06. §9.6 durur. Alt plan değişmedi.

1. **Tek aşama:** §1'de `6` `in_progress`, `6 · O3b` `done`, ilk `pending` `6 · O3f`. `6 · O3i` `blocked` durur ve ilk `pending` değildir. `6+` kalan kuyruktur. Bu oturum `O3c`'yi başlatmaz. Koşu sırası bozulmaz: `O3f`, harfi geç olsa da `O3c`'den öncedir.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir. Karar 6 bu oturumda yeniden açılmaz. Beş kural, 41140 kapısı ve cihaz penceresi sırası yeniden açılmaz.
3. **İş:** `H3`. Yollar yalnız `scripts/agc-trap-clean.sh`, `docs/phase3-preconditions.md` ve `docs/agc-12mp-configuration.md`. Görev metni Ek A.11'dir: yazara A.11.1 ve A.11.2, incelemeye A.11.1 ve A.11.3 aynen verilir. Orkestratör bu üç dosyayı yazmaz. Satır numaraları `6 · O2b` açılış ağacındandır; yazar yazmadan önce yeniden ölçer. `O3a` ve `O3b` bu iki belgeyi değiştirmedi. Sıra: görev yazar, orkestratör `bash scripts/agc-trap-clean.sh --fixture` koşar, reviewer farkı okur. F10.3-01, F10.3-07 ve F10.3-08 bu oturumda yoktur.
4. **Cihaz:** adb yok. `adb devices` yok. Ortamda `ANDROID_SERIAL` aranmaz. Kurulum, yeniden başlatma, mod geçişi ve AGC yazımı yok. `--fixture` adb çağırmaz.
5. **Onay kapısı yok:** `H3` kontratın uygulanmasıdır. Yeni plan onayı sorulmaz. Audit, alt plan, `Main-Planing.md`, Index ve ledger yazılmaz.
6. **Beklenmedik durum:** açılış §3'e uymaz; geçit tabandan sapar; P0 ya da P1 kapanışta açıktır; `--fixture` çıkışı 0 değildir ve üç dosyada giderilemez; diff üç yol ve kapanış üçlüsü dışında bir dosya gösterir; `setmode.sh` ya da `halpatch.sh` bayt değişir. Commit yok. Kullanıcıya sade dilde iki ya da üç seçenek ve önerin. Bilinen Audit farkı (§3) sapma değildir. `ishtar_cam_modes` hâlâ açıksa sapma değildir. 404 ya da yeniden özel olması kaydedilir ve bu host işini durdurmaz. Silme yok. Görünürlük değiştirilmez.
7. **Plan dışı düzenleme yok.** `ishtar-cam-modes/` durur. `setmode.sh` bu commit'teki baytlarıyla kalır. Fayans kaynakları, snapshot ve Index yazılmaz. Beş kural alt plana işlenmez. `sed -i` yoktur. `.agc` içe aktarma yoktur. Resim boyutu ve pin girişi yazılmaz. Kamera hizmeti durmaz ve başlamaz.
8. **Kapanış,** beklenmedik durum yoksa sorulmadan: §1'de `6 · O3f` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O3c` için. Commit konusu `Window 6 O3f: host cleanup script for Faz10.3`. FF ve push yok. Ledger'a IMPL satırı yazılmaz. `:112` ve `:113` `planned` kalır.

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe. Betik, belgelerdeki yeni cümleler ve Ek A İngilizce kalır.

## 1. Döngü

- Bu oturum `O3f` bitince durur. `O3c` başlamaz.
- Bağlam omp Ek A.7 ile ölçülür. 300k'dan sonra yeni görev yok. Grok oturumunda bu sayaç yoktur: iş uzarsa aynı kural uygulanır.
- Yazım 200k'yı bitmeden geçerse §0 adım 7 ile bölünür. Bölünen parça `O3f` olarak `in_progress` kalır. Doğrulanmış bir üç dosya farkı commit edilir. Telefon yarısı eklenmez.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Ontology'de 2 NUL vardır; `grep` orada sessiz kalabilir.

1. Plan §0, §1 (`6 · O3f` satırı), §9.7 `H3` sınırı ve `Faz10.3` VAL. Karar 6, beş kural ve 41140 yalnız durduğunu doğrulamak için (§9.6).
2. PROJECT_LOG §2.6 ve §11'in son girdisi (`2026-11-24: Pencere 6 · O3b`).
3. Ek A.11. Görev metni buradan aynen alınır, yeniden yazılmaz.
4. İki belgenin A.11.2'de adı geçen aralıkları. Satır numaralarını yazardan önce yeniden ölç.
5. Ledger satırı yazılmaz. `:112` ve `:113` `planned` kalır.

## 3. Mevcut durum

**Beklenen durum (`6 · O3b` kapanışından sonra):**

- **Git:** dal `integrate/impl-96`, ağaç temiz, 109 commit. Uç konusu `Window 6 O3b: setmode retarget for Faz10.2` (`git log -1 --format=%s --grep '^Window 6 O3b:'`). Etiket yok. 359 izlenen dosya.
- **Yayın (a), push edilmedi:** `origin/main` = yerel `main` = `77b5ded`. `origin/main..HEAD` = 15. `git ls-remote origin` üç ref = `77b5ded`. `6 · O3b` açılışta 14 ölçtü. Bu commit on beşinciyi ekler.
- **Yayın (b), push edildi:** `main` = `origin/main` = `integrate/impl-96` = `HEAD`. Üç ref = `HEAD`. `origin/main..HEAD` = 0.
- **Yayın (c):** FF oldu, push olmadı. Yerel `main` = `HEAD`, `origin/main` = `77b5ded`.
- Başka yayın beklenmediktir. Hangisi olduğu kaydedilir.
- **GitHub (`6 · O3b`):** dört depo HTTP 200, 2026-11-24T12:08:02Z–12:08:07Z. `ishtar_cam_modes` açık (`updated_at` 2026-11-24T08:09:56Z). `ishtar` özel. `android_device_xiaomi_ishtar` ve `android_local_manifests` açık. Bu oturum yeniden ölçer. Hâlâ açık olmak sapma değildir. 404 ya da yeniden özel olması kaydedilir, host işini durdurmaz. Silme yok. Görünürlük değiştirilmez.
- **`setmode.sh`:** `vendor.camera-provider` ve `vendor.camera-provider-2-7-ext-uvc` başlar. Ext durur, başlamaz. `cameraserver` önce durur, sonda başlar. `50mp` uyuşmazlığı mod dosyasından ve `lock_acquire`'dan önce çıkar. `halpatch.sh` bayt-aynı. Bu oturum ikisine de yazmaz.
- **F10.2-01:** UVC çalışıyor, ext çalışmıyor, iki dosya `vendor_file`, üçü de 2026-11-15 ile aynı. Telefon yeniden ölçülmedi. Cümle PROJECT_LOG §11'dedir.
- **Audit:** kuyruk aracı hâlâ `READY`, baş `Faz10.1`. Bu bayat metindir. Ledger `:111` `verified`. P0 0, P1 0, P2 6, P3 49. Engel değil.
- **Kararlar (yeniden sorulmaz):** dilim `Faz10.2`–`Faz10.4`. Karar 6 bitti: `:165` ve `:192`. Beş kural §9.6'dadır. 41140 kapısında telefon yarısı durur.
- **Taban:** `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`. IMPL96 probe `1ac46226aff016b5bd1b83c6785851fe29dbe01202edd3f40b1a7a3308243d41`. IMPL96 smoke `dbbf5b4fccc5b2682466e53524b5e93854afdabe39c4b5385612a7c40d60d462`.
- **Index:** 443 satır, LF, NUL 0. `:165` ve `:192` bu oturumda yazılmaz. `:165` 703 bayttır. Satır bölünmez.
- **Sıcak noktalar:** Ontology 455 satır, LF, NUL 2. Comprehension 180 satır, LF. Ledger 663 satır, hepsi CRLF. `:111` `verified`. `:112`–`:115` `planned`.

## 4. Bu oturum: `6 · O3f`

**(a) Açılış.** `git status` temiz; `git log --oneline -8`; `git branch -vv`; uç yukarıdaki gibi; `git rev-list --count HEAD` = 109; `git tag` boş; `git ls-files` = 359. Yayın (a), (b) ya da (c) kaydedilir. Dört depo `gh api` ile ölçülür (`gh` yolu §8).

**(b) Taban.** §7. Sapma beklenmedik durumdur. Audit başının `Faz10.1` kalması sapma değildir. `prose_mentions` artabilir.

**(c) `H3`.** Yazara A.11.1 ve A.11.2, incelemeye A.11.1 ve A.11.3. Orkestratör `--fixture` koşar ve farkı okur. Açık P0 ya da P1, üç dosya içinde giderilir. Giderilemezse commit yok. `git diff` kod tarafında yalnız üç yolu gösterir. `setmode.sh` ve `halpatch.sh` bayt-aynı kalır. `ishtar-cam-modes/` farkta yoktur. Telefon yok.

**(d) Kapanış.** Beklenmedik durum yoksa sorulmadan: §1'de `6 · O3f` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O3c` için. `O3c`, `DEV2A`'dır: değişmemiş v2.2, ilk cihaz penceresi. Bu oturum onu yazmaz ve koşmaz. FF yok. Push yok.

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
3. Kamera yığını yanlış sırada başlatılmaz. `50mp` ile DCG/LN dışlaması kalkmaz. Bu aşama servis başlatmaz ve durdurmaz.
4. Ölçmeden iddia yok. AOSPA kanıtı HyperOS 4'e genellenmez. İki belgede AOSPA yolu tarihli kalır.
5. Depoya `camera.qcom.so`, `*.apk`, `*.zip`, `*.keystore`, `blobs/*.bin` girmez.
6. Sır, kimlik değeri ve başka cihazın serisi yazılmaz. Allowlist yalnız sayım (0).
7. Geçmiş yeniden yazılmaz. Push yalnız `git push origin main integrate/impl-96`, ayrı onayla. Bu oturum push etmez.
8. Komutlar `py -3` ile. `python` ve `python3` yok. `--fixture` için planın komutu `bash`'tir.
9. Ledger, `Main-Planing.md` ve `Autopsy.md` CRLF. Diğerleri LF. Satır sonu dönüştürülmez. `core.autocrlf` açıktır. `setmode.sh` LF kalır. Yeni betik LF olur. Ledger'ı `git -c core.autocrlf=false add` ile ekle. Bu oturum ledger yazmaz.
10. `Kullanim.txt`, `CHANGELOG.md` ve `docs/release-manifest.md` sürüm prosedürü dışında değişmez.

## 7. Doğrulama ve taban

Doğrulayıcı: `C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/scripts/validate_planner_docs.py`

| Kontrol | Taban (`6 · O3b` açılışı, 2026-11-24T12:08Z) |
|---|---|
| `step1`, `step2`, `step3-preflight` `--strict` | Çıkış 0 |
| `--mode all` | Çıkış 0; yalnız `P2:6,P3:49`; `PASS_WITH_WARNINGS`; P0 0, P1 0; 47/47/10 |
| `step3` | Çıkış 0. `--strict` çıkış 1, yalnız `strict_warning` |
| `step4 --strict` | Çıkış 1; `READY`; baş `Faz10.1` (bayat metin, §3) |
| `build-release.py --self-test` | `SELF-TEST: PASS`. Açılış ağacı `407fb9be…` idi. `setmode.sh` sonrası `05e2f57024a11faad28d4d818e507ae5cdbdbb553c8eae721bfbb682c5d55524` |
| Kimlik taraması | `6 · O3b` kapanışı §11'dedir. Kapanış sayısı bu oturumun §11'ine yazılır. |
| IMPL96 iki snapshot | Yukarıdaki sha256'lar |
| Ledger | 663 satır, hepsi CRLF |
| Index | 443 satır, LF. Bu oturum Index yazmaz |

Bayraksız `build-release.py` çalıştırılmaz. Kimlik taraması Ek A.5 betiğidir; değer basmaz. Kapanışta `git diff --stat` yalnız üç yol, plan, PROJECT_LOG ve bu dosyadır. `setmode.sh` ve `halpatch.sh` diff'i boştur. `--fixture` çıkış 0'dır. Adb satırı yoktur.

## 8. Tuzaklar

- `gh` PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- Ledger satırı CRLF korunur. Ontology'de 2 NUL vardır. `grep` sessiz kalabilir.
- AGC tercih değeri kopyalanırsa `[value withheld]` yaz. Bu aşama tercih dosyası okumaz.
- `--grep` satır başına bağlanır (`'^Window 6 O3b:'`).
- `:165` ve `:192` bu oturumda yazılmaz. `:165` 703 bayttır; 600 bayt hedefi için bölünmez.
- `6+` satırı ve `6 · O3i` ilk `pending` değildir. İlk `pending` `6 · O3f`'dir.
- Doğrulayıcının kuyruk başı `Faz10.1` diye kalır. Ledger satırı `verified`. İkisini birden doğru sanma.
- `O3f`, harfi geç olsa da `O3c`'den önce koşar. Bu oturum `O3c`'yi başlatmaz.
- `H4`, `O3d` zip md5'sini yazmadan başlamaz. Bu oturum zip derlemez.
- `setmode.sh` bu commit'te UVC'yi başlatır ve ext'i başlatmaz. Dosya bayt-aynı kalır.
- `ishtar_cam_modes` açıktır. Bunu yeniden sorma. Görünürlüğü sen değiştirme.
- `--fixture` sentetik dosyayı `$TEMP` altında kurar. Depoya tercih dosyası girmez. Çıkış 0 yalnız altı sonuç görünce olur (Ek A.11.2 madde 6).

## 9. İlk mesajda ne yapmalı

1. §2'yi oku. Açılış, yayın ve dört depoyu ölç.
2. Ağaç ve taban tutuyorsa `H3`'ü A.11 ile yazdır, `--fixture` koş, incelet ve kapan. Adb yok. Yeni onay yok.
3. Sapma varsa commit yok.
4. FF yok. Push yok.

---
