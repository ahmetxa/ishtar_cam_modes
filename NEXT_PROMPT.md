# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç. İki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 6 · O2a'nın kapanışında yazıldı. Aşama: **Pencere 6 · O2b - kontrat**. Bu oturum `CT6b`'yi yazar ve kapanır. Uygulama yok. Index yok. Telefon yok. Özettir; nihai kaynak plan §9.5, §9.6, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir. ROM derleme bırakıldı (`DEC-28`). Pencere 6 · O2a bitti: kontrat §9.6 ve Ek A.10. Beş kural orada durur. Alt plan değişmedi.

1. **Tek aşama:** §1'de `6` `in_progress`, `6 · O2a` `done`, ilk `pending` `6 · O2b`. `6 · O3i` `blocked` durur ve ilk `pending` değildir. `6+` kalan kuyruktur. Bu oturum `O3a`'yı başlatmaz.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir. §9.6'daki beş kural, karar 6, 41140 kapısı ve cihaz penceresi sırası yeniden açılmaz.
3. **İş:** `CT6b`. `Faz10.3` ve `Faz10.4` VAL komutları. `H3` ve `H4` için İngilizce görev metinleri. Ayrıntı plan §9.5. `Faz10.2` kontratı (§9.6, Ek A.10) bu oturumda yeniden yazılmaz.
4. **Cihaz:** adb yok. `adb devices` yok. Ortamda `ANDROID_SERIAL` aranmaz. Kurulum, yeniden başlatma, mod geçişi, AGC yazımı ve `Faz10.4` telefon yarısı yok.
5. **Onay kapısı yok:** kontrat, `4 · O2` ve `5 · O2` emsalidir. Yeni plan onayı sorulmaz. Index, alt plan, Audit, `Main-Planing.md` ve ledger yazılmaz.
6. **Beklenmedik durum:** açılış §3'e uymaz; geçit tabandan sapar; P0 ya da P1; ajan kendi dosyası dışına yazar. Commit yok. Kullanıcıya sade dilde iki ya da üç seçenek ve önerin. Bilinen Audit farkı (§3) sapma değildir.
7. **Plan dışı düzenleme yok.** `setmode.sh`, temizlik betiği, fayans kaynakları ve snapshot yazılmaz. Beş kural alt plana işlenmez. Audit §12 hâlâ `:111` için `planned` der. Ledger `:111` `verified`.
8. **Kapanış,** beklenmedik durum yoksa sorulmadan: kontrat bölümü, §1'de `6 · O2b` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O3a` için. Commit konusu `Window 6 O2b: contract for Faz10.3 and Faz10.4`. FF ve push yok. Ledger'a IMPL satırı yazılmaz.

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe; Ek A ve görev metinleri İngilizce.

## 1. Döngü

- Bu oturum `O2b` bitince durur. `O3a` başlamaz.
- Bağlam omp Ek A.7 ile ölçülür. 300k'dan sonra yeni görev yok. Grok oturumunda bu sayaç yoktur: iş uzarsa aynı kural uygulanır.
- Kontrat 200k'yı yazım bitmeden geçerse §0 adım 7 ile bölünür. Bölünen parça `O2b` olarak `in_progress` kalır.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Ontology'de 2 NUL vardır; `grep` orada sessiz kalabilir.

1. Plan §0, §1 (`6 · O2b` satırı), §3, §9.5 (`CT6b`, `H3`, `H4`, 41140). §9.6 beş kural, karar 6 ve cihaz penceresi için.
2. PROJECT_LOG §2.6 ve §11'in son girdisi (`2026-11-24: Pencere 6 · O2a`).
3. `Faz10.3` alt planı §7–§10. Sonra `Faz10.4` alt planı §7–§10. Kabul ve VAL buradadır. Dosyaların tamamı gerekmez.
4. Ledger `:113` ve `:114` yalnız durum hücresi. İkisi de `planned` kalır. Satır yazılmaz.

## 3. Mevcut durum

