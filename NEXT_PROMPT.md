# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç, omp'u buradan başlat, iki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 5 · O1'in kapanışında yazıldı. Aşama: **Pencere 5 · O2 - `Faz10.1` kontratı** (`CT5`; plan §1 `5 · O2`, §9.2). Oturum yalnız `O2`'yi yürütür, plan `### 9.3`'ü yazar, kapanır; `O3a` ve sonrası başlamaz. Şablonun Faz 2'si (kontrat) bu aşamadır, Faz 3-5 sonraki oturumlarda `O3a`-`O5`'tir. Özettir; nihai kaynak plan, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir (`ishtar-cam-modes` v2.2, `ishtar-aon-fix` v1.1, AGC yapılandırması; AOSPA Android 15'te ölçüldü). ROM derleme bırakıldı (`DEC-28`): telefon HyperOS 4'te, proje modülleri kurulu değil.
Pencere 4 (12. denetim) bitti: Audit `PASS_WITH_WARNINGS`, P0 0, P1 0. Pencere 5 ilk Step 4 dilimidir (`run-step4.md`): `5 · O0` keşif (§9.1), `5 · O1` plan (§9.2, "onay"lı; beş oturum `5 · O2`-`5 · O5`).

1. **Tek aşama:** plan §1'de `5 · O1` `done`, ilk `pending` `5 · O2` (`:80`). Bu oturum yalnız `CT5`'i yürütür, plan `### 9.3`'ü yazar ve kapanır. `O3a` ve sonrası başlamaz.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir. Şablondan farklar (plan §3): yeni dal yok (dal sürer); `isolated`, `outputSchema`, `librarian`, `designer` yok.
3. **Dilim:** yalnız `Faz10.1` (plan §9.2 karar 1).
4. **Cihaz** (plan §3 Cihaz): adb yalnız `platform-tools/adb.exe -s dc27e5d0`; betikler `ANDROID_SERIAL=dc27e5d0 MSYS_NO_PATHCONV=1` ile. Ajan yalnız salt-okunur komut çalıştırır. Kurulum, mod değiştirme, deklanşör, izin diyaloğu ve AGC tercihlerine yazma kullanıcıda, onaylı. `O2` cihaza dokunmaz.
5. **Onay kapıları** (plan §0 adım 5, 9): kontrat onay kapısı değildir (`4 · O2` emsali). Sonrakiler: `VAL-101-MANUAL` (`5 · O3b` başı); FF; her push ayrı; cihaz eylemi; AGC tercihlerine yazma. Depoları kullanıcı siler (`DEC-30`). Kapanış ve yerel commit beklenmedik durum yoksa sorulmadan atılır (§0 adım 4).
6. **Beklenmedik durum** (plan §0 adım 6): açılış ya da yayın §4 (a)-(c)'ye uymuyor; snapshot ya da taban §7'den sapıyor; olgu planla ya da Ek A ile çelişiyor; P0/P1 ya da güvenlik bulgusu; alt ajan sahiplik dışına taşıyor; planda olmayan eylem; aşamayı durduran araç arızası. Commit, FF ve push yok; kullanıcıya sade dille iki ya da üç seçenek ve önerin.
7. **Plan dışı düzenleme yok:** alt plan, Index ve `Main-Planing.md` kullanıcıya sorulmadan düzenlenmez; gereken plan değişikliği sınırlı bir Step 2 düzeltmesine gider (Audit §14).
8. **Planlı bölme** (beklenmedik durum değil): bağlam 300k'yı geçerse yeni görev yok; kalan iş §1'de `in_progress` yazılır, bu dosya devam için yeniden yazılır (plan §0 adım 7, 9).

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan (§9.3 dahil), PROJECT_LOG ve bu dosya Türkçe; Ek A, `Planner-docs/`, `docs/` ve görev metinleri İngilizce.

## 1. Döngü ve bağlam bütçesi

