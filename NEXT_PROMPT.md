# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç. İki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 5 · O3b'nin kapanışında yazıldı. Aşama: **Pencere 5 · O4 - sıcak noktalar ve geçitler** (plan §1 `5 · O4`, §9.2, §9.3). Oturum yalnız `O4`'ü yürütür: `ONT5` → `CMP5` → `LDG5` → `GATE5`. `O5` başlamaz. Cihaz penceresi yok. Özettir; nihai kaynak plan, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir. ROM derleme bırakıldı (`DEC-28`). Pencere 5 yalnız `Faz10.1` dilimidir. `5 · O3b` bitti: salt-okur ölçüm ve notlar yazıldı.

1. **Tek aşama:** plan §1'de `5 · O3b` `done`, ilk `pending` `5 · O4`. Bu oturum `ONT5`, `CMP5`, `LDG5` ve `GATE5`'i yürütür ve kapanır. `O5` (inceleme, FF, push) başlamaz.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir.
3. **Dilim:** yalnız `Faz10.1`. Kontrat (§9.3) yalnız orkestratör değiştirir. Bu aşama kontratı, prob betiğini, notları ve snapshot'ı yeniden yazmaz.
4. **Cihaz:** adb yok. `adb devices` yok. Ortamda `ANDROID_SERIAL` aranmaz. Kurulum, yeniden başlatma ve tercih yazımı yok.
5. **Onay kapısı:** bu aşamada FF, push, AGC tercihine yazma ve depo silme yok. Kapanış ve yerel commit, beklenmedik durum yoksa sorulmadan atılır.
6. **Beklenmedik durum:** açılış §3'e uymaz; snapshot ya da taban sapar; Ontology bayt kuralı tutmaz (NUL, kontrol baytları, satır sayısı); ledger CRLF bozulur ya da değişen satır yalnız ekleme değildir; ajan kendi dosyası dışına yazar. Commit yok. Kullanıcıya sade dilde iki ya da üç seçenek ve önerin. `O3b`'nin kayıt satırları (sürüm, etkinlik adı, `data/app` sayısı) duruş değildir; sıcak noktalara ölçülmüş değerleriyle girer.
7. **Plan dışı düzenleme yok.** Alt plan, Index ve `Main-Planing.md` sorulmadan düzenlenmez.
8. **Sıcak nokta** bu aşamada yalnız orkestratöründür: Ontology, Comprehension, ledger. `snapshots/` yazılmaz.

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe; Ek A, `Planner-docs/` ve görev metinleri İngilizce.

## 1. Döngü

- Her oturum tek aşama. Bu oturum `O4` bitince durur.
- Bağlam omp Ek A.7 ile ölçülür. 300k'dan sonra yeni görev yok; kalan iş `in_progress` yazılır. Grok oturumunda bu sayaç yoktur: iş uzarsa aynı kural uygulanır, bölme beklenmedik durum değildir.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Ontology'de 2 NUL vardır; `grep` orada sessiz kalabilir.

1. Plan §0, §1 (`5 · O4` satırı), §3, §9.2 görev tablosu (`ONT5`, `CMP5`, `LDG5`, `GATE5`), §9.3 sıcak nokta kuralları ve `VAL-101-ONTO`, `VAL-101-COMP`.
2. `docs/hyperos4-adaptation-notes.md` ve `snapshots/20261123-1629__Faz10.1__probe.txt`. Olgu notlardan ve snapshot satırından gelir.
3. PROJECT_LOG §2.6 ve §11'in son girdisi (`2026-11-23: Pencere 5 · O3b`).
4. Ontology madde 3 ve §5 işaret yeri, Comprehension `EV-45`, ledger `:111`–`:115` ve `IMPL-96` satırı. Yerler alıntıyla doğrulanır; bu dosyadaki satır numarası kaymış olabilir.

## 3. Mevcut durum

**Beklenen durum (`5 · O3b` kapanışından sonra):**

