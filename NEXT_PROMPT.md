# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç. İki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 5 · O5'in kapanışında yazıldı. Aşama: **Pencere 6 · O0 - sonraki dilimlerin keşfi** (plan §1 `6+`, §9.2 karar 1). Bu oturum yalnız keşif yürütür. `Faz10.2` uygulanmaz. Cihaz penceresi yok. Özettir; nihai kaynak plan, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir. ROM derleme bırakıldı (`DEC-28`). Pencere 5 bitti: yalnız `Faz10.1`, ledger `IMPL-97`, `:111` `verified`.

1. **Tek aşama:** plan §1'de `5 · O5` `done`, ilk `pending` `6+`. Bu oturum Pencere 6 · `O0`'dır. `O1` açılışta birleşim onayı yoksa başlamaz. Uygulama, sıcak nokta ve cihaz yok.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir.
3. **Dilim:** Pencere 6, `Faz10.2`–`Faz10.4`'ü `Faz10.1` notlarıyla birlikte planlar (§9.2 karar 1, 6, 7). `Faz10.5` en son. Seçimi `O1` kullanıcı onayına bırakır. `O0` envanter yazar, alt plan yazmaz.
4. **Cihaz:** adb yok. `adb devices` yok. Ortamda `ANDROID_SERIAL` aranmaz. Kurulum, yeniden başlatma ve tercih yazımı yok.
5. **Onay kapısı:** `O0`+`O1` birleşimi açılışta sorulur, evet/hayır. Öneri hayır: `O0` ayrı kapansın. FF ve push bu oturumun işi değil. Depo silme yok.
6. **Beklenmedik durum:** açılış §3'e uymaz; geçit tabandan sapar; P0 ya da P1; ajan kendi dosyası dışına yazar. Commit yok. Kullanıcıya sade dilde iki ya da üç seçenek ve önerin. Bilinen Audit farkı (§3) sapma değildir.
7. **Plan dışı düzenleme yok.** Alt plan, Index, Audit ve `Main-Planing.md` sorulmadan düzenlenmez. Audit §12 hâlâ `:111` için `planned` der. Ledger `:111` `verified`. `O0` bu farkı kaydeder, Audit'i değiştirmez.
8. **Keşif** dosyayı yalnız envanter, §1 satırları, PROJECT_LOG ve bu devir için yazar. Doğrulayıcı taban ölçümünde çalışır. Adb çalışmaz.

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe; Ek A, `Planner-docs/` ve görev metinleri İngilizce.

## 1. Döngü

- Bu oturum `O0` bitince durur. `O1` yalnız açılıştaki evet ile başlar ve bağlam 300k'yı geçerse bölünür.
- Bağlam omp Ek A.7 ile ölçülür. 300k'dan sonra yeni görev yok. Grok oturumunda bu sayaç yoktur: iş uzarsa aynı kural uygulanır.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Ontology'de 2 NUL vardır; `grep` orada sessiz kalabilir.

1. Plan §0, §1 (`6+` satırı), §3, §9.2 kararlar 1, 6 ve 7.
2. PROJECT_LOG §2.6 ve §11'in son girdisi (`2026-11-23: Pencere 5 · O5`).
3. `docs/hyperos4-adaptation-notes.md` başlıkları ve `Comparison with 2026-11-15`.
4. Ledger `:111`–`:115` (CRLF). Index'te `Faz10.2`–`Faz10.4` satırları.
5. Audit §12'de yalnız `Faz10` satırları. Metin `:111`'i `planned` sayar; ledger `verified`.

## 3. Mevcut durum

**Beklenen durum (`5 · O5` kapanışından sonra):**

- **Git:** dal `integrate/impl-96`, ağaç temiz, 103 commit. Uç konusu `Window 5 O5: final review and closing for Faz10.1` (`git log -1 --format=%s --grep '^Window 5 O5:'`). Etiket yok. 359 izlenen dosya.
- **Yayın (a), push edilmedi:** `origin/main` = yerel `main` = `77b5ded`. `origin/main..HEAD` = 9. `git ls-remote origin` üç ref = `77b5ded`.
- **Yayın (b), push edildi:** `main` = `origin/main` = `integrate/impl-96` = `HEAD`. Üç ref = `HEAD`. `origin/main..HEAD` = 0.
- **Yayın (c):** FF oldu, push olmadı. Yerel `main` = `HEAD`, `origin/main` = `77b5ded`.
- Başka yayın beklenmediktir. Hangisi olduğu kaydedilir.
- **GitHub (açılış ölçümü 2026-11-23T20:56:41Z–20:56:44Z):** dört depo 200. `ishtar_cam_modes` ve `ishtar` özel. `android_local_manifests` ve `android_device_xiaomi_ishtar` açık. `DEL5` FF yanıtından sonra yeniden ölçer; sonucu §11'de yoksa bu oturum ölçer. 404 silinmiş demektir ve yalnız kaydedilir. Silme yok.
- **Audit:** kuyruk aracı hâlâ `READY`, baş `Faz10.1`. Bu bayat metindir. Ledger `:111` `verified`. Sonraki iş `Faz10.2`'dir. P0 0, P1 0, P2 6, P3 49. Engel değil.
- **Notlar:** `docs/hyperos4-adaptation-notes.md`. Ölçüm 2026-11-23. Yönetici `com.sukisu.ultra` 41150 / `v4.3.0-r2`. WebUI `com.sukisu.ultra/.ui.jeksggvxarxActivity`. Hizmetler 2026-11-15 ile aynı. Mount 16 `data/app`, 1 `system/lib64`, 1 `system/priv-app`, KSU 0. `Faz10.4` 41140 farkında durur. Bu duruş `O0`'ın işi değil.
- **Snapshot:** `snapshots/20261123-1629__Faz10.1__probe.txt`. İki IMPL96 snapshot'ı durur.
- **Taban:** `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`. IMPL96 probe `1ac46226aff016b5bd1b83c6785851fe29dbe01202edd3f40b1a7a3308243d41`. IMPL96 smoke `dbbf5b4fccc5b2682466e53524b5e93854afdabe39c4b5385612a7c40d60d462`.
- **Sıcak noktalar:** Ontology 455 satır, LF, NUL 2. Comprehension 180 satır, LF. Ledger 663 satır, hepsi CRLF. `:111` `verified`, `IMPL-97`.