**Beklenen durum (`6 · O2a` kapanışından sonra):**

- **Git:** dal `integrate/impl-96`, ağaç temiz, 106 commit. Uç konusu `Window 6 O2a: contract for Faz10.2` (`git log -1 --format=%s --grep '^Window 6 O2a:'`). Etiket yok. 359 izlenen dosya.
- **Yayın (a), push edilmedi:** `origin/main` = yerel `main` = `77b5ded`. `origin/main..HEAD` = 12. `git ls-remote origin` üç ref = `77b5ded`. `6 · O2a` açılışta 11 ölçtü. Bu commit on ikinciyi ekler.
- **Yayın (b), push edildi:** `main` = `origin/main` = `integrate/impl-96` = `HEAD`. Üç ref = `HEAD`. `origin/main..HEAD` = 0.
- **Yayın (c):** FF oldu, push olmadı. Yerel `main` = `HEAD`, `origin/main` = `77b5ded`.
- Başka yayın beklenmediktir. Hangisi olduğu kaydedilir.
- **GitHub (`6 · O2a`):** dört depo HTTP 200, 2026-11-24T07:46:11Z–07:46:15Z. Görünürlük 07:45:44Z–07:45:47Z: `ishtar_cam_modes` ve `ishtar` özel; `android_local_manifests` ve `android_device_xiaomi_ishtar` açık. Bu oturum yeniden ölçer. 404 silinmiş demektir ve yalnız kaydedilir. Silme yok.
- **Audit:** kuyruk aracı hâlâ `READY`, baş `Faz10.1`. Bu bayat metindir. Ledger `:111` `verified`. P0 0, P1 0, P2 6, P3 49. Engel değil.
- **Kararlar (yeniden sorulmaz):** dilim `Faz10.2`–`Faz10.4`. Karar 6 yalnız Index iki satır, zamanı `6 · O3a`. Karar 7 beş kural §9.6'dadır. 41140 kapısında telefon yarısı durur. Kod başka yöneticiye uydurulmaz.
- **Taban:** `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`. IMPL96 probe `1ac46226aff016b5bd1b83c6785851fe29dbe01202edd3f40b1a7a3308243d41`. IMPL96 smoke `dbbf5b4fccc5b2682466e53524b5e93854afdabe39c4b5385612a7c40d60d462`.
- **Sıcak noktalar:** Ontology 455 satır, LF, NUL 2. Comprehension 180 satır, LF. Ledger 663 satır, hepsi CRLF. `:111` `verified`, `IMPL-97`. `:112`–`:115` `planned`.

## 4. Bu oturum: `6 · O2b`

**(a) Açılış.** `git status` temiz; `git log --oneline -8`; `git branch -vv`; uç yukarıdaki gibi; `git rev-list --count HEAD` = 106; `git tag` boş; `git ls-files` = 359. Yayın (a), (b) ya da (c) kaydedilir. Dört depo `gh api` ile ölçülür (`gh` yolu §8).

**(b) Taban.** §7. Sapma beklenmedik durumdur. Audit başının `Faz10.1` kalması sapma değildir. `prose_mentions` artabilir.

**(c) Kontrat.** Plan §9.5'teki `CT6b` listesi. `Faz10.3` ve `Faz10.4` VAL komutları. `H3` ve `H4` görev metinleri İngilizcedir. §9.6'daki beş kural, karar 6, 41140 ve cihaz penceresi durur. `H3` yolları `scripts/agc-trap-clean.sh`, `docs/phase3-preconditions.md`, `docs/agc-12mp-configuration.md`. `sed -i` yok. `.agc` içe aktarma yok. Resim boyutu ve pin girişi yazılmaz. Modül ağacı durur. `H4` F10.4-02..09 ve F10.4-13'tür. Telefon yok. Zip md5'si `O3d` yazmadan `H4` başlamaz. Index bu oturumda değişmez.