- **Eşik 400k, hedef 240k** (plan §0 adım 9): Ek A.7 betiğiyle (`eval`) her alt ajan sonucundan sonra ve en geç her beş turda ölç; 250k'dan sonra her turda. 300k'dan sonra yeni görev yok; kapanış 400k'dan önce biter.
- **Ölçülen açılışlar:** `4 · O5` 80,9k; `5 · O0` 66,9k; `5 · O1` 86,2k (plan onayında 191,5k).
- **`5 · O1` dersi:** tahmin ≈ 190k idi; uzun §9.2 yazımı ve maskeleme düzeltmesiyle ≈ 293k; kapanış saatlerce aradan sonra 2026-11-20'de sürdü. `O2`'de §9.3 bölüm bölüm `edit` ile eklenir, her bölümden sonra ölçülür.
- **`O2` tahmini:** ≈ 90k + 9 tur × 12k ≈ 200k. Uzun okumalar scout'la (dönüş ≤ 4 KB).
- **Sonrası** (plan §9.2): birleşim yok; `O3a`-`O5` ayrı oturumlar.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Numaralar `5 · O1` kapanışınındır; içerikle doğrula.

1. Plan §0 (`:9`-`:45`), §1 (`:46`-`:88`), §3 (`:107`-`:135`; Geçitler `:120`-`:122`, Cihaz `:132`), §9 (`:928`-`:936`), §9.2 (`:975`-`:1034`, bütün); §9.1'den yalnız `W5F15`-`W5F20` (`:958`-`:963`) ve `W5F25` (`:968`); §7.2 PRB tablosu (`:647`-`:659`: PRB3 paket cümlesi `:647`, PRB1-PRB10 `:650`-`:659`).
2. Ek A.5 (`:1186`-`:1231`), A.7 (`:1259`-`:1280`); biçim örneği A.8.1 (`:1285`-`:1316`).
3. PROJECT_LOG §2.6 (`:228`-`:240`), §11'in son girdisi (`5 · O1`, `:1367`-`:1379`), §5.5 (`:712`-`:715`).
4. `C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/references/handoffs/run-step4.md` (Step 4 sözleşmesi, durma kapıları).
5. `Faz10.1` alt planı (`Planner-docs/Faz-10-Plans/`, 25 KB): scout ya da hedefli aralıklar `:22`-`:23`, `:29`, `:44`, `:73`-`:118`, `:124`-`:131`, `:135`-`:148`, `:150`-`:166`.
6. İki IMPL96 HyperOS 4 snapshot'ı (`snapshots/20261113-1819__IMPL96__hyperos4-readonly-probe.txt` 19,6 KB, `snapshots/20261113-1821__IMPL96__hyperos4-smoke-baseline.txt` 5,5 KB): öngörüler için scout'la; kimlik ya da tercih değeri kopyalanmaz.
7. Audit `:538` (`-74`), `:550` (`-86`); Comprehension `:43` (`EV-12`), `:76` (`EV-45`), `:126` (`ARC-12`).
8. Ontology `:128`-`:145`, `:400`-`:405` (`read` aralığıyla; §8).

## 3. Mevcut durum

**Beklenen durum (`5 · O1` kapanışından sonra):**
- **Git:** dal `integrate/impl-96`, ağaç temiz, 97 commit. Uç `Window 5 O1: plan for the first Step 4 slice`; `HEAD~1` `Window 5 O0 follow-up: shifted pipe exception lines in the hand-off`. Etiket yok, 356 izlenen dosya.
- **GitHub:** origin `ahmetxa/ishtar_cam_modes` (özel); silinecek üç depo (`DEC-30`): `ahmetxa/ishtar` (özel), `ahmetxa/android_local_manifests`, `ahmetxa/android_device_xiaomi_ishtar` (açık). `5 · O1`'de (19:38:59Z-19:39:02Z) dördü 200.
- **Audit:** §12 47 satır; kuyruk READY, baş `Faz10.1`; §13 P0 0, P1 0, P2 6, P3 49. Açık P2'ler `AUDIT-FIX-22`, `-69`, `-70`, `-78`, `-80`, `-86` (dağılım plan §9.2 kararlar 2, 4, 7); engel değil.
- **Kapasite:** `reviewer`, `scout` 1M; `security-reviewer` kabuksuz; `task` 100K.
- **`W5F24` kapandı** (plan §9.2 karar 8): `pref_48m_key` değeri PROJECT_LOG'un on satırında `[value withheld]`; geçiş gösterimli `:364`, `:367`, `:622`, `:365` ve öteki tercih anahtarları kapsam dışı, değişmedi.
- **Kimlik ve commit'ler:** v2.2 / versionCode 13 (`DEC-29`); ledger kaydı `IMPL-97` (`Faz10.1`). Bu aşama `Window 5 O2: contract for Faz10.1`; `O3a`-`O4` başlıkları ve `C5` = `Window 5 O5: final review and closing for Faz10.1` plan §9.2'de. FF ve push yalnız `C5`'ten sonra, ayrı onaylarla.

