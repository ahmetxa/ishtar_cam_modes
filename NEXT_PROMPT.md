# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç. İki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 5 · O4'ün kapanışında yazıldı. Aşama: **Pencere 5 · O5 - son inceleme ve kapanış** (plan §1 `5 · O5`, §9.2). Oturum yalnız `O5`'i yürütür: `REV-6` ∥ `SEC-E` → `FIX5` → `GATE5` → `C5` → FF (onay) → `RID` → push (onay) → `LSR`, `DEL5`. Pencere 6 başlamaz. Cihaz penceresi yok. Özettir; nihai kaynak plan, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir. ROM derleme bırakıldı (`DEC-28`). Pencere 5 yalnız `Faz10.1` dilimidir. `5 · O4` bitti: sıcak noktalar yazıldı, geçitler tabanda.

1. **Tek aşama:** plan §1'de `5 · O4` `done`, ilk `pending` `5 · O5`. Bu oturum inceleme, düzeltme, geçit, kapanış ve onaylı yayını yürütür. Pencere 6 başlamaz.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir.
3. **Dilim:** yalnız `Faz10.1`. Kontrat (§9.3) yalnız orkestratör değiştirir.
4. **Cihaz:** adb yok. `adb devices` yok. Ortamda `ANDROID_SERIAL` aranmaz. Kurulum, yeniden başlatma ve tercih yazımı yok.
5. **Onay kapısı:** FF ve push ayrı ayrı sorulur. İkisi de evet/hayır. AGC tercihine yazma ve depo silme yok. `C5`, beklenmedik durum yoksa sorulmadan atılır.
6. **Beklenmedik durum:** açılış §3'e uymaz; geçit tabandan sapar; P0 ya da P1 bulgusu; düzeltme kapsamı, bir kararı ya da git geçmişini değiştirir; ajan kendi dosyası dışına yazar. `C5` yok, FF yok, push yok. Kullanıcıya sade dilde iki ya da üç seçenek ve önerin.
7. **Plan dışı düzenleme yok.** Alt plan, Index, Audit ve `Main-Planing.md` sorulmadan düzenlenmez. Audit §12 hâlâ `:111` için `planned` der ve kuyruk başını `Faz10.1` sayar. Ledger `:111` `verified`. Bu bilinen fark yazma kümesinin sonucudur. `FIX5` Audit'i sormadan değiştirmez.
8. **İnceleme** dosya yazmaz. Doğrulayıcı, test ve adb çalıştırmaz. `FIX5` orkestratöründür.

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe; Ek A, `Planner-docs/` ve görev metinleri İngilizce.

## 1. Döngü

- Her oturum tek aşama. Bu oturum `O5` bitince durur. FF ya da push hayırsa o adım durur. `DEL5` yine ölçer. Silme yok.
- Bağlam omp Ek A.7 ile ölçülür. 300k'dan sonra yeni görev yok; kalan iş `in_progress` yazılır. Grok oturumunda bu sayaç yoktur: iş uzarsa aynı kural uygulanır, bölme beklenmedik durum değildir.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Ontology'de 2 NUL vardır; `grep` orada sessiz kalabilir.

1. Plan §0, §1 (`5 · O5` satırı), §3, §9.2 görev tablosu (`REV-6`, `SEC-E`, `FIX5`, `C5`, `FF`, `RID`, `PUSH`, `LSR`, `DEL5`).
2. Bu pencerenin diff'i: `git diff --stat 77b5ded..HEAD` ve gerektikçe `git diff 77b5ded..HEAD -- <dosya>`.
3. PROJECT_LOG §2.6 ve §11'in son girdisi (`2026-11-23: Pencere 5 · O4`).
4. Sıcak nokta yerleri, alıntıyla: Ontology madde 3, Comprehension `EV-46`, ledger `:111` ve `IMPL-97`.

## 3. Mevcut durum

**Beklenen durum (`5 · O4` kapanışından sonra):**

