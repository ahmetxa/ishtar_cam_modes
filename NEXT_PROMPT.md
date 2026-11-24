# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç. İki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 6 · O4'ün kapanışında yazıldı. Aşama: **Pencere 6 · O5 - son inceleme ve kapanış**. Bu oturum `REV-7` ve `SEC-F` ile başlar, sonra `FIX6`, `GATE6`, `C6`. FF ayrı evet ister. Push ayrı evet ister. `O3i` başlamaz. `Faz10.2` `verified` yazılmaz. Özettir; nihai kaynak plan §9.5, §9.6, §9.7, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir. ROM derleme bırakıldı (`DEC-28`). Pencere 6 · O4 bitti: `Faz10.3` ledger satırı `verified` (`IMPL-99`). `Faz10.2` kabulü tutmadı; `:112` `planned` kaldı. `Faz10.4` telefon yarısı kapalıdır. §9.6 ve §9.7 durur.

1. **Tek aşama:** §1'de `6` `in_progress`, `6 · O4` `done`, ilk `pending` `6 · O5`. `6 · O3i` `blocked` durur ve ilk `pending` değildir. `6+` kalan kuyruktur. Bu oturum `O3i`'yi başlatmaz. Sohbet `O5` bitince durur.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir. Karar 6, beş kural, 41140 kapısı ve cihaz penceresi sırası yeniden açılmaz.
3. **İş:** `REV-7` ile `SEC-F` paralel, sonra `FIX6`, `GATE6`, `C6`. `DEL6` dört depoyu ölçer. FF yalnız `C6`'dan sonra ve ayrı evetle. Push yalnız ondan sonra ve ayrı evetle. Bu oturum `:112`'yi `verified` yapmaz ve `IMPL-98` yazmaz. `:114` `planned` kalır. `IMPL-100` yazılmaz. `:111` ve `:115` durur. `Faz10.4` `verified` sayılmaz.
4. **Cihaz:** adb yok. `adb devices` yok. `setmode.sh` çağrılmaz. Zip yeniden derlenmez. Fayansa basılmaz. Karo uygulamasına kök izni verilmez.
5. **Onay:** yeni plan onayı sorulmaz. Alt plan, `Main-Planing.md`, Index ve Audit yazılmaz. Ontology F10.2-05 için yeniden yazılmaz.
6. **Beklenmedik durum:** açılış §3'e uymaz; geçit tabandan sapar; görev sahiplik dışına yazar; `setmode.sh`, `halpatch.sh` ya da `post-fs-data.sh` bayt değişir; `:112` `verified` olur ya da `IMPL-98` yazılır; `:114` `planned` kalmaz; `:111` ya da `:115` değişir; `IMPL-100` yazılır; açık P0 ya da P1 kalır; `O3i` başlar. Karar 6, beş kural, 41140 kapısı ya da cihaz penceresi sırasını yeniden açan bir bulgu düzeltme değildir: commit yok.
   Kullanıcıya sade dilde iki ya da üç seçenek ve önerin. Bilinen Audit farkı (§3) sapma değildir. `ishtar_cam_modes` hâlâ açıksa sapma değildir. 404 ya da yeniden özel olması kaydedilir ve bu pencereyi durdurmaz. Silme yok. Görünürlük değiştirilmez.
7. **Plan dışı düzenleme yok.** `FIX6` yalnız bulgunun kendi dosyasına iner. Ledger'da bu oturum `:112` ve `:114` satırını `verified` yapmaz. Satır sonu ledger'da CRLF kalır. `git -c core.autocrlf=false add` ledger için durur.
8. **Kapanış,** beklenmedik durum yoksa sorulmadan: §1'de `6 · O5` `done`, PROJECT_LOG §2.6 ve §11, bu dosya sonraki kuyruk için. FF ve push bu kapanışın içinde yoktur; her biri ayrı evet ister. `6` satırı, `Faz10.2` ve `Faz10.4` açık kaldığı için `in_progress` kalır. `6 · O3i` `blocked` kalır.

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe. Ek A İngilizce kalır.

## 1. Döngü

- Bu oturum `O5` bitince durur. `O3i` başlamaz. `O5` telefon açmaz.
- Bağlam omp Ek A.7 ile ölçülür. 300k'dan sonra yeni görev yok. Grok oturumunda bu sayaç yoktur: iş uzarsa aynı kural uygulanır.
- Yazım 200k'yı bitmeden geçerse doğrulanmış bir noktada bölünür. FF ve push o parçaya girmez.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Ontology'de 2 NUL vardır; `grep` orada sessiz kalabilir.