## 4. Bu oturum: `5 · O2`

Yazılanlar: plan `### 9.3` (§9.2'den sonra, `## 10.`'dan önce), önerilen Ek A.9, §1 `5 · O2` satırı; PROJECT_LOG §2.6 ve §11; bu dosya. Taslaklar `local://`'da kalır.

**(a) Açılış kontrolleri** (alt ajanlardan önce): `git status` (temiz); `git log --oneline -8`; `git branch -vv`; uç ve `HEAD~1` başlıkları §3'teki gibi (`git log -1 --format=%s`; `git log --grep '^Window 5 O1:'` tek commit = uç); `git rev-list --count HEAD` = 97; `git tag` boş; `git ls-files` = 356; plan §1 §0 madde 1'deki gibi.

**(b) Yayın** (iki durum da geçerli; hangisi olduğu kaydedilir):
- **(a) Push edilmedi (beklenen):** `origin/main` = yerel `main` = `77b5ded`; `git rev-list --count origin/main..HEAD` = 3; `git ls-remote origin` üç ref = `77b5ded`.
- **(b) Push edildi** (yalnız kullanıcı `5 · O1` sonunda istediyse): `main` = `origin/main` = `integrate/impl-96` = `HEAD`; `origin/main..HEAD` = 0; üç ref = `HEAD`.
- Başka durum beklenmedik; kayıt PROJECT_LOG §11 ve §1 `5 · O2` satırı.

**(c) GitHub:** dört depo `gh api -i repos/ahmetxa/<ad>` (UTC; `gh` yolu §8). `ishtar_cam_modes` 200 olmalı, değilse beklenmedik durum. Silinecek üç depoda 404 = silinmiş: öngörülmüş, kaydedilir; 200 de kaydedilir.

**(d) Bağlam:** Ek A.7 açılışta, tabandan, her alt ajan sonucundan ve §9.3'ün her bölümünden sonra.

**(e) Snapshot ve taban:** önce `py -3` bayt betiğiyle snapshot (§7; `5 · O1` danışman notu); değiştiyse dur (`run-step4.md`). Sonra §7 tabanı (V1, `--strict` modlar, `step3`, V2, V3, kimlik ve tercih değeri). Sapma beklenmedik durumdur.

**(f) `CT5`** (kapsam plan §9.2 `5 · O2` satırı ve görev tablosu; özet):
- **Prob arayüzü:** canlı mod; `--self-test` (11. komut reddi, üç kimlik sınıfı sentetik fixture); `-86` dosya modu (dosya argümanı, adb yok, üç sınıf, isabette sıfır-dışı çıkış, yalnız sayı ve satır numarası); çıkış kodları; host zaman aşımı, PRB6 dahil, PRB dizeleri değişmez; `%TEMP%` dökümü ve silinmesi; `-s dc27e5d0` ve `ANDROID_SERIAL`; telefon yoksa canlı yarı durur.
- **PRB1-PRB10** §7.2'den aynen; PRB9, PRB10 dondurulmuş, koşulmaz.
- **Öngörü ve karar kuralları** ölçümden önce, IMPL96 snapshot'larından. `-74` (karar 3): başka yönetici varsa PRB3'ten önce dur; kullanıcı canlı yarıyı bitirir ya da PRB3 kayıtlı atlanır. Kök diyaloğunda dur. Kimlik isabetinde abort, `%TEMP%` silinir.
- **Not iskeleti** `docs/hyperos4-adaptation-notes.md`: 10.2-10.4'ün beklediği bölümler (`W5F25`), alt plan kabul 4-7.
- **Sıcak nokta kuralları:** Ontology §7 madde 3 (`:402`) `edit` ve bayt diff'iyle, 2 NUL ve `:313`-`:318` aynen; Comprehension satırları `EV-45`'ten sonra; ledger `IMPL-97`, `:111`, `:112`-`:115` ekleri, `-66` notu, CRLF ve difflib "yalnız ekleme"; snapshot `snapshots/YYYYMMDD-HHMM__Faz10.1__probe.txt`.
- **Görev metinleri** İngilizce, kendi kendine yeter: `PRB-W`, `PRB-R`, `PRB-S`, `PRB-F`, `NTS-W`. Öneri: Ek A.8 (`:1281`-`:1394`) gibi yeni İngilizce Ek A.9; §9.3 Türkçe.
- **VAL komutları:** `VAL-101-PROBE`, `-IDENTITY`, `-NOTES`, `-ONTO`, `-COMP`, `-MANUAL`.
- §9.3 `edit` ile bölüm bölüm (betikle değil).

