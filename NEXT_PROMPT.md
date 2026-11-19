# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç, omp'u buradan başlat, iki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 5 · O0'ın kapanışında yazıldı. Aşama: **Pencere 5 · O1 - İlk Step 4 diliminin planı** (plan §1 `5 · O1`, §9, §9.1). Oturum yalnız `O1`'i yürütür, plan "onay"ında durur, sonra kapanır; `O2` ve sonrası başlamaz. Kullanıcının orkestrasyon şablonundaki 2-5. fazlar `O2`-`O5`'e karşılık gelir (sonraki oturumlar). Özettir; nihai kaynak plan, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir (`ishtar-cam-modes` v2.2, `ishtar-aon-fix` v1.1, AGC yapılandırması; AOSPA Android 15'te ölçüldü). ROM derleme bırakıldı (`DEC-28`): telefon HyperOS 4'te, proje modülleri kurulu değil.
Pencere 4 (12. denetim) bitti: Audit `PASS_WITH_WARNINGS`, P0 0, P1 0; kuyruk READY, baş `Faz10.1`. Pencere 5 ilk Step 4 dilimidir (plan §9; `run-step4.md`). `5 · O0` (keşif) kapandı: envanter plan §9.1 (`W5OPN`, `W5F01`-`W5F30`).