1. Plan §0, §1 (`6 · O5` satırı), §9.5 kapanış başlığı ve sıcak nokta cümlesi, §9.6 ve §9.7'nin kapı cümleleri. Karar 6, beş kural ve 41140 yalnız durduğunu doğrulamak için.
2. PROJECT_LOG §2.6 ve §11'in son girdisi (`2026-11-24: Pencere 6 · O4`). `Faz10.2` duruşu oradadır.
3. Ledger `:111`–`:115`. `:111` `verified`. `:112` `planned`. `:113` `verified`, `IMPL-99`. `:114` ve `:115` `planned`. `IMPL-98` ve `IMPL-100` yoktur.
4. Index yazılmaz. `:165` 703 bayttır. Satır bölünmez.

## 3. Mevcut durum

**Beklenen durum (`6 · O4` kapanışından sonra):**

- **Git:** dal `integrate/impl-96`, ağaç temiz, 116 commit. Uç konusu `Window 6 O4: hot spots and gates for the finished slices` (`git log -1 --format=%s --grep '^Window 6 O4:'`). Etiket yok. 367 izlenen dosya. `git branch -vv` upstream göstermeyebilir. Bu sapma değildir.
- **Yayın (a), push edilmedi:** `origin/main` = yerel `main` = `77b5ded`. `origin/main..HEAD` = 22. `git ls-remote origin` üç ref = `77b5ded`.
- **Yayın (b), push edildi:** `main` = `origin/main` = `integrate/impl-96` = `HEAD`. Üç ref = `HEAD`. `origin/main..HEAD` = 0.
- **Yayın (c):** FF oldu, push olmadı. Yerel `main` = `HEAD`, `origin/main` = `77b5ded`.
- Başka yayın beklenmediktir. Hangisi olduğu kaydedilir.
- **GitHub (`6 · O4`):** dört depo HTTP 200, 2026-11-24T19:17:05Z. `ishtar_cam_modes` açık (`updated_at` 2026-11-24T08:09:56Z). `ishtar` özel. `android_device_xiaomi_ishtar` ve `android_local_manifests` açık. Bu oturum yeniden ölçer. Hâlâ açık olmak sapma değildir. 404 ya da yeniden özel olması kaydedilir, pencereyi durdurmaz. Silme yok. Görünürlük değiştirilmez.
- **Telefon:** son kayıt `6 · O3g`. Bu oturum telefonu okumaz ve yazmaz.
- **Faz10.2 duruşu:** kabul tutmadı. `:112` `planned`. `IMPL-98` yok. Üç açık madde: O3c günlüğü sensör bind ve `DURDU(HAL)` satırını göstermedi; `mode.file` boştu, `stock` değil; dokuz modda 1080p60 ve 4K60 çekilmedi. Kural 1 çekilmemiş kaydı `verified` yapmaz. Tutan ölçüler PROJECT_LOG §11'dedir. Bu oturum o satırı kapatmaz.
- **Faz10.3:** kapandı. `:113` `verified`, `IMPL-99`. Armed 10 sonra 0. Üç snapshot `20261124-1814`, `20261124-1818`, `20261124-1823`.
- **Faz10.4:** kağıt yarısı `6 · O3h`'de bitti. Telefon yarısı kapalı. Yönetici 41150 / `v4.3.0-r2`. 41140 kapısı kapalı. Kod uydurulmaz. `:114` `planned`.
- **Faz10.4 paketi:** `%TEMP%/ishtar-cam-modes-faz104.zip`, md5 `c76bb5aa8733f1ce05b6fe749ac98ee4`, sha256 `7571b4bc112d0a6c3be1aca3bec2c653898eb61a75656432b7a6db5e7ef261e5`, 1008651 bayt, 42 girdi. Bu zip yeniden derlenmez.
- **Faz10.2 zip:** md5 `19a4304c71acc934c9bb5a8a09b1964c`. Yeniden derlenmez. `dist/` md5 `e95789572311cc95266d3ab4045cdcba` durur.
- **Audit:** kuyruk aracı hâlâ `READY`, baş `Faz10.1`. Bu bayat metindir. Ledger `:111` `verified`. P0 0, P1 0, P2 6, P3 49. Engel değil.
- **Kararlar (yeniden sorulmaz):** dilim `Faz10.2`–`Faz10.4`. Karar 6 bitti: `:165` ve `:192`. Beş kural §9.6'dadır. 41140 kapısında telefon yarısı durur.
- **Taban:** `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`. IMPL96 probe `1ac46226aff016b5bd1b83c6785851fe29dbe01202edd3f40b1a7a3308243d41`. IMPL96 smoke `dbbf5b4fccc5b2682466e53524b5e93854afdabe39c4b5385612a7c40d60d462`.
- **Index:** 443 satır, LF, NUL 0. `:165` ve `:192` bu oturumda yazılmaz. `:165` 703 bayttır.
- **Sıcak noktalar:** Ontology 455 satır, LF, NUL 2. Comprehension 180 satır, LF. Ledger 664 satır, hepsi CRLF. `:111` `verified`. `:112` `planned`. `:113` `verified`. `:114` ve `:115` `planned`.