**(g) Kapanış** (plan §0 adım 4; beklenmedik durum yoksa sorulmadan):
- Plan §1: `5 · O2` `done`, commit başlığı ve yayın sonucuyla (ayrıca PROJECT_LOG §11).
- PROJECT_LOG §2.6 aynı satır sayısıyla yeniden; §11'e girdi (bağlam dahil). Bu dosya `5 · O3a` için ≤ 20 KB.
- Değişen dosyalarda bayt, boru, kimlik ve tercih değeri taraması (§7, Ek A.5).
- Yerel commit `eval` `commit` ad alanıyla (dosyalar açıkça `take`), başlık `Window 5 O2: contract for Faz10.1`; sonra `git log --grep` ile hash, kullanıcıya `git show --stat`.
- FF ve push planlı değil; yalnız kullanıcı isterse, ayrı onaylarla.

**Kabul:** açılış, yayın, snapshot, taban tuttu ya da kaydedildi; §9.3 `CT5`'i karşılıyor; §1, PROJECT_LOG, bu dosya güncel; commit yerel.

## 5. Kullanıcı kararları

Kaynak: plan §2, §7-§9.2, ledger §8.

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
| `5 · O1` | Plan "onay" (2026-11-19, form); `W5F30`'un on kararı öneriyle | plan §9.2 |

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

