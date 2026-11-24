# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç. İki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 6 · O3h'nin kapanışında yazıldı. Aşama: **Pencere 6 · O4 - sıcak noktalar ve geçitler**. Bu oturum `LDG6` ve `GATE6` uygular. `Faz10.4` telefon yarısı kapalıdır. Bu oturum `O3i`'yi ve `O5`'i başlatmaz. Özettir; nihai kaynak plan §9.5, §9.6, §9.7, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir. ROM derleme bırakıldı (`DEC-28`). Pencere 6 · O3h bitti: fayans ve WebUI kağıdı yazıldı, `H4-R` P0 0, P1 0, P2 0, F10.4-09 geçici paketi depo dışında. §9.6 durur. Alt plan değişmedi.

1. **Tek aşama:** §1'de `6` `in_progress`, `6 · O3h` `done`, ilk `pending` `6 · O4`. `6 · O3i` `blocked` durur ve ilk `pending` değildir. `6+` kalan kuyruktur. Bu oturum `O3i`'yi ve `O5`'i başlatmaz. Sohbet `O4` bitince durur.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir. Karar 6, beş kural, 41140 kapısı ve cihaz penceresi sırası yeniden açılmaz.
3. **İş:** `LDG6`, sonra `GATE6`. `LDG6` yalnız biten dilimin ledger satırını yazar. `Faz10.2` kabulü tutarsa `:112` ve `IMPL-98`. `Faz10.3` kabulü tutarsa `:113` ve `IMPL-99`. Telefon yarısı bitmediği için `:114` `planned` kalır ve `IMPL-100` yazılmaz. `:111` ve `:115` durur. `Faz10.4` `verified` sayılmaz. Ontology F10.2-05 için yeniden yazılmaz. Telefon yok. `setmode.sh` çağrılmaz. Zip yeniden derlenmez.
4. **Cihaz:** adb yok. `adb devices` yok. Alt ajan adb, doğrulayıcı, test ve derleme çalıştırmaz.
5. **Onay:** yeni plan onayı sorulmaz. Alt plan, `Main-Planing.md`, Index ve Audit yazılmaz.
6. **Beklenmedik durum:** açılış §3'e uymaz; geçit tabandan sapar; görev sahiplik dışına yazar; `setmode.sh`, `halpatch.sh` ya da `post-fs-data.sh` bayt değişir; `:114` `planned` kalmaz; `:111` ya da `:115` değişir; `IMPL-100` yazılır; açık P0 ya da P1 kalır. Diff bu oturumun ledger satırı, plan, PROJECT_LOG ve bu dosya dışında bir dosya gösterirse commit yok.
   Kullanıcıya sade dilde iki ya da üç seçenek ve önerin. Bilinen Audit farkı (§3) sapma değildir. `ishtar_cam_modes` hâlâ açıksa sapma değildir. 404 ya da yeniden özel olması kaydedilir ve bu pencereyi durdurmaz. Silme yok. Görünürlük değiştirilmez.
7. **Plan dışı düzenleme yok.** Ledger yazımı yalnız §4 ve §5'tedir. Satır sonu CRLF kalır. `git -c core.autocrlf=false add` ile eklenir. Fayansa basılmaz. Karo uygulamasına kök izni verilmez. Yeni anahtar üretilmez. Parola yazılmaz.
8. **Kapanış,** beklenmedik durum yoksa sorulmadan: §1'de `6 · O4` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O5` için. Commit konusu `Window 6 O4: hot spots and gates for the finished slices`. FF ve push yok.

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe. Ek A İngilizce kalır.

## 1. Döngü

- Bu oturum `O4` bitince durur. `O3i` ve `O5` başlamaz. `O4` telefon açmaz.
- Bağlam omp Ek A.7 ile ölçülür. 300k'dan sonra yeni görev yok. Grok oturumunda bu sayaç yoktur: iş uzarsa aynı kural uygulanır.
- Yazım 200k'yı bitmeden geçerse doğrulanmış bir noktada bölünür. `O5` bu parçaya girmez.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Ontology'de 2 NUL vardır; `grep` orada sessiz kalabilir.