## 4. Bu oturum: `6 · O5`

**(a) Açılış.** `git status` temiz; `git log --oneline -8`; `git branch -vv`; uç yukarıdaki gibi; `git rev-list --count HEAD` = 116; `git tag` boş; `git ls-files` = 367. Yayın (a), (b) ya da (c) kaydedilir. Dört depo `gh api` ile ölçülür (`gh` yolu §8).

**(b) Taban.** §7. Sapma beklenmedik durumdur. Audit başının `Faz10.1` kalması sapma değildir. `prose_mentions` artabilir.

**(c) REV-7 ve SEC-F.** Pencere 6 farkı. İkisi paralel, salt taslak. `Faz10.2`'yi kapatma önerisi düzeltme değildir.

**(d) FIX6.** P0 ve P1 kalmaz. Düzeltme bulgunun dosyasındadır. `:112` ve `:114` `planned` kalır.

**(e) GATE6.** §7 geçitleri. Açık P0 ya da P1 varsa commit yok.

**(f) C6.** Beklenmedik durum yoksa sorulmadan: §1'de `6 · O5` `done`, PROJECT_LOG §2.6 ve §11, bu dosya sonraki kuyruk için. `6` `in_progress` kalır. `6 · O3i` `blocked` kalır.

**(g) FF ve push.** Her biri ayrı evet. Evet yoksa yapılmaz. `DEL6` silme değildir.

## 5. Kullanıcı kararları

| Karar | Durum | Kayıt |
|---|---|---|
| K7 HyperOS 4 | Modülü uyarla; Faz 7 ve 8 emekli | `DEC-32` |
| K9 50MP HAL | Hayır, şimdilik | `DEC-33`. İkinci satır yok |
| Pencere 6 · O1 | `Faz10.2`–`10.4`, on üç aşama | plan §9.5 |
| Karar 6 | Bitti. `:165` ve `:192` | `IDX6` |
| Karar 7 | Beş kural §9.6'da. Alt plan durur | `CT6a` |
| 41140 kapısı | Telefon yarısı durur. Kod uydurulmaz | `6 · O3i` `blocked` |
| `Faz10.2` | Kabul tutmadı. `:112` `planned` | `6 · O4` |
| `Faz10.3` | Kapandı. `:113` `verified`, `IMPL-99` | `6 · O4` |
| `Faz10.4` | Kağıt bitti. Telefon yarısı kapalı | `6 · O3h`, `6 · O3i` |
| FF ve push | Ayrı evet. Bu dosya evet değildir | yayın (a) |
| `ishtar_cam_modes` | Açık kaldı. `DEC-27` metni durur | kullanıcı, 2026-11-24 |

## 6. Değişmezler