| Kontrol | Taban (plan §3 Geçitler; `5 · O1` `W5O1OPN`'de tuttu) |
|---|---|
| `step2`, `step1`, `step3-preflight` `--strict` | Bulgu yok, çıkış 0 |
| V1 `--mode all` | Çıkış 0; yalnız `warning=step4_has_nonblocking_warnings=P2:6,P3:49`; `audit_status=PASS_WITH_WARNINGS`; `p0_findings=0`, `p1_findings=0`; `subplan_count=47`, `index_reference_count=47`, `phase_folder_count=10`; `secret_findings=0` |
| `step3` ve `step3 --strict` | Bayraksız çıkış 0; `--strict` çıkış 1, yalnız `strict_warning=step4_has_nonblocking_warnings` |
| V2 `--mode step4 --strict` | Yalnız bilinen `strict_warning` (`execution_queue_state=READY`, baş `Faz10.1`); çıkış 1 (taban) |
| V3 `--self-test` | `SELF-TEST: PASS`; sha256 `407fb9be180d96ff0fc6d409d27ad35d4b3de10e0ea3dea8e53a1daee33cb2e0` |
| Kimlik taraması (Ek A.5) | `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=30` → PASS; `prose_mentions` artabilir |
| Tercih değeri | Yeni yazımda maskesiz değer yok; PROJECT_LOG'da tek maskesiz `pref_48m` anahtar-değer eşleşmesi `:98` (`absent`, ölçülmüş durum); kapsam dışı sabit değerler §8 |
| Snapshot (bayt betiği) | `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`, 406 satır, 77.019 B, CRLF, NUL 0; ledger 662 satır, 657.403 B, CRLF, NUL 0; Audit 635 satır, 102.396 B, LF, NUL 0; Ontology 453 satır, 87.114 B, LF, NUL 2 |
| Boru ve bayt | Boru dışı yalnız plan `:193`, `:1128` (`53257b1`'de `:187`, `:1061`; §9.3 eklenince `:1128` kayar) ve ledger satırları; ledger ve `Main-Planing.md` CRLF, öteki LF |

- Step 4'te önce dilimin hedefli doğrulaması, sonra bu geçitler (`run-step4.md`; plan §9).
- Kimlik taraması Ek A.5 betiğiyle, kökten `py -3`; değer basmaz. Bayraksız `build-release.py` `dist/`'i yeniden yazar: sürüm prosedürü dışında çalıştırılmaz.

## 8. Bilinen tuzaklar

- **omp:** Ek A.7 betiği JS'tir (`eval`, Python arka ucu yok). `bash` `grep`, `cat`, `head`, `tail`'i engeller: arama `grep` aracı ya da `awk`, okuma `read`.
- **`local://` → gerçek yol:** `realpath local://AD` (`py -3` için).
- **`5 · O1`'in `local://` yardımcı betikleri kayboldu:** snapshot (açılışta `py -3` bayt betiği, §7), kontrol ve kimlik betikleri Ek A.5'ten ya da satır içi yeniden yazılır.
- **Betikle dosya düzenleme yasak:** harness sed/perl/python ile düzenlemeyi engeller; taslak `cp` ile konur, bölüm `edit` ile eklenir.
- **Hız sınırı (429):** `5 · O1`'de taslak görevi ilk denemede 429 ile düştü, saatler sonra yeniden denendi; taslak orkestratörün dosyasıysa ve beklemek uygun değilse orkestratör kendisi yazar, §11'e kaydeder.
- **Önceki oturum dökümü:** `eval`'de `archive` okur (W5F01).
- **Scout satır numaraları bir kayabilir** (W5F28): alıntıyı `grep` ile doğrula. **Scout'lar kabuksuz:** sayım okuma aracıyla; görev bunu baştan belirtir.
- **`reviewer`** `grep` aracını kullanır (`bash`'te değil). **`security-reviewer`** kabuksuz: girdi `local://` dosyasıyla ya da `reviewer` kullanımı kullanıcıya sorulur.
- **Okuma aracı:** 768 karakterden uzun satırı keser, büyük dosyada blok atlar; tek satır `:raw:N-N`.
- **Ledger:** satırlar 1-9 KB; değişen satır baştan yazılır, sonra difflib "yalnız ekleme"; CRLF baytla (plan §3 Bayt).
- **Ontology'de 2 NUL:** `grep` orada sessizce sonuç vermeyebilir.
- **Boru sayımı:** ham `|` (kaçışlı dahil) sayılır; istisnalar §7.
- **AGC değerleri:** ajanlar tercih değerini kopyalayabilir: `[value withheld]` ile maskele. Projenin sabit değerleri `docs/`, `scripts/smoke.sh`, `Main-Planing.md`, PROJECT_LOG `:364`, `:365`, `:367`, `:622` ve plan `:1138`'de (`pref_camera_resolution`) durur: kapsam dışı (`AUDIT-FIX-81` sınıfı); kullanıcı olmadan maskelenmez, maskeleme genişletilmez.
- **`smoke.sh`:** `-s` yok (seri `ANDROID_SERIAL`); `-o` yalnız ad alır (Ek A.6 `SMK-O`).
- **`local://` oturumlar arasında kaybolur** (§0 adım 8): plan oturum bitmeden depoya.
- **`gh`** PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- **`--grep`** satır başına bağlanır (`'^Window 5 O1:'`), gövdeyi de eşler.
- **Commit:** `eval`'deki `commit` ad alanı (`draft`, `take`, `commit`); `git add`/`git commit` yok; `cp` ile konanlar dahil değişen dosyalar açıkça `take`.
- **`.gitattributes`:** `* -text` bayt korur, `*.md` için `eol=lf` yok: LF baytla doğrulanır.

## 9. İlk mesajda ne yapmalı

1. §2'yi oku; alt plan ve IMPL96 snapshot'ları scout'la.
2. Açılış, yayın ((a) mı (b) mi) ve dört depo (§4 a-c).
3. Bağlam, snapshot ve taban (§4 d-e).
4. Kısa Türkçe "hazırım" özeti.
5. §4 (f) `CT5`: öngörüler ölçümden önce; §9.3'ü bölüm bölüm `edit` ile yaz, her bölümden sonra ölç.
6. Onay sormadan §4 (g) kapanış (beklenmedik durum yoksa).

---
