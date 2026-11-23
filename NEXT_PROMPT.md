# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç. İki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 6 · O0'ın kapanışında yazıldı. Aşama: **Pencere 6 · O1 - plan** (plan §1, ilk `pending`). Bu oturum planı yazar ve kullanıcı onayını bekler. `Faz10.2` uygulanmaz. Cihaz penceresi yok. Özettir; nihai kaynak plan §9.4, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir. ROM derleme bırakıldı (`DEC-28`). Pencere 6 · O0 bitti: keşif envanteri plan §9.4. Ledger `:111` `verified`, `IMPL-97`.

1. **Tek aşama:** §1'de `6` `in_progress`, `6 · O0` `done`, ilk `pending` `6 · O1`. `6+` kalan kuyruktur; bu oturum onu yürütmez. Uygulama, sıcak nokta ve cihaz yok.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir.
3. **Dilim:** `O1`, `Faz10.2`–`Faz10.4`'ü notlarla birlikte planlar (§9.2 karar 1, 6, 7; envanter `W6F16`). `Faz10.5` en son. Seçim kullanıcı onayındadır.
4. **Cihaz:** adb yok. `adb devices` yok. Ortamda `ANDROID_SERIAL` aranmaz. Kurulum, yeniden başlatma ve tercih yazımı yok.
5. **Onay kapısı:** plan tablosu gösterilir ve onay sorulur. Onaysız kapanış yok. Onaysız Index, alt plan ve Audit yazımı yok. FF ve push bu oturumun işi değil.
6. **Beklenmedik durum:** açılış §3'e uymaz; geçit tabandan sapar; P0 ya da P1; ajan kendi dosyası dışına yazar. Commit yok. Kullanıcıya sade dilde iki ya da üç seçenek ve önerin. Bilinen Audit farkı (§3) sapma değildir.
7. **Plan dışı düzenleme yok.** Onaydan önce alt plan, Index, Audit ve `Main-Planing.md` yazılmaz. Audit §12 hâlâ `:111` için `planned` der. Ledger `:111` `verified`.
8. **Plan,** onaydan sonra planın Pencere 6 bölümüne, §1 satırlarına, PROJECT_LOG'a ve sıradaki devire yazılır. Ledger'a IMPL satırı yazılmaz.

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe; Ek A, `Planner-docs/` ve görev metinleri İngilizce.

## 1. Döngü

- Bu oturum `O1` bitince durur. Onay yoksa plan `done` olmaz: §1'de `6 · O1` `in_progress` kalır ve bu dosya aynı aşamanın devamı için yazılır (§0 adım 7).
- Bağlam omp Ek A.7 ile ölçülür. 300k'dan sonra yeni görev yok. Grok oturumunda bu sayaç yoktur: iş uzarsa aynı kural uygulanır.
- `O2` bu oturumda başlamaz.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Ontology'de 2 NUL vardır; `grep` orada sessiz kalabilir.

1. Plan §0, §1 (`6 · O1` satırı), §3, §9.2 kararlar 1, 6 ve 7, §9.4 (`W6F01`–`W6F16`).
2. PROJECT_LOG §2.6 ve §11'in son girdisi (`2026-11-24: Pencere 6 · O0`).
3. `docs/hyperos4-adaptation-notes.md` başlıkları ve `Comparison with 2026-11-15`.
4. Ledger `:111`–`:115` yalnız durum hücreleri. Index `:165`, `:192`, `:287`.

## 3. Mevcut durum

**Beklenen durum (`6 · O0` kapanışından sonra):**

- **Git:** dal `integrate/impl-96`, ağaç temiz, 104 commit. Uç konusu `Window 6 O0: discovery for the next Step 4 slices` (`git log -1 --format=%s --grep '^Window 6 O0:'`). Etiket yok. 359 izlenen dosya.
- **Yayın (a), push edilmedi:** `origin/main` = yerel `main` = `77b5ded`. `origin/main..HEAD` = 10. `git ls-remote origin` üç ref = `77b5ded`. `6 · O0` bunu ölçtü.
- **Yayın (b), push edildi:** `main` = `origin/main` = `integrate/impl-96` = `HEAD`. Üç ref = `HEAD`. `origin/main..HEAD` = 0.
- **Yayın (c):** FF oldu, push olmadı. Yerel `main` = `HEAD`, `origin/main` = `77b5ded`.
- Başka yayın beklenmediktir. Hangisi olduğu kaydedilir.
- **GitHub (`6 · O0`):** dört depo 2026-11-23T21:31:47Z–21:31:51Z'de 200. Görünürlük 21:34:30Z–21:34:32Z: `ishtar_cam_modes` ve `ishtar` özel; `android_local_manifests` ve `android_device_xiaomi_ishtar` açık. Bu oturum yeniden ölçer. 404 silinmiş demektir ve yalnız kaydedilir. Silme yok.
- **Audit:** kuyruk aracı hâlâ `READY`, baş `Faz10.1`. Bu bayat metindir. Ledger `:111` `verified`. Sonraki işin planı `Faz10.2`–`Faz10.4`'tür. P0 0, P1 0, P2 6, P3 49. Engel değil.
- **Notlar:** `docs/hyperos4-adaptation-notes.md`. Karşılaştırma 26 madde, 18 uyum, 8 fark (`W6F07`). F10.2-01'in üç koşulu 2026-11-15 ile aynıdır (`W6F08`). F10.4-01, 41150 / `v4.3.0-r2` ölçümüyle alt planın 41140 kapısında durur (`W6F10`). `O0` bu duruşu çözmedi.
- **Snapshot:** `snapshots/20261123-1629__Faz10.1__probe.txt` sha256 `bbf29b2286183a477d4b30b5757ed3d63ea0759061425d18d0827049ab6e62ca`. İki IMPL96 snapshot'ı durur.
- **Taban:** `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`. IMPL96 probe `1ac46226aff016b5bd1b83c6785851fe29dbe01202edd3f40b1a7a3308243d41`. IMPL96 smoke `dbbf5b4fccc5b2682466e53524b5e93854afdabe39c4b5385612a7c40d60d462`.
- **Sıcak noktalar:** Ontology 455 satır, LF, NUL 2. Comprehension 180 satır, LF. Ledger 663 satır, hepsi CRLF. `:111` `verified`, `IMPL-97`. `:112`–`:115` `planned`.