## 4. Bu oturum: `6 · O0`

**(a) Açılış.** `git status` temiz; `git log --oneline -8`; `git branch -vv`; uç yukarıdaki gibi; `git rev-list --count HEAD` = 103; `git tag` boş; `git ls-files` = 359. Yayın (a), (b) ya da (c) kaydedilir. Dört depo `gh api` ile ölçülür (`gh` yolu §8).

**(b) Birleşim sorusu.** `O0` yalnız mı, `O0`+`O1` birlikte mi. Öneri: yalnız `O0`.

**(c) Taban.** §7. Sapma beklenmedik durumdur. Audit başının `Faz10.1` kalması sapma değildir.

**(d) Keşif.** Salt okur. Notlar, ledger `:111`–`:115`, Index sırası, `Faz10.2`–`Faz10.4` kabulleri ve cihaz adımları. Envanter planın Pencere 6 bölümüne yazılır. Uygulama yok.

**(e) Kapanış.** Beklenmedik durum yoksa sorulmadan: §1'de `6` ve `6 · O0` satırları, PROJECT_LOG §2.6 ve §11, bu dosya `6 · O1` için. Commit konusu Pencere 6 keşfini adlandırır. FF ve push yok.

## 5. Kullanıcı kararları

| Karar | Durum | Kayıt |
|---|---|---|
| K7 HyperOS 4 | Modülü uyarla; Faz 7 ve 8 emekli | `DEC-32` |
| K9 50MP HAL | Hayır, şimdilik | `DEC-33` |
| Pencere 5 | Yalnız `Faz10.1`, kapandı | plan §9.2 karar 1 |
| Pencere 6 | `Faz10.2`–`10.4`, notlarla, `O1`'de | karar 1, 6, 7 |
| `-66` | İkinci `DEC-33` yazılmaz | karar 5 |
| FF ve push | Yalnız `5 · O5`'te soruldu | plan §9.2 |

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

| Kontrol | Taban (`5 · O5` kapanışı) |
|---|---|
| `step1`, `step2`, `step3-preflight` `--strict` | Çıkış 0 |
| `--mode all` | Çıkış 0; yalnız `P2:6,P3:49`; `PASS_WITH_WARNINGS`; P0 0, P1 0; 47/47/10 |
| `step3` | Çıkış 0. `--strict` çıkış 1, yalnız `strict_warning` |
| `step4 --strict` | Çıkış 1; `READY`; baş `Faz10.1` (bayat metin, §3) |
| `build-release.py --self-test` | `SELF-TEST: PASS`; sha256 `407fb9be180d96ff0fc6d409d27ad35d4b3de10e0ea3dea8e53a1daee33cb2e0` |
| Kimlik taraması | `NOT_REDACTED=0`, `LUHN15=0` → PASS. `prose_mentions` artabilir |
| IMPL96 iki snapshot | Yukarıdaki sha256'lar |
| Ledger | 663 satır, hepsi CRLF |

Bayraksız `build-release.py` çalıştırılmaz. Kimlik taraması Ek A.5 betiğidir; değer basmaz.

## 8. Tuzaklar

- `gh` PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- Ledger satırı CRLF korunur. Ontology'de 2 NUL vardır. `grep` sessiz kalabilir.
- AGC tercih değeri kopyalanırsa `[value withheld]` yaz. Bu aşama tercih dosyası okumaz.
- `--grep` satır başına bağlanır (`'^Window 5 O5:'`).
- `Faz10.4` sürüm 41140'tan farkta durur. Ölçülen değer 41150 / `v4.3.0-r2`.
- Ontology git'te `-text` sayılır. Ledger indeksi `i/crlf` kalmalı.
- Doğrulayıcının kuyruk başı `Faz10.1` diye kalır. Ledger satırı `verified`. İkisini birden doğru sanma.

## 9. İlk mesajda ne yapmalı

1. §2'yi oku. Açılış, yayın ve dört depoyu ölç.
2. Ağaç ve taban tutuyorsa birleşim sorusunu sor. Adb yok.
3. Yanıt hayırsa yalnız `O0`. Evetse `O1` de yürür ve 300k'da bölünür.
4. Keşif bitince kapanış. FF yok. Push yok.

---