1. Plan §0, §1 (`6 · O4` satırı), §9.5 sıcak nokta cümlesi, §9.6 ve §9.7'nin kapı cümleleri. Karar 6, beş kural ve 41140 yalnız durduğunu doğrulamak için.
2. PROJECT_LOG §2.6 ve §11'in son girdisi (`2026-11-24: Pencere 6 · O3h`).
3. `Faz10.2` ve `Faz10.3` kabul bölümleri. Metni yeniden yazma. Kabul tutmuyorsa o satır `planned` kalır ve bu bir duruş olarak yazılır.
4. Ledger `:111`–`:115`. `:111` `verified`. `:112`–`:115` bu oturumun açılışında `planned`.
5. Index yazılmaz. `:165` 703 bayttır. Satır bölünmez.

## 3. Mevcut durum

**Beklenen durum (`6 · O3h` kapanışından sonra):**

- **Git:** dal `integrate/impl-96`, ağaç temiz, 115 commit. Uç konusu `Window 6 O3h: tile and WebUI sources for Faz10.4` (`git log -1 --format=%s --grep '^Window 6 O3h:'`). Etiket yok. 367 izlenen dosya.
- **Yayın (a), push edilmedi:** `origin/main` = yerel `main` = `77b5ded`. `origin/main..HEAD` = 21. `git ls-remote origin` üç ref = `77b5ded`.
- **Yayın (b), push edildi:** `main` = `origin/main` = `integrate/impl-96` = `HEAD`. Üç ref = `HEAD`. `origin/main..HEAD` = 0.
- **Yayın (c):** FF oldu, push olmadı. Yerel `main` = `HEAD`, `origin/main` = `77b5ded`.
- Başka yayın beklenmediktir. Hangisi olduğu kaydedilir.
- **GitHub (`6 · O3h`):** dört depo HTTP 200, 2026-11-24T18:32:29Z–18:32:32Z. `ishtar_cam_modes` açık (`updated_at` 2026-11-24T08:09:56Z). `ishtar` özel. `android_device_xiaomi_ishtar` ve `android_local_manifests` açık. Bu oturum yeniden ölçer. Hâlâ açık olmak sapma değildir. 404 ya da yeniden özel olması kaydedilir, pencereyi durdurmaz. Silme yok. Görünürlük değiştirilmez.
- **Telefon:** son kayıt `6 · O3g`. Bu oturum telefonu okumaz ve yazmaz. `O3g` boşta telefon izni bu oturuma taşınmaz.
- **Faz10.4 paketi:** `%TEMP%/ishtar-cam-modes-faz104.zip`, md5 `c76bb5aa8733f1ce05b6fe749ac98ee4`, sha256 `7571b4bc112d0a6c3be1aca3bec2c653898eb61a75656432b7a6db5e7ef261e5`, 1008651 bayt, 42 girdi. Paket içi `setmode.sh` `ffcd267ee87227e560cc35245671547b`. Paket içi `post-fs-data.sh` `7235687314cf06639afc95210e877682`. `tile-app.apk` md5 `d07adc43d4ed994c47bc647eca5940a3`. Sertifika SHA-256 `51d1eb54b3b6f45c1ea0b7d3e009fbe5aeb184759fcbab6ef9778df02e69063f`. Anahtar yolu `ishtar-cam-modes/tile-app/debug.keystore`. Parola yazılmaz. Bu zip yeniden derlenmez.
- **Faz10.2 zip:** md5 `19a4304c71acc934c9bb5a8a09b1964c`. Yeniden derlenmez. `dist/` md5 `e95789572311cc95266d3ab4045cdcba` durur.
- **Audit:** kuyruk aracı hâlâ `READY`, baş `Faz10.1`. Bu bayat metindir. Ledger `:111` `verified`. P0 0, P1 0, P2 6, P3 49. Engel değil.
- **Kararlar (yeniden sorulmaz):** dilim `Faz10.2`–`Faz10.4`. Karar 6 bitti: `:165` ve `:192`. Beş kural §9.6'dadır. 41140 kapısında telefon yarısı durur.
- **Taban:** `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`. IMPL96 probe `1ac46226aff016b5bd1b83c6785851fe29dbe01202edd3f40b1a7a3308243d41`. IMPL96 smoke `dbbf5b4fccc5b2682466e53524b5e93854afdabe39c4b5385612a7c40d60d462`.
- **Index:** 443 satır, LF, NUL 0. `:165` ve `:192` bu oturumda yazılmaz. `:165` 703 bayttır. Satır bölünmez.
- **Sıcak noktalar:** Ontology 455 satır, LF, NUL 2. Comprehension 180 satır, LF. Ledger 663 satır, hepsi CRLF. `:111` `verified`. `:112`–`:115` `planned`. `O4` Ontology'yi F10.2-05 için yeniden yazmaz.