1. AGC'de 50 MP'yi yeni kanıt olmadan açma (`DEC-14`). Geniş RAW tablosunu daraltma.
2. `pref_camera_picturesize_back_key` doğrudan yazılmaz. Tercih değeri yazılmaz; kopya gerekirse `[value withheld]`.
3. Kamera yığını bu oturumda durmaz ve başlamaz. `setmode.sh` çağrılmaz.
4. Ölçmeden iddia yok. AOSPA kanıtı HyperOS 4'e genellenmez. Boş `mode.file`, `stock` sayılmaz.
5. Depoya `camera.qcom.so`, `*.apk`, `*.zip`, `*.keystore`, `blobs/*.bin` girmez. Eski snapshot bayt-aynı kalır.
6. Sır, kimlik değeri, parola ve başka cihazın serisi yazılmaz. Allowlist yalnız sayım olarak kalır.
7. Geçmiş yeniden yazılmaz. Push yalnız `git push origin main integrate/impl-96`, ayrı onayla.
8. Komutlar `py -3` ile. `python` ve `python3` yok.
9. Ledger, `Main-Planing.md` ve `Autopsy.md` CRLF. Diğerleri LF. Satır sonu dönüştürülmez. `core.autocrlf` açıktır.
10. `Kullanim.txt`, `CHANGELOG.md` ve `docs/release-manifest.md` sürüm prosedürü dışında değişmez.

## 7. Doğrulama ve taban

Doğrulayıcı: `C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/scripts/validate_planner_docs.py`

| Kontrol | Taban (`6 · O4` kapanışı, 2026-11-24) |
|---|---|
| `step1`, `step2`, `step3-preflight` `--strict` | Çıkış 0 |
| `--mode all` | Çıkış 0; yalnız `P2:6,P3:49`; `PASS_WITH_WARNINGS`; P0 0, P1 0; 47/47/10 |
| `step3` | Çıkış 0. `--strict` çıkış 1, yalnız `strict_warning` |
| `step4 --strict` | Çıkış 1; `READY`; baş `Faz10.1` (bayat metin, §3) |
| `build-release.py --self-test` | `SELF-TEST: PASS`. sha256 `7571b4bc112d0a6c3be1aca3bec2c653898eb61a75656432b7a6db5e7ef261e5` |
| Kimlik taraması | `6 · O4` kapanışı §11'dedir. Kapanış sayısı bu oturumun §11'ine yazılır |
| IMPL96 iki snapshot | Yukarıdaki sha256'lar |
| Ledger | 664 satır, hepsi CRLF. `:113` `verified`. `:112` ve `:114` `planned` |
| Index | 443 satır, LF. Bu oturum Index yazmaz |

Bayraksız `build-release.py` çalıştırılmaz. `05e2f570…` H4 öncesi paketin özetiydi. Bu ağacın özeti `7571b4bc…` ile H4 zip'i aynıdır. Kimlik taraması Ek A.5 betiğidir; değer basmaz. Kuyruk başının `Faz10.1` kalması, ledger `:111` `verified` iken, sapma değildir.

## 8. Tuzaklar

- `gh` PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- Ledger satırı CRLF korunur. Ontology'de 2 NUL vardır. `grep` sessiz kalabilir.
- `--grep` satır başına bağlanır (`'^Window 6 O4:'`).
- `:165` ve `:192` bu oturumda yazılmaz. `:165` 703 bayttır; 600 bayt hedefi için bölünmez.
- `6+` satırı ve `6 · O3i` ilk `pending` değildir. İlk `pending` `6 · O5`'tir.
- Doğrulayıcının kuyruk başı `Faz10.1` diye kalır. Ledger `:111` ve `:113` `verified` olabilir. Üçünü birden yanlış sanma.
- `Faz10.2` kabulü bu pencerede kapanmaz. Boş `mode.file` `stock` değildir. Çekilmemiş video kural 1 ile geçmez.
- `O5` inceleme ve kapanıştır. `O3i` bu oturumda başlamaz. Telefon yok.
- `ishtar_cam_modes` açıktır. Bunu yeniden sorma. Görünürlüğü sen değiştirme. Silme yok.
- `:114` `planned` kalır. `IMPL-100` yazılmaz. `Faz10.4` `verified` sayılmaz.
- `HAL_STOCK_MD5` değiştirilmez. Yeni anahtar üretilmez. Parola yazılmaz.
- FF ve push ayrı evettir. Bu dosyayı yapıştırmak evet değildir.

## 9. İlk mesajda ne yapmalı

1. §2'yi oku. Açılış, yayın ve dört depoyu ölç.
2. Ağaç ve taban tutuyorsa `REV-7` ve `SEC-F` ile başla. Yeni plan onayı sorma. Adb yok. `Faz10.2` satırını kapatma.
3. Sapma varsa commit yok.
4. FF yok, ayrı evet gelmedikçe. Push yok, ayrı evet gelmedikçe.

---