1. **Tek aşama:** plan §1'de `5 · O0` `done`, ilk `pending` `5 · O1` (`:79`). Bu oturum yalnız `5 · O1`'i yürütür; plan onayından sonra kapanış. `O2` ve sonrası bu oturumda başlamaz.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir.
3. **Dilimi kuyruk belirler:** Audit §12 kuyruğu, Index sırasıyla (baş `Faz10.1`). Her dilim bir fazdır; küçük dilimler, toplam tahmin izin verirse, bir fazda birleşir (en çok dört; plan §9, W5F29).
4. **Cihaz** (plan §3 Cihaz, §9): adb yalnız `platform-tools/adb.exe -s dc27e5d0`; betikler `ANDROID_SERIAL=dc27e5d0 MSYS_NO_PATHCONV=1` ile. Ajan yalnız salt-okunur komut çalıştırır. Kurulum, mod değiştirme, deklanşör, izin diyaloğu ve AGC tercihlerine yazma kullanıcıdadır ve onay ister. Her cihaz değişikliği `smoke.sh` ile önce ve sonra ölçülür; yalnız `BEGIN COMPARABLE`…`END COMPARABLE` karşılaştırılır. AOSPA A15 ölçümleri HyperOS 4'te varsayılmaz. `O1` cihaza dokunmaz.
5. **Onay kapıları** (plan §0 adım 5, 9; kısa evet/hayır): `O1` plan onayı; FF; her push ayrı; cihaz eylemi; AGC tercihlerine yazma. Depoları kullanıcı siler (`DEC-30`). Kapanış ve yerel commit beklenmedik durum yoksa sorulmadan atılır (§0 adım 4).
6. **Beklenmedik durum** (plan §0 adım 6): açılış ya da yayın §4 (a)-(c)'ye uymuyor; taban §7'den sapıyor; olgu planla ya da Ek A ile çelişiyor (silinmesi beklenen deponun 404'ü sayılmaz, kaydedilir); P0/P1 ya da güvenlik bulgusu; alt ajan sahiplik dışına taşıyor; planda olmayan eylem; aşamayı durduran araç arızası. Commit, FF ve push yok; kullanıcıya sade dille iki ya da üç seçenek ve önerin.
7. **Plan dışı düzenleme yok:** alt plan, Index ve `Main-Planing.md` kullanıcıya sorulmadan düzenlenmez; gereken plan değişikliği sınırlı bir Step 2 düzeltmesine gider (Audit §14).
8. **Planlı bölme** (beklenmedik durum değil): bağlam 300k'yı geçerse yeni görev yok; kalan iş §1'de `in_progress` yazılır, bu dosya devam için yeniden yazılır (plan §0 adım 7, 9).

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe; Ek A, `Planner-docs/` ve `docs/` İngilizce.

## 1. Döngü ve bağlam bütçesi

- **Eşik 400k, hedef 240k** (plan §0 adım 9): Ek A.7 betiğiyle (`eval`) her alt ajan sonucundan sonra ve en geç her beş turda ölç; 250k'dan sonra her turda. 300k'dan sonra yeni görev yok; kapanış 400k'dan önce biter.
- **Ölçülen açılışlar:** `4 · O5` 80,9k; `5 · O0` 66,9k (taban sonrası 90,3k). `5 · O0` sonunda bağlam 159,0k > 140k olduğu için `O1` ayrı oturum oldu (W5F04).
- **`O1` tahmini:** ≈ 90k + 8 tur × 12k ≈ 190k. Uzun plan okumaları scout'la (dönüş ≤ 4 KB).
- **Sonrası** (plan §9 varsayılanı): `O1` planı `O2`-`O4` birleşimini oturum başına tahminle önerir; `O5` ayrı oturum.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Numaralar `5 · O0` kapanışınındır; içerikle doğrula.

1. Plan §0 (`:9`-`:45`), §1 (`:46`-`:83`), §3 (`:102`-`:129`; Geçitler `:114`-`:116`, Cihaz `:126`), §9 (`:922`-`:930`), §9.1 (`:931`-`:967`).
2. Ek A.5 (`:1119`-`:1164`), A.7 (`:1192`-`:1213`).
3. PROJECT_LOG §2.6, §11'in son girdisi (`5 · O0`), §5.5 (kimlik değeri, tek cihaz penceresi).
4. `C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/references/handoffs/run-step4.md` (Step 4 sözleşmesi, durma kapıları).
5. `Planner-docs/Sub-Planing-Audit.md` §12 (`:409`-`:490`), §13 yalnız W5F10-W5F14'teki bulgular, §14 (`:583`-`:623`).
6. Ledger `:111` (`Faz10.1`, CRLF).
7. `Faz10.1` alt planı (`Planner-docs/Faz-10-Plans/`) yalnız hedefli aralıklar: görevler `:75`-`:105`, kabul `:124`-`:131`, §9 tablosu `:135`-`:148`, `:154`-`:166`; ya da scout.
8. `Planner-docs/Project-Comprehension.md`'de `Faz10.1` ile ilgili satırlar.

## 3. Mevcut durum

**Beklenen durum (`5 · O0` kapanışından sonra):**
- **Git:** dal `integrate/impl-96`, ağaç temiz, 96 commit. Uç: onaylı takip commit'i `Window 5 O0 follow-up: shifted pipe exception lines in the hand-off` (`git log --grep '^Window 5 O0 follow-up:'` tek commit = uç); kapanış `Window 5 O0: discovery for the first Step 4 slice` (`git log --grep '^Window 5 O0:'` tek commit = `HEAD~1`). Etiket yok, 356 izlenen dosya. Plan §1: `5 · O0` `done`, ilk `pending` `5 · O1`.
- **`5 · O0` sonuçları:** açılış, yayın ve taban tuttu (W5OPN, W5F01-W5F03); C4 push edilmişti (W5F01). `O0`+`O1` koşullu birleşimi formla onaylandı; `O0` sonunda 159,0k > 140k, `O1` ayrı oturum. Envanter plan §9.1; açık kararlar W5F30 (on madde).
- **Yayın:** iki geçerli durum (§4 b).
- **GitHub:** origin `ahmetxa/ishtar_cam_modes` (özel). Silinecek üç depo (`DEC-30`): `ahmetxa/ishtar` (özel), `ahmetxa/android_local_manifests`, `ahmetxa/android_device_xiaomi_ishtar` (açık); 19:08Z'de hâlâ 200 (W5F02).
- **Audit** (değişmedi: 635 satır, 102.396 B, LF, NUL 0): `status: PASS_WITH_WARNINGS`; §12 47 satır (34 COMPLETE, 7 SUPERSEDED, 1 DEFERRED `Faz4.6`, 5 READY_WITH_WARNINGS `Faz10.1`-`10.5`); kuyruk READY, baş `Faz10.1` (`F10.1-01`, `independent`); §13 P0 0, P1 0, P2 6, P3 49. `AUDIT12_FINDINGS.md` kanıttır.
- **Açık P2'ler** (Audit §14): `AUDIT-FIX-22`, `-69`, `-70`, `-78`, `-80`, `-86`; P3 45 `open`, kabul `-25`, `-33`, `-94`, `-95`. Uyarıdır, engel değil.
- **Kuyruk** (Audit §12): `Faz10.1`; sonra `10.2`, `10.3`, `10.4` (`Faz10.1` notlarından sonra; `Faz10.4`'ün telefon yarısı `F10.2-04`'ten sonra); `Faz10.5` en son. Aynı anda tek cihaz penceresi (`-67`, `-71`).
- **Snapshot:** `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`, 406 satır, CRLF; ledger 662 satır, CRLF, NUL 0. Snapshot değiştiyse dur (`run-step4.md`).
- **Kapasite:** `reviewer` ve `scout` 1M (`5 · O0`'da görüldü); `security-reviewer` kabuksuz; `task` ajanı 100K: büyük okumalı taslak `reviewer`'a verilir.
- **Açık gözlem (düzeltilmedi, W5F24):** PROJECT_LOG'un `081790f`'ten önceki on satırında maskesiz `pref_48m_key` değeri; `AUDIT-FIX-81` sınıfı. Maskeleme ya da kural daraltması kullanıcı kararıdır.
- **Sürüm:** v2.2 / versionCode 13 (`DEC-29`). Kimlikler `IMPL-97`'den devam eder (W5F23).

## 4. Bu oturum: `5 · O1`

Yazılanlar: plan yeni `### 9.2` (§9.1'den sonra) ve §1 aşama satırları; PROJECT_LOG §2.6 ve §11; bu dosya. Taslaklar `local://`'da kalır, commit'e girmez.

**(a) Açılış kontrolleri** (alt ajanlardan önce): `git status` (temiz); `git log --oneline -8`; `git branch -vv`; `git log -1 --format=%s` = `Window 5 O0 follow-up: shifted pipe exception lines in the hand-off`; `git log --grep '^Window 5 O0 follow-up:'` tek commit = uç; `git log --grep '^Window 5 O0:'` tek commit = `HEAD~1`; `git rev-list --count HEAD` = 96; `git tag` boş; `git ls-files` = 356; plan §1'de `5 · O0` `done`, ilk `pending` `5 · O1`.

**(b) Yayın** (iki durum da geçerli; hangisi olduğu kaydedilir):
- **(a) Push edilmedi (beklenen):** `origin/main` = `77b5ded`; `git rev-list --count origin/main..HEAD` = 2; `git ls-remote origin` üç ref = `77b5ded`; yerel `main` = `77b5ded` (ya da FF yapılıp push reddedildiyse = `HEAD`).
- **(b) Push edildi** (yalnız kullanıcı `5 · O0` sonunda istediyse): `main` = `origin/main` = `integrate/impl-96` = `HEAD`; `origin/main..HEAD` = 0; üç ref = `HEAD`.
- Başka her durum beklenmedik durumdur. Kayıt: PROJECT_LOG §11 ve plan §1 `5 · O1` satırı.

**(c) GitHub:** dört depo `gh api -i repos/ahmetxa/<ad>` (UTC; `gh` yolu §8). `ishtar_cam_modes` (özel) 200 olmalı; değilse beklenmedik durum. Silinecek üç depoda 404 = silinmiş: öngörülmüş değişiklik, kaydedilir (plan §0 adım 6); 200 de kaydedilir.

**(d) Bağlam:** Ek A.7 betiği açılışta, tabandan sonra, her alt ajan sonucundan sonra.

**(e) Taban** (§7): V1, `step2`, `step1`, `step3-preflight` `--strict`, `step3` (bayraksız ve `--strict`), V2, V3, kimlik taraması. Sapma beklenmedik durumdur.

**(f) `O1` planı:**
- **Dilim seçimi** kuyruktan: yalnız `Faz10.1` ya da W5F29'a göre bir grup (en çok dört dilim; `Faz10.5` asla `Faz10.1` ile aynı fazda değil).
- **Aşama ve görev tablosu**, oturum başına tahminle (§0 adım 9); `O2`-`O4` birleşim önerisi (plan §9 varsayılanı).
- **Sahiplik:** `Faz10.1` §9'un yeni dosyaları `scripts/hyperos4-probe.py` ve `docs/hyperos4-adaptation-notes.md`, her biri tek sahip. Sıcak noktalar yalnız orkestratörde: `snapshots/`, Ontology (`-22`/`-99`'a göre bayt koruyarak), Comprehension, ledger §4/§5, plan (W5F11, W5F16).
- **Kabul:** alt planın kriterleri, plan §3 geçitleri; cihaz adımları yalnız onayla; öngörü ve karar kuralı ölçümden önce yazılır.
- **W5F30'un on maddesi** kullanıcıyla kısa formlarla kapatılır, öneriler önceden seçili.
- `Faz10.2` cihaz işinden önce `-69`, `-70`, `-78`; `Faz10.4`'ten önce `-80` (Audit §14). `VAL-101-MANUAL` sonraki cihaz aşamasının onayıdır, `O1` eylemi değil.
- Görev kimliklerini ve faz kapanış commit'inin adını `O1` seçer.
- Plan yeni `### 9.2` bölümüne (§9.1'den sonra), aşama satırları §1'e. Plan onayı onay kapısıdır.

**(g) Kapanış** (plan §0 adım 4; beklenmedik durum yoksa sorulmadan):
- Plan §1: `5 · O1` `done`, commit başlığıyla; yeni aşama satırları; yayın sonucu bu satırda ve PROJECT_LOG §11'de.
- PROJECT_LOG §2.6 yeniden; §11'e girdi (bağlam dahil). Bu dosya sıradaki aşama için ≤ 20 KB.
- Değişen dosyalarda bayt, boru, kimlik taraması (§7, Ek A.5).
- Yerel commit `eval`'deki `commit` ad alanıyla; değişen dosyaları açıkça `take` et. Başlık önerisi (plan dışı): `Window 5 O1: plan for the first Step 4 slice`. Sonra `git log --grep` ile hash; kullanıcıya `git show --stat`.
- FF ve push planlı değil; yalnız kullanıcı isterse, ayrı onaylarla.

**Kabul:** açılış, yayın ve taban tuttu ya da kaydedildi; plan §9.2 "onay"lı; §1, PROJECT_LOG ve bu dosya güncel; commit yerel.

## 5. Kullanıcı kararları

Kaynak: plan §2, §7-§9.1, ledger §8.

| Karar | Durum | Kayıt |
|---|---|---|
| K1 `Kullanim.txt` | (b): v2.3'te düzeltilir | `DEC-29` |
| K2 ROM derleme | Bırakıldı; HyperOS 4 | `DEC-28` |
| K5/K6 üç depo | Silinecek; kullanıcı siler | `DEC-30` |
| K7 HyperOS 4 yönü | (a) modülü uyarla; Faz 7 ve 8 emekli | `DEC-32` |
| K9 50MP HAL | Hayır, şimdilik | `DEC-33` |
| `4 · O1+O2` | "evet" (2026-11-17); `O2` ayrı oturum | plan §8.2 |
| `4 · O1` planı | "onay" (2026-11-17); seçenek C, sekiz karar | plan §8.2 |
| `4 · O2`-`4 · O5` | Sorusuz kapandı; P0 0, P1 0, P2 6, P3 49 | plan §1, PROJECT_LOG §11 |
| Yayın | C3 push edildi (2026-11-16); C4 push edildi (2026-11-19, W5F01) | plan §9.1, PROJECT_LOG §11 |
| `5 · O0+O1` | Koşullu birleşim (2026-11-19, form); `O0` sonu 159,0k, `O1` ayrı | plan §1, W5F04 |
| `5 · O0` | Sorusuz kapandı | plan §1, PROJECT_LOG §11 |
| `5 · O1` | Plan onayı sonda sorulur | plan §9.2 |

## 6. Değişmezler: asla yapma

Madde 1-10 AOSPA A15'te ölçülmüş kurallardır; HyperOS 4'te ölçülmeden varsayılmaz, ihlal de edilmez (PROJECT_LOG §5).

1. AGC'de 50 MP'yi yeni kanıt olmadan yeniden açma (`DEC-14`).
2. Geniş RAW tablosunu daraltma (`IMPL-49`/`-50`).
3. `pref_camera_picturesize_back_key`'i doğrudan yazma; prefs'e `sed -i` yok.
4. `.agc` içe aktarma; tuzak temizliği yedeksiz yapılmaz (Ek A.2 `TRAP`).
5. Kamera yığınını yanlış sırada başlatma (istemci HAL'den önce).
6. `50mp` ile DCG/LN dışlamasını kaldırma.
7. Ölçmeden iddia; AOSPA kanıtını HyperOS 4'e, arka kamerayı ön kameraya genelleme.
8. Sapmayı sessizce yutma: ledger'a ya da yeni DEC'e yazılır, kullanıcı hükmeder.
9. Depoya ya da pakete `camera.qcom.so`, `*.keystore`, `*.jks`, `*.apk`, `*.zip`, `blobs/*.bin`, `candidates/*.bin` sokma.
10. `Faz4.1`/`Faz4.7`'yi canlandırma; `Faz4.6`'yı kararsız tamamlama; SUPERSEDED alt planları açma ya da yeniden koşma (Audit §14).
11. Onaysız cihaz eylemi: ajan yalnız salt-okunur komut; kurulum, mod değiştirme, deklanşör, izin diyaloğu kullanıcıda ve onaylı (plan §3 Cihaz). Aynı anda tek cihaz penceresi.
12. Yanlış cihaz: adb yalnız `platform-tools/adb.exe -s dc27e5d0`, betikler `ANDROID_SERIAL=dc27e5d0` ile.
13. Onaysız ve smoke bracket'sız modül kurma, mod değiştirme, AGC tercihlerine yazma.
14. ROM ya da kernel derlemesi başlatma.
15. Depoya sır (token, anahtar, parola, sunucu adresi) ya da başka cihazın seri numarasını yazma.
16. Geçmişi yeniden yazma (rebase, amend, force-push); tek istisna K8 (`DEC-31`).
17. Onaysız ya da örtük push: yalnız `git push origin main integrate/impl-96`; `--all`/`--mirror` asla; FF yalnız `git fetch . integrate/impl-96:main`. GitHub MCP push ve dosya araçları asla.
18. `Kullanim.txt`, sürüm yerleri, `CHANGELOG.md` ve `docs/release-manifest.md`'e sürüm prosedürü dışında dokunma.
19. Kimlik ya da AGC tercih değeri yazma, geri kazanma; tarama yalnız sayı ve konum basar (PROJECT_LOG §5.5).
20. Sıcak noktayı alt ajana yazdırma: ledger, `Main-Planing.md`, Index, Audit, `AUDIT12_FINDINGS.md`, Ontology, Comprehension, toolchain belgesi, `CHANGELOG.md`, sürüm yerleri, manifest, `.gitignore`, `.gitattributes`, `snapshots/`, plan, PROJECT_LOG ve git (plan §3).
21. Satır sonu dönüştürme: ledger, `Main-Planing.md`, `Autopsy.md` CRLF, gerisi LF; CRLF dosyada yazımdan sonra baytla doğrula.
22. `python` ya da `python3`: yalnız `py -3`.

## 7. Doğrulama komutları ve taban değerler

```bash
V=C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/scripts/validate_planner_docs.py
py -3 $V --root . --mode all
py -3 $V --root . --mode step1 --strict
py -3 $V --root . --mode step2 --strict
py -3 $V --root . --mode step3-preflight --strict
py -3 $V --root . --mode step3
py -3 $V --root . --mode step3 --strict
py -3 $V --root . --mode step4 --strict
py -3 scripts/build-release.py --self-test
```

| Kontrol | Taban (plan §3 Geçitler; `5 · O0` W5F03'te tuttu) |
|---|---|
| `step2`, `step1`, `step3-preflight` `--strict` | Bulgu yok, çıkış 0 |
| V1 `--mode all` | Çıkış 0; yalnız `warning=step4_has_nonblocking_warnings=P2:6,P3:49`; `audit_status=PASS_WITH_WARNINGS`; `p0_findings=0`, `p1_findings=0`; `subplan_count=47`, `index_reference_count=47`, `phase_folder_count=10`; `secret_findings=0` |
| `step3` ve `step3 --strict` | Bayraksız çıkış 0; `--strict` çıkış 1, yalnız `strict_warning=step4_has_nonblocking_warnings` |
| V2 `--mode step4 --strict` | Yalnız bilinen `strict_warning` (`execution_queue_state=READY`, baş `Faz10.1`); çıkış 1 (taban) |
| V3 `--self-test` | `SELF-TEST: PASS`; sha256 `407fb9be180d96ff0fc6d409d27ad35d4b3de10e0ea3dea8e53a1daee33cb2e0` |
| Kimlik taraması (Ek A.5) | `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=28` → PASS; `prose_mentions` artabilir |
| Boru ve bayt | Boru dışı yalnız plan `:187`, `:1061` (`77b5ded`'de `:183`, `:1019`) ve ledger satırları; ledger ve `Main-Planing.md` CRLF, öteki LF; NUL yalnız Ontology'de (2); Audit LF, NUL 0 |

- Step 4'te önce dilimin hedefli doğrulaması, sonra bu geçitler (`run-step4.md`; plan §9).
- Kimlik taraması Ek A.5 betiğiyle, kökten `py -3`; değer basmaz. Bayraksız `build-release.py` `dist/`'i yeniden yazar: sürüm prosedürü dışında çalıştırılmaz.

## 8. Bilinen tuzaklar

- **omp:** Ek A.7 betiği JS'tir (`eval`); eval'in Python arka ucu yok. `bash` politikası `grep`, `cat`, `head`, `tail`'i engeller: arama `grep` aracıyla ya da `awk` ile, okuma `read` aracıyla.
- **`local://` → gerçek yol:** `realpath local://AD` yerel dosyayı `py -3`'e verilecek gerçek yola çevirir.
- **Betikle dosya düzenleme yasak:** harness sed/perl/python ile düzenlemeyi engeller. Bütün taslak `cp` ile konur, bölüm `edit` ile eklenir (`5 · O0` §9.1'i betikle ekledi; bir dahaki sefere `edit`).
- **Önceki oturum dökümü:** JS `eval`'de `archive` önceki oturum dosyasını okuyabilir (W5F01 böyle kurtarıldı).
- **Scout satır numaraları bir kayabilir:** W5F28'de iki tane (`service.sh:32`, `action.sh:30`); alıntılanan satırı güvenmeden önce `grep` ile doğrula.
- **Scout'lar kabuksuz (`4 · O4`):** `wc`/`awk` çalıştıramadılar; sayım okuma aracıyla. Sayım isteyen görev bunu baştan belirtir.
- **`reviewer`** `bash`'te `grep` kullanamaz, `grep` aracını kullanır. **`security-reviewer`** kabuksuz: girdi `local://` dosyasıyla verilir ya da `reviewer` kullanımı kullanıcıya sorulur.
- **Okuma aracı:** 768 karakteri aşan satırları keser, büyük dosyada blok atlar. Tek satır için `:raw:N-N`.
- **Ledger:** satırlar 1-9 KB; değişen satır baştan sona yazılır, sonra difflib ile "yalnız ekleme" kontrolü; CRLF baytla doğrulanır (plan §3 Bayt).
- **Ontology'de 2 NUL:** `grep` orada sessizce sonuç vermeyebilir.
- **Boru sayımı:** ham `|` (kaçışlı dahil) sayılır; plan `:187`, `:1061` (`77b5ded`'de `:183`, `:1019`) ve ledger satırları boru dışıdır.
- **AGC değerleri:** ajanlar tercih değerini kopyalayabilir: `[value withheld]` ile maskele; `pref_*=` taramasında maskesiz eşleşme `0` olmalı.
- **`smoke.sh`:** `-s` seçeneği yok, seri `ANDROID_SERIAL` ile; `-o` yalnız ad alır (`-o snapshots/NAME` dosya yazmaz; Ek A.6 `SMK-O`).
- **`local://` oturumlar arasında kaybolur** (§0 adım 8): plan oturum bitmeden depoya.
- **`gh`** PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- **`--grep` satır başına bağlanır** (`'^Window 5 O0:'`) ve gövde satırlarını da eşler.
- **Commit:** `eval`'deki `commit` ad alanıyla (`draft`, `take`, `commit`); `git add`/`git commit` yok. `cp` ile konanlar dahil değişen dosyaları açıkça `take` et.
- **`.gitattributes`:** `* -text` bayt korur, `*.md` için `eol=lf` yok: LF baytla doğrulanır.

## 9. İlk mesajda ne yapmalı

1. §2'deki bölümleri oku.
2. Açılış (§4 a), yayın durumu (§4 b; (a) mı (b) mi) ve dört depo (§4 c).
3. Bağlam (§4 d) ve taban (§4 e).
4. Kısa Türkçe "hazırım" özeti (ölçülenler, yayın, depolar).
5. §4 (f) `O1` planı: uzun okumalar scout'la, karar formları (W5F30), plan tablosu; "onay" için dur.
6. Onaydan sonra §4 (g) kapanış.

---