- **Git:** dal `integrate/impl-96`, ağaç temiz, 102 commit. Uç konusu `Window 5 O4: hot spots and gates for Faz10.1` (`git log -1 --format=%s --grep '^Window 5 O4:'`). `HEAD~1` konusu `Window 5 O3b: device probe and notes for Faz10.1`. Etiket yok. 359 izlenen dosya.
- **Yayın (a), beklenen:** `origin/main` = yerel `main` = `77b5ded`. `origin/main..HEAD` = 8. `git ls-remote origin` üç ref = `77b5ded`.
- **Yayın (b):** kullanıcı ayrıca push istediyse `main` = `origin/main` = `integrate/impl-96` = `HEAD` ve üç ref = `HEAD`. Başka durum beklenmediktir.
- **GitHub (2026-11-23T17:04:19Z):** dört depo 200. `ishtar_cam_modes` ve `ishtar` özel. `android_local_manifests` ve `android_device_xiaomi_ishtar` açık. Silme kullanıcıda (`DEC-30`). `DEL5` yeniden ölçer.
- **Audit:** kuyruk READY, baş `Faz10.1`. P0 0, P1 0, P2 6, P3 49. Engel değil. §12 metni ledger `:111`'i hâlâ `planned` sayar.
- **Ölçüm:** snapshot `snapshots/20261123-1629__Faz10.1__probe.txt`, sha256 `bbf29b2286183a477d4b30b5757ed3d63ea0759061425d18d0827049ab6e62ca`. Notlar `docs/hyperos4-adaptation-notes.md`, sha256 `f2f62861a6534265136b2d60556122d4759c646d9d2b59bb5a848f9e28c2c435`. İkisi de salt okunur, inceleme düzeltmesi gerekmedikçe.
- **Taban:** `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`. IMPL96 probe `1ac46226aff016b5bd1b83c6785851fe29dbe01202edd3f40b1a7a3308243d41`. IMPL96 smoke `dbbf5b4fccc5b2682466e53524b5e93854afdabe39c4b5385612a7c40d60d462`.
- **Sıcak nokta sayıları:** Ontology 455 satır, LF, NUL 2. Comprehension 180 satır, LF. Ledger 663 satır, hepsi CRLF. Bu sayılar `O4`'ün beklenen sonucudur. Yeni artma sapmadır.
- **Kimlik:** `O4` kapanış taraması PASS (`value_lines=6`, `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=32`, commit öncesi). `RID` FF'den sonra, push'tan önce yeniden koşar. `prose_mentions` artabilir.

**Pencere 5'in yerel commit'leri** (`origin/main..HEAD`, eskiden yeniye): `O0`, `O0 follow-up`, `O1`, `O2`, `O2 follow-up`, `O3a`, `O3b`, `O4`. Konu satırları `^Window 5 ` ile aranır.

**Ölçülmüş adlar (kayıt).** Çalışan servisler: `cameraserver`, `vendor.camera-provider`, `vendor.camera-provider-2-7-ext-uvc`. rc'de duran: `vendor.camera-provider-2-7-ext`, `virtual_camera`. Yönetici `com.sukisu.ultra` 41150 / `v4.3.0-r2`. WebUI `com.sukisu.ultra/.ui.jeksggvxarxActivity`. Mount: 16 `data/app`, 1 `system/lib64`, 1 `system/priv-app`, KSU 0. Allowlist sayısı 0. `Faz10.4`'ün 41140 duruşu bu pencerenin işi değil.

## 4. Bu oturum: `5 · O5`

**(a) Açılış.** `git status` temiz; `git log --oneline -8`; `git branch -vv`; uç ve `HEAD~1` yukarıdaki gibi; `git rev-list --count HEAD` = 102; `git tag` boş; `git ls-files` = 359. Yayın (a) ya da (b) kaydedilir. Dört depo `gh api` ile ölçülür (`gh` yolu §8).

**(b) `REV-6` ve `SEC-E` paralel.** İkisi de salt okur. Girdi `77b5ded..HEAD`. `REV-6` doğruluk, kontrata uyum ve eksik. `SEC-E` sır, kimlik değeri ve başka cihazın serisi. Dönüş: P0, P1, P2, P3 sayıları ve maddeler. Dosya yazılmaz. Doğrulayıcı ve adb yok. Değer basılmaz.

**(c) `FIX5`.** P0 ya da P1 varsa dur, commit atma, kullanıcıya sor. P2 ve P3, yazma kümesinin içindeyse orkestratör düzeltir. Alt plan, Index, Audit, `Main-Planing.md` ya da geçmiş gerekiyorsa sor. Şunlar durur: ikinci `DEC-33`; `-22` ve `-99`; `EV-12` ve `ARC-12` baytları; Ontology NUL'u ve 7 kontrol baytı; iki IMPL96 snapshot; tercih değeri.

**(d) `GATE5` yeniden.** §7 tablosu. Düzeltme kapıları değiştirirse bu beklenmedik durumdur: `C5` yok.

**(e) `C5`.** Yerel commit konusu tam olarak `Window 5 O5: final review and closing for Faz10.1`. FF ve push bu commit'ten sonra, ayrı onayla.

**(f) FF, sorulur.** Komut: `git fetch . integrate/impl-96:main`. Hayırsa push da yok.

**(g) `RID`.** FF olduysa Ek A.5, push'tan hemen önce. PASS değilse push yok.

**(h) Push, sorulur.** Komut: `git push origin main integrate/impl-96`. `--all` ve `--mirror` yok.

**(i) `LSR` ve `DEL5`.** `git ls-remote origin` üç ref'i yerel `main` ve `integrate/impl-96` ile karşılaştır. Dört depoyu ölç. Silme yok. 404 silinmiş demektir ve yalnız kaydedilir.