**(d) Kapanış.** Beklenmedik durum yoksa sorulmadan: kontrat, §1'de `6 · O2b` `done`, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O3a` için. FF yok. Push yok.

## 5. Kullanıcı kararları

| Karar | Durum | Kayıt |
|---|---|---|
| K7 HyperOS 4 | Modülü uyarla; Faz 7 ve 8 emekli | `DEC-32` |
| K9 50MP HAL | Hayır, şimdilik | `DEC-33` |
| Pencere 6 · O1 | `Faz10.2`–`10.4`, on üç aşama | plan §9.5 |
| Karar 6 | Yalnız Index `:165` ve `:192` | `6 · O3a` |
| Karar 7 | Beş kural §9.6'da. Alt plan durur | `CT6a` |
| 41140 kapısı | Telefon yarısı durur. Kod uydurulmaz | `6 · O3i` `blocked` |
| `-66` | İkinci `DEC-33` yazılmaz | karar 5 |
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
9. Ledger, `Main-Planing.md` ve `Autopsy.md` CRLF. Diğerleri LF. Satır sonu dönüştürülmez. `core.autocrlf` açıktır. Ledger'ı `git -c core.autocrlf=false add` ile ekle.
10. `Kullanim.txt`, `CHANGELOG.md` ve `docs/release-manifest.md` sürüm prosedürü dışında değişmez.

## 7. Doğrulama ve taban

Doğrulayıcı: `C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/scripts/validate_planner_docs.py`

| Kontrol | Taban (`6 · O2a` açılışı, 2026-11-24T07:47Z) |
|---|---|
| `step1`, `step2`, `step3-preflight` `--strict` | Çıkış 0 |
| `--mode all` | Çıkış 0; yalnız `P2:6,P3:49`; `PASS_WITH_WARNINGS`; P0 0, P1 0; 47/47/10 |
| `step3` | Çıkış 0. `--strict` çıkış 1, yalnız `strict_warning` |
| `step4 --strict` | Çıkış 1; `READY`; baş `Faz10.1` (bayat metin, §3) |
| `build-release.py --self-test` | `SELF-TEST: PASS`; sha256 `407fb9be180d96ff0fc6d409d27ad35d4b3de10e0ea3dea8e53a1daee33cb2e0` |
| Kimlik taraması | Açılışta `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=32`. Kapanış sayısı §11'de. |
| IMPL96 iki snapshot | Yukarıdaki sha256'lar |
| Ledger | 663 satır, hepsi CRLF |

Bayraksız `build-release.py` çalıştırılmaz. Kimlik taraması Ek A.5 betiğidir; değer basmaz.

## 8. Tuzaklar

- `gh` PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- Ledger satırı CRLF korunur. Ontology'de 2 NUL vardır. `grep` sessiz kalabilir.
- AGC tercih değeri kopyalanırsa `[value withheld]` yaz. Bu aşama tercih dosyası okumaz.
- `--grep` satır başına bağlanır (`'^Window 6 O2a:'`).
- `Faz10.4` telefon yarısı kapıda durur. `O2b` kapıyı açmaz.
- `O3f`, harfi geç olsa da `O3c`'den önce koşar. Kontrat bu sırayı bozmaz.
- `H4`, `O3d` zip md5'sini yazmadan başlamaz. `O2b` o zip'i derlemez.
- Ontology git'te `-text` sayılır. Ledger indeksi `i/crlf` kalmalı.
- Doğrulayıcının kuyruk başı `Faz10.1` diye kalır. Ledger satırı `verified`. İkisini birden doğru sanma.
- `6+` satırı ve `6 · O3i` ilk `pending` değildir. İlk `pending` `6 · O2b`'dir.

## 9. İlk mesajda ne yapmalı

1. §2'yi oku. Açılış, yayın ve dört depoyu ölç.
2. Ağaç ve taban tutuyorsa `CT6b`'yi yaz ve kapan. Adb yok. Yeni onay yok.
3. Sapma varsa commit yok.
4. FF yok. Push yok.

---