- **Git:** dal `integrate/impl-96`, ağaç temiz, 101 commit. Uç `Window 5 O3b: device probe and notes for Faz10.1`. `HEAD~1` `Window 5 O3a: host probe for Faz10.1`. Etiket yok. 359 izlenen dosya.
- **Yayın (a), beklenen:** `origin/main` = yerel `main` = `77b5ded`. `origin/main..HEAD` = 7. `git ls-remote origin` üç ref = `77b5ded`.
- **Yayın (b):** kullanıcı ayrıca push istediyse `main` = `origin/main` = `integrate/impl-96` = `HEAD` ve üç ref = `HEAD`. Başka durum beklenmediktir.
- **GitHub (2026-11-23T15:53:36Z):** dört depo 200. `ishtar_cam_modes` ve `ishtar` özel. `android_local_manifests` ve `android_device_xiaomi_ishtar` açık. Silme kullanıcıda (`DEC-30`). Açılışta yeniden ölç.
- **Audit:** kuyruk READY, baş `Faz10.1`. P0 0, P1 0, P2 6, P3 49. Engel değil.
- **Ölçüm:** snapshot `snapshots/20261123-1629__Faz10.1__probe.txt`, sha256 `bbf29b2286183a477d4b30b5757ed3d63ea0759061425d18d0827049ab6e62ca`. Notlar `docs/hyperos4-adaptation-notes.md`. İkisi de bu aşamada salt okunur.
- **Taban:** `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`. IMPL96 probe `1ac46226aff016b5bd1b83c6785851fe29dbe01202edd3f40b1a7a3308243d41`. IMPL96 smoke `dbbf5b4fccc5b2682466e53524b5e93854afdabe39c4b5385612a7c40d60d462`.
- **Kimlik:** `5 · O3b` açılış taraması PASS (`value_lines=6`, `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=32`). Kapanışta yeniden ölçülür. `prose_mentions` artabilir.

**Ölçülmüş adlar (2026-11-23T16:29:41Z, servis grubu).** Çalışan: `cameraserver`, `vendor.camera-provider`, `vendor.camera-provider-2-7-ext-uvc`. rc'de tanımlı ve çalışmayan: `vendor.camera-provider-2-7-ext`, `virtual_camera`. Sağlayıcı ikili yolu snapshot'ta basıldı ve W3P03 ile aynı: `/odm/bin/hw/vendor.qti.camera.provider-service_64`. Sıra: istemci `cameraserver` HAL'den önce durur; HAL istemciden önce başlar.