## 4. Bu oturum: `6 · O4`

**(a) Açılış.** `git status` temiz; `git log --oneline -8`; `git branch -vv`; uç yukarıdaki gibi; `git rev-list --count HEAD` = 115; `git tag` boş; `git ls-files` = 367. Yayın (a), (b) ya da (c) kaydedilir. Dört depo `gh api` ile ölçülür (`gh` yolu §8).

**(b) Taban.** §7. Sapma beklenmedik durumdur. Audit başının `Faz10.1` kalması sapma değildir. `prose_mentions` artabilir.

**(c) LDG6.** Biten dilimlerin kabulü alt plandan okunur. Tutan `Faz10.2` satırı `:112` ve `IMPL-98` olur. Tutan `Faz10.3` satırı `:113` ve `IMPL-99` olur. Tutmayan satır `planned` kalır. `:114` `planned` kalır. `IMPL-100` yazılmaz. `:111` ve `:115` değişmez. İkinci `DEC-33` yazılmaz.

**(d) GATE6.** Ledger yazımından sonra §7 geçitleri. Açık P0 ya da P1 varsa commit yok.

**(e) Kapanış.** Beklenmedik durum yoksa sorulmadan: §1'de `6 · O4` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O5` için. `O5` bu oturumda yazılmaz. FF yok. Push yok.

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
| `Faz10.2` zip | md5 `19a4304c…` kayıtlı | `6 · O3d` |
| AGC üçlüsü | Sahip ve etiket W3P04 ile aynı. Yazım geçti | `6 · O3g` |
| Fayans kağıdı | `H4` bitti. `H4-R` P0 0, P1 0, P2 0 | `6 · O3h` |
| Sertifika | SHA-256 `51d1eb54…`. Yeni anahtar yok | `6 · O3h` |
| Faz10.4 zip | md5 `c76bb5aa…`, depo dışı | `6 · O3h` |
| Boşta telefon izni | Yalnız `O3g` sohbeti. Bu oturuma taşınmaz | kullanıcı, 2026-11-24 |

## 6. Değişmezler

1. AGC'de 50 MP'yi yeni kanıt olmadan açma (`DEC-14`). Geniş RAW tablosunu daraltma.
2. `pref_camera_picturesize_back_key` doğrudan yazılmaz. Tercih değeri yazılmaz; kopya gerekirse `[value withheld]`.
3. Kamera yığını bu oturumda durmaz ve başlamaz. `setmode.sh` çağrılmaz.
4. Ölçmeden iddia yok. AOSPA kanıtı HyperOS 4'e genellenmez.
5. Depoya `camera.qcom.so`, `*.apk`, `*.zip`, `*.keystore`, `blobs/*.bin` girmez. Eski snapshot bayt-aynı kalır. Temp paket ve AGC yedeği depoya kopyalanmaz.
6. Sır, kimlik değeri, parola ve başka cihazın serisi yazılmaz. Allowlist yalnız sayım olarak kalır.
7. Geçmiş yeniden yazılmaz. Push yalnız `git push origin main integrate/impl-96`, ayrı onayla. Bu oturum push etmez.
8. Komutlar `py -3` ile. `python` ve `python3` yok.
9. Ledger, `Main-Planing.md` ve `Autopsy.md` CRLF. Diğerleri LF. Satır sonu dönüştürülmez. `core.autocrlf` açıktır. Ledger'ı `git -c core.autocrlf=false add` ile ekle.
10. `Kullanim.txt`, `CHANGELOG.md` ve `docs/release-manifest.md` sürüm prosedürü dışında değişmez.