## 4. Bu oturum: `6 · O1`

**(a) Açılış.** `git status` temiz; `git log --oneline -8`; `git branch -vv`; uç yukarıdaki gibi; `git rev-list --count HEAD` = 104; `git tag` boş; `git ls-files` = 359. Yayın (a), (b) ya da (c) kaydedilir. Dört depo `gh api` ile ölçülür (`gh` yolu §8).

**(b) Taban.** §7. Sapma beklenmedik durumdur. Audit başının `Faz10.1` kalması sapma değildir. `prose_mentions` artabilir.

**(c) Plan.** §9.4'ten dilim, aşama tablosu ve tahmin. Karar 6 ve 7 tabloda açık seçenek olur. 41140 kapısı için kullanıcıya iki ya da üç seçenek sorulur. Öneri: telefon yarısı alt plandaki kapıda durur; kod başka yöneticiye uydurulmaz. `Faz10.5` bu dilime girmez.

**(d) Onay.** Tablo onaylanmadan Index, alt plan ve Audit yazılmaz. Onay, plan metninin ve §1 satırlarının yazılması içindir. Uygulama onayı değildir.

**(e) Kapanış.** Onay varsa, beklenmedik durum yoksa sorulmadan: plan bölümü, §1'de `6 · O1` `done` ve planın eklediği aşama satırları, PROJECT_LOG §2.6 ve §11, bu dosya sıradaki aşama için. Commit konusu Pencere 6 planını adlandırır. FF ve push yok.

## 5. Kullanıcı kararları

| Karar | Durum | Kayıt |
|---|---|---|
| K7 HyperOS 4 | Modülü uyarla; Faz 7 ve 8 emekli | `DEC-32` |
| K9 50MP HAL | Hayır, şimdilik | `DEC-33` |
| Pencere 5 | Yalnız `Faz10.1`, kapandı | plan §9.2 karar 1 |
| Pencere 6 · O0 | Keşif kapandı; birleşim hayır | plan §9.4 |
| Pencere 6 · O1 | `Faz10.2`–`10.4` planı, onayla | karar 1, 6, 7 |
| 41140 kapısı | Ölçüm 41150 / `v4.3.0-r2`; karar yok | `W6F10` |
| `-66` | İkinci `DEC-33` yazılmaz | karar 5 |
| FF ve push | `5 · O5`'te soruldu; ikisi de olmadı | yayın (a) |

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

| Kontrol | Taban (`6 · O0` açılışı, 2026-11-23T21:35Z) |
|---|---|
| `step1`, `step2`, `step3-preflight` `--strict` | Çıkış 0 |
| `--mode all` | Çıkış 0; yalnız `P2:6,P3:49`; `PASS_WITH_WARNINGS`; P0 0, P1 0; 47/47/10 |
| `step3` | Çıkış 0. `--strict` çıkış 1, yalnız `strict_warning` |
| `step4 --strict` | Çıkış 1; `READY`; baş `Faz10.1` (bayat metin, §3) |
| `build-release.py --self-test` | `SELF-TEST: PASS`; sha256 `407fb9be180d96ff0fc6d409d27ad35d4b3de10e0ea3dea8e53a1daee33cb2e0` |
| Kimlik taraması | `6 · O0` açılışında `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=32`. Kapanış sayısı §11'de. |
| IMPL96 iki snapshot | Yukarıdaki sha256'lar |
| Ledger | 663 satır, hepsi CRLF |

Bayraksız `build-release.py` çalıştırılmaz. Kimlik taraması Ek A.5 betiğidir; değer basmaz.

## 8. Tuzaklar

- `gh` PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- Ledger satırı CRLF korunur. Ontology'de 2 NUL vardır. `grep` sessiz kalabilir.
- AGC tercih değeri kopyalanırsa `[value withheld]` yaz. Bu aşama tercih dosyası okumaz.
- `--grep` satır başına bağlanır (`'^Window 6 O0:'`).
- `Faz10.4` sürüm 41140'tan farkta durur. Ölçülen değer 41150 / `v4.3.0-r2`. `O1` bunu sorar, kendisi seçmez.
- Ontology git'te `-text` sayılır. Ledger indeksi `i/crlf` kalmalı.
- Doğrulayıcının kuyruk başı `Faz10.1` diye kalır. Ledger satırı `verified`. İkisini birden doğru sanma.
- `6+` satırı ilk `pending` değildir. İlk `pending` `6 · O1`'dir.

## 9. İlk mesajda ne yapmalı

1. §2'yi oku. Açılış, yayın ve dört depoyu ölç.
2. Ağaç ve taban tutuyorsa planı yaz ve onay sor. Adb yok.
3. Onay yoksa uygulama yok, `done` yok.
4. Onay varsa kapanış. FF yok. Push yok.

---