**Kayıt, duruş değil.** Yönetici `com.sukisu.ultra` versionCode 41150, versionName `v4.3.0-r2` (2026-11-15'te 41140 / `v4.3.0-r1`). WebUI sınıfı `com.sukisu.ultra/.ui.jeksggvxarxActivity`. `data/app` bağlama sayısı 16 (önce 4). Süreç listesinde ayrıca `com.android.camera` ve `com.xiaomi.vtcamera`. Dosya boyutu ve etiketi, `u:r:ksu:s0`, allowlist sayısı 0, metamodule yok, KSU sayısı 0 tuttu.

## 4. Bu oturum: `5 · O4`

**(a) Açılış**, yazımdan önce: `git status` temiz; `git log --oneline -8`; `git branch -vv`; uç ve `HEAD~1` yukarıdaki gibi; `git rev-list --count HEAD` = 101; `git tag` boş; `git ls-files` = 359. Yayın (a) ya da (b) kaydedilir. Dört depo `gh api` ile ölçülür (`gh` yolu §8).

**(b) Snapshot ve taban** §7. Sapma beklenmedik durumdur. `Main-Planing.md` ve iki IMPL96 dosyası koşudan sonra da aynı sha256'yı taşır. Yeni snapshot ve notlar değişmez.

**(c) `ONT5`**, plan §9.3 aynen. İki `edit`. (1) §7 madde 3 tek satır: AOSPA kara önizleme geçmişi ve `IMPL-13` cümleleri korunur; HyperOS 4 adları 2026-11-23 tarihiyle; iki yarı: istemci HAL'den önce durur, HAL istemciden önce başlar. (2) §5 yeniden başlatma listesinden sonra bir tarihli işaret paragrafı: §5 adım 2, son adım ve §6 kamera çerçevesi maddesi AOSPA geçmişidir, HyperOS 4 seti madde 3'tedir. Bayt kuralı: yalnız bir 2 satırlık ekleme ve bir 1 satırlık değişim; NUL 2; 7 kontrol baytı aynı sırayla; LF; 455 satır. `-22` ve `-99` açık kalır.

**(d) `CMP5`.** `EV-45`'ten hemen sonra dört satır `EV-46`–`EV-49`: hizmet seti, dosya etiketleri, yönetici, mount özeti. Her biri 7 boru. Evidence Type `runtime`. Confidence `confirmed`. Kaynak snapshot yolu, PRB kimliği ve UTC tarih. Çıkarım satır olmaz. `EV-12` ve `ARC-12` bayt-aynı. `difflib`: yalnız bir 4 satırlık ekleme. 180 satır, LF. Yönetici satırı 41150 ve `v4.3.0-r2` değerini taşır. Mount satırı 16 `data/app`, 1 `system/lib64`, 1 `system/priv-app`, KSU sayısı 0.

**(e) `LDG5`.** CRLF korunur. Değişen satır baştan yazılır ve `difflib` ile yalnız ekleme denetlenir. `:111` (`Faz10.1`): kabul 1–10 bu aşamanın sonunda karşılandıysa Status `verified`, değilse `implemented` ve eksik kriter Blocker'da. Run ID `IMPL-97`. Sub-plan Path, Snapshot ID ve Superseded By aynen. 10 boru. `:112`–`:115` Blocker hücresine tarihli ek. §5'te `IMPL-96` satırından hemen sonra `IMPL-97` (7 boru): dilim, VAL kanıtı, snapshot ve not yolu, ikinci `DEC-33` yok, `EV-12` ve `ARC-12` değişmedi. Ledger 663 satır, hepsi CRLF. Satır 1–9 KB.

**(f) `GATE5`.** §3 geçitleri ve §7 tablosu. Alt plan kabul 10: cihaza yazım yok, iki IMPL96 snapshot'ı bayt-aynı. Kimlik taraması PASS. Yeni snapshot ve notlar `--scan-file` ile çıkış 0 kalır.

**(g) Kapanış**, beklenmedik durum yoksa sorulmadan:

- Plan §1: `5 · O4` `done`, commit başlığı ve sonuçla.
- PROJECT_LOG §2.6 aynı satır sayısıyla yeniden; §11'e girdi.
- Bu dosya `5 · O5` için yeniden yazılır, 20 KB altında.
- Yerel commit `Window 5 O4: hot spots and gates for Faz10.1`.
- FF ve push yok.

**Kabul:** Ontology bayt kuralı tuttu; dört Comprehension satırı eklendi; ledger 663 satır ve CRLF; geçitler tabanda; IMPL96 snapshot'ları bayt-aynı; commit yerel.

## 5. Kullanıcı kararları

| Karar | Durum | Kayıt |
|---|---|---|
| K7 HyperOS 4 | Modülü uyarla; Faz 7 ve 8 emekli | `DEC-32` |
| K9 50MP HAL | Hayır, şimdilik | `DEC-33` |
| Dilim | Yalnız `Faz10.1` | plan §9.2 karar 1 |
| Ontology | Yalnız F10.1-06, bayt diff'iyle | karar 2 |
| `-66` | İkinci `DEC-33` yazılmaz | karar 5 |
| `5 · O3b` | Sorusuz kapanış, 2026-11-23 | plan §1 |

## 6. Değişmezler

1. AGC'de 50 MP'yi yeni kanıt olmadan açma (`DEC-14`). Geniş RAW tablosunu daraltma.
2. `pref_camera_picturesize_back_key` doğrudan yazılmaz. `sed -i` yok. `.agc` içe aktarma yok.
3. Kamera yığını yanlış sırada başlatılmaz. `50mp` ile DCG/LN dışlaması kalkmaz. Bu aşama servis başlatmaz.
4. Ölçmeden iddia yok. AOSPA kanıtı HyperOS 4'e genellenmez.
5. Depoya `camera.qcom.so`, `*.apk`, `*.zip`, `*.keystore`, `blobs/*.bin` girmez.
6. Sır, kimlik değeri ve başka cihazın serisi yazılmaz. Allowlist yalnız sayım (0).
7. Geçmiş yeniden yazılmaz. Push yalnız `git push origin main integrate/impl-96`, ayrı onayla. FF yalnız `git fetch . integrate/impl-96:main`, ayrı onayla.
8. Komutlar `py -3` ile. `python` ve `python3` yok.
9. Ledger, `Main-Planing.md` ve `Autopsy.md` CRLF. Diğerleri LF. Satır sonu dönüştürülmez.
10. `Kullanim.txt`, `CHANGELOG.md` ve `docs/release-manifest.md` sürüm prosedürü dışında değişmez.

## 7. Doğrulama ve taban

Doğrulayıcı: `C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/scripts/validate_planner_docs.py`

| Kontrol | Taban (`5 · O3b` açılışı) |
|---|---|
| `step1`, `step2`, `step3-preflight` `--strict` | Çıkış 0 |
| `--mode all` | Çıkış 0; yalnız `P2:6,P3:49`; `PASS_WITH_WARNINGS`; P0 0, P1 0; 47/47/10 |
| `step3` | Çıkış 0. `--strict` çıkış 1, yalnız `strict_warning` |
| `step4 --strict` | Çıkış 1; `READY`; baş `Faz10.1` |
| `build-release.py --self-test` | `SELF-TEST: PASS`; sha256 `407fb9be180d96ff0fc6d409d27ad35d4b3de10e0ea3dea8e53a1daee33cb2e0` |
| Kimlik taraması | `NOT_REDACTED=0`, `LUHN15=0` → PASS. `prose_mentions` artabilir |
| IMPL96 iki snapshot | Yukarıdaki sha256'lar |

Bayraksız `build-release.py` çalıştırılmaz. Kimlik taraması Ek A.5 betiğidir; değer basmaz. `GATE5` bu tabanı `O4` yazımından sonra yeniden ölçer. Ledger satır sayısı 663 olur; bu, tabanın 662 satırından beklenen tek artıştır.

## 8. Tuzaklar

- `gh` PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- Ledger satırı 1–9 KB'tır ve CRLF korunur. İlk `edit`'ten sonra CRLF say.
- Ontology'de 2 NUL vardır. Kontrol baytları `:313`–`:318` civarındadır; eklemeden sonra +2 kayar. Baytlar aynen kalır.
- AGC tercih değeri kopyalanırsa `[value withheld]` yaz. Bu aşama tercih dosyası okumaz.
- `--grep` satır başına bağlanır (`'^Window 5 O3b:'`).
- `Faz10.4` sürüm 41140'tan farkta durur. Bu duruş `O4`'ün değildir; Comprehension ve ledger ölçülmüş 41150'yi yazar.

## 9. İlk mesajda ne yapmalı

1. §2'yi oku. Açılış, yayın ve dört depoyu ölç.
2. Snapshot ve taban tutuyorsa `ONT5`'ten başla. Yeni soru yok. Adb yok.
3. Bayt kuralları tutmazsa dur, commit atma, kullanıcıya sor.
4. Üç sıcak nokta ve `GATE5` bitince §4 (g) kapanış, sorulmadan.

---