**Kabul:** inceleme kapandı; geçitler tabanda; `C5` yerel; FF ve push yalnız alınan onay kadar; `ls-remote` kaydı var; depolar ölçüldü, silinmedi.

## 5. Kullanıcı kararları

| Karar | Durum | Kayıt |
|---|---|---|
| K7 HyperOS 4 | Modülü uyarla; Faz 7 ve 8 emekli | `DEC-32` |
| K9 50MP HAL | Hayır, şimdilik | `DEC-33` |
| Dilim | Yalnız `Faz10.1` | plan §9.2 karar 1 |
| Ontology | Yalnız F10.1-06, bayt diff'iyle | karar 2 |
| `-66` | İkinci `DEC-33` yazılmaz | karar 5 |
| `5 · O4` | Sorusuz kapanış, 2026-11-23 | plan §1 |
| FF ve push | Yalnız `5 · O5`, ayrı onay | plan §9.2 |

## 6. Değişmezler

1. AGC'de 50 MP'yi yeni kanıt olmadan açma (`DEC-14`). Geniş RAW tablosunu daraltma.
2. `pref_camera_picturesize_back_key` doğrudan yazılmaz. `sed -i` yok. `.agc` içe aktarma yok.
3. Kamera yığını yanlış sırada başlatılmaz. `50mp` ile DCG/LN dışlaması kalkmaz. Bu aşama servis başlatmaz.
4. Ölçmeden iddia yok. AOSPA kanıtı HyperOS 4'e genellenmez.
5. Depoya `camera.qcom.so`, `*.apk`, `*.zip`, `*.keystore`, `blobs/*.bin` girmez.
6. Sır, kimlik değeri ve başka cihazın serisi yazılmaz. Allowlist yalnız sayım (0).
7. Geçmiş yeniden yazılmaz. Push yalnız `git push origin main integrate/impl-96`, ayrı onayla. FF yalnız `git fetch . integrate/impl-96:main`, ayrı onayla.
8. Komutlar `py -3` ile. `python` ve `python3` yok.
9. Ledger, `Main-Planing.md` ve `Autopsy.md` CRLF. Diğerleri LF. Satır sonu dönüştürülmez. `core.autocrlf` açıktır. Ledger'ı `git -c core.autocrlf=false add` ile ekle.
10. `Kullanim.txt`, `CHANGELOG.md` ve `docs/release-manifest.md` sürüm prosedürü dışında değişmez.

## 7. Doğrulama ve taban

Doğrulayıcı: `C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/scripts/validate_planner_docs.py`

| Kontrol | Taban (`5 · O4` kapanışı) |
|---|---|
| `step1`, `step2`, `step3-preflight` `--strict` | Çıkış 0 |
| `--mode all` | Çıkış 0; yalnız `P2:6,P3:49`; `PASS_WITH_WARNINGS`; P0 0, P1 0; 47/47/10 |
| `step3` | Çıkış 0. `--strict` çıkış 1, yalnız `strict_warning` |
| `step4 --strict` | Çıkış 1; `READY`; baş `Faz10.1` |
| `build-release.py --self-test` | `SELF-TEST: PASS`; sha256 `407fb9be180d96ff0fc6d409d27ad35d4b3de10e0ea3dea8e53a1daee33cb2e0` |
| Kimlik taraması | `NOT_REDACTED=0`, `LUHN15=0` → PASS. `prose_mentions` artabilir |
| IMPL96 iki snapshot | Yukarıdaki sha256'lar |
| Ledger | 663 satır, hepsi CRLF |

Bayraksız `build-release.py` çalıştırılmaz. Kimlik taraması Ek A.5 betiğidir; değer basmaz.

## 8. Tuzaklar

- `gh` PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- Ledger satırı CRLF korunur. Ontology'de 2 NUL vardır. `grep` sessiz kalabilir.
- AGC tercih değeri kopyalanırsa `[value withheld]` yaz. Bu aşama tercih dosyası okumaz.
- `--grep` satır başına bağlanır (`'^Window 5 O4:'`).
- `Faz10.4` sürüm 41140'tan farkta durur. Bu duruş `O5`'in değildir. Ölçülen değer 41150 / `v4.3.0-r2`.
- Ontology git'te `-text` sayılır. Ledger indeksi `i/crlf` kalmalı.

## 9. İlk mesajda ne yapmalı

1. §2'yi oku. Açılış, yayın ve dört depoyu ölç.
2. Ağaç ve taban tutuyorsa `REV-6` ile `SEC-E`'yi başlat. Yeni soru yok. Adb yok.
3. P0, P1 ya da geçit sapması varsa dur. Commit atma. Kullanıcıya sor.
4. Düzeltme ve `GATE5` bitince `C5`. Sonra FF'yi sor, sonra `RID`, sonra push'u sor, sonra `LSR` ve `DEL5`.

---