## 7. Doğrulama ve taban

Doğrulayıcı: `C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/scripts/validate_planner_docs.py`

| Kontrol | Taban (`6 · O3h` açılışı, 2026-11-24T18:32Z) |
|---|---|
| `step1`, `step2`, `step3-preflight` `--strict` | Çıkış 0 |
| `--mode all` | Çıkış 0; yalnız `P2:6,P3:49`; `PASS_WITH_WARNINGS`; P0 0, P1 0; 47/47/10 |
| `step3` | Çıkış 0. `--strict` çıkış 1, yalnız `strict_warning` |
| `step4 --strict` | Çıkış 1; `READY`; baş `Faz10.1` (bayat metin, §3) |
| `build-release.py --self-test` | `SELF-TEST: PASS`. sha256 `05e2f57024a11faad28d4d818e507ae5cdbdbb553c8eae721bfbb682c5d55524` |
| Kimlik taraması | `6 · O3h` kapanışı §11'dedir. Kapanış sayısı bu oturumun §11'ine yazılır |
| IMPL96 iki snapshot | Yukarıdaki sha256'lar |
| Ledger | 663 satır, hepsi CRLF. `O4` biten satırı eklerken satır sayısını yeniden ölçer |
| Index | 443 satır, LF. Bu oturum Index yazmaz |

Bayraksız `build-release.py` çalıştırılmaz. Kimlik taraması Ek A.5 betiğidir; değer basmaz. Ledger yazımından sonra geçitler yeniden koşar. Kuyruk başının `Faz10.1` kalması, ledger `:111` `verified` iken, sapma değildir.

## 8. Tuzaklar

- `gh` PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- Ledger satırı CRLF korunur. Ontology'de 2 NUL vardır. `grep` sessiz kalabilir.
- `--grep` satır başına bağlanır (`'^Window 6 O3h:'`).
- `:165` ve `:192` bu oturumda yazılmaz. `:165` 703 bayttır; 600 bayt hedefi için bölünmez.
- `6+` satırı ve `6 · O3i` ilk `pending` değildir. İlk `pending` `6 · O4`'tür.
- Doğrulayıcının kuyruk başı `Faz10.1` diye kalır. Ledger satırı `verified` olabilir. İkisini birden doğru sanma.
- `O4` ledger ve geçittir. `O3i` bu oturumda başlamaz. Telefon yok.
- `ishtar_cam_modes` açıktır. Bunu yeniden sorma. Görünürlüğü sen değiştirme.
- `:114` telefon yarısı bitmeden `planned` kalır. `IMPL-100` yazılmaz. `Faz10.4` `verified` sayılmaz.
- Eski snapshot bayt-aynı kalır. Üç `Faz10.3` smoke yeniden yazılmaz.
- `HAL_STOCK_MD5` değiştirilmez.
- Fayansa basılmaz. Karo uygulamasına kök izni verilmez.
- Yeni anahtar üretilmez. Parola yazılmaz. `git status` apk, zip ya da anahtar göstermez.

## 9. İlk mesajda ne yapmalı

1. §2'yi oku. Açılış, yayın ve dört depoyu ölç.
2. Ağaç ve taban tutuyorsa `LDG6` ile başla. Yeni plan onayı sorma. Adb yok.
3. Sapma varsa commit yok.
4. FF yok. Push yok.

---
