# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç. İki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 5 · O3a'nın kapanışında yazıldı. Aşama: **Pencere 5 · O3b - `Faz10.1` cihaz penceresi ve notlar** (plan §1 `5 · O3b`, §9.2, §9.3, Ek A.9.6). Oturum yalnız `O3b`'yi yürütür. İlk iş, herhangi bir adb komutundan önce `VAL-101-MANUAL` evet/hayır formudur. `O4` başlamaz. Özettir; nihai kaynak plan, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir. ROM derleme bırakıldı (`DEC-28`): telefon HyperOS 4'te, proje modülleri kurulu değil. Pencere 5 yalnız `Faz10.1` dilimidir. `5 · O3a` bitti: `scripts/hyperos4-probe.py` yazıldı, incelendi ve host'ta doğrulandı.

1. **Tek aşama:** plan §1'de `5 · O3a` `done`, ilk `pending` `5 · O3b`. Bu oturum `VAL-101-MANUAL` → `DEV5` → `NTS-W` yürütür ve kapanır. `O4` (Ontology, Comprehension, ledger) başlamaz.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir.
3. **Dilim:** yalnız `Faz10.1`. Kontrat (§9.3, Ek A.9) yalnız orkestratör değiştirir. Prob betiği bu aşamada yeniden yazılmaz; canlı bir sözleşme sapması beklenmedik durumdur.
4. **Cihaz:** adb yalnız depo kökündeki `platform-tools/adb.exe -s dc27e5d0` üzerinden, betiğin kendi çağrısıyla. `adb devices` koşulmaz. Ortam `ANDROID_SERIAL=dc27e5d0`. PATH'teki `adb` yok. Aynı anda tek cihaz penceresi.
5. **Onay kapısı:** oturumun ilk kullanıcı sorusu `VAL-101-MANUAL` (§4). FF, push, AGC tercihine yazma ve depo silme bu aşamada yok. Kapanış ve yerel commit, beklenmedik durum yoksa sorulmadan atılır.
6. **Beklenmedik durum:** açılış §3'e uymaz; snapshot ya da taban sapar; kimlik isabeti (çıkış 1); telefon yok (çıkış 3) ve kullanıcı bağlamaz; `-74` (çıkış 4); kök diyaloğu ya da zaman aşımı (çıkış 5); §9.3'te "beklenmedik durum" yazan bir öngörü tutmaz; ajan kendi dosyası dışına yazar. Commit yok. Kullanıcıya sade dilde iki ya da üç seçenek ve önerin. "Kayıt" satırları notlara olgu olarak girer, duruş değildir.
7. **Plan dışı düzenleme yok.** Alt plan, Index ve `Main-Planing.md` sorulmadan düzenlenmez.
8. **Sıcak nokta** bu aşamada yazılmaz: Ontology, Comprehension, ledger, `snapshots/` yalnız `--assemble` yazar.

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe; Ek A, `Planner-docs/` ve görev metinleri İngilizce.

## 1. Döngü

- Her oturum tek aşama. Bu oturum `O3b` bitince durur.
- Bağlam omp Ek A.7 ile ölçülür. 300k'dan sonra yeni görev yok; kalan iş `in_progress` yazılır. Grok oturumunda bu sayaç yoktur: iş uzarsa aynı kural uygulanır, bölme beklenmedik durum değildir.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz.

1. Plan §0, §1 (`5 · O3b` satırı), §3 Cihaz, §9.2 görev tablosu, §9.3 (öngörü tablosu, karar kuralları, not iskeleti, VAL komutları).
2. Ek A.9.1 ve A.9.6 (`NTS-W`). A.9.2 probun sözleşmesidir; betik değişmez.
3. PROJECT_LOG §2.6 ve §11'in son girdisi (`2026-11-23: Pencere 5 · O3a`).
4. `docs/rom-build-device-notes.md` yalnız karşılaştırma için, `NTS-W` kapsamında. AOSPA ölçüsü HyperOS 4'e genellenmez.

## 3. Mevcut durum

**Beklenen durum (`5 · O3a` kapanışından sonra):**
- **Git:** dal `integrate/impl-96`, ağaç temiz, 100 commit. Uç `Window 5 O3a: host probe for Faz10.1`. `HEAD~1` `Window 5 O2 follow-up: pinned adb error and manager parsing in Ek A.9.2`. Etiket yok. 357 izlenen dosya.
- **Yayın (a), beklenen:** `origin/main` = yerel `main` = `77b5ded`. `origin/main..HEAD` = 6. `git ls-remote origin` üç ref = `77b5ded`.
- **Yayın (b):** kullanıcı ayrıca push istediyse `main` = `origin/main` = `integrate/impl-96` = `HEAD` ve üç ref = `HEAD`. Başka durum beklenmediktir.
- **GitHub (2026-11-23T12:52:27Z):** dört depo 200. Silinecekler duruyor: `ahmetxa/ishtar` (özel), `ahmetxa/android_local_manifests` (açık), `ahmetxa/android_device_xiaomi_ishtar` (açık). Silme kullanıcıda (`DEC-30`). Açılışta yeniden ölç.
- **Audit:** kuyruk READY, baş `Faz10.1`. P0 0, P1 0, P2 6, P3 49. Engel değil.
- **Host probu:** `scripts/hyperos4-probe.py` izleniyor. `HV5` 2026-11-23T15:16Z PASS. Bu oturum onu yeniden yazmaz.
- **Snapshot:** `Main-Planing.md` sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`. IMPL96 probe `1ac46226aff016b5bd1b83c6785851fe29dbe01202edd3f40b1a7a3308243d41`. IMPL96 smoke `dbbf5b4fccc5b2682466e53524b5e93854afdabe39c4b5385612a7c40d60d462`. İkisi de bayt-aynı kalır.
- **Kimlik:** `5 · O3a` kapanış taraması PASS (`value_lines=6`, `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=32`).

## 4. Bu oturum: `5 · O3b`

**(a) Açılış**, alt ajanlardan ve adb'den önce: `git status` temiz; `git log --oneline -8`; `git branch -vv`; uç ve `HEAD~1` yukarıdaki gibi; `git rev-list --count HEAD` = 100; `git tag` boş; `git ls-files` = 357. Yayın (a) ya da (b) kaydedilir. Dört depo `gh api` ile ölçülür (`gh` yolu §8).

**(b) Snapshot ve taban** §7. Sapma beklenmedik durumdur. `Main-Planing.md` ve IMPL96 iki dosyası koşudan sonra da aynı sha256'yı taşımalıdır.

**(c) `VAL-101-MANUAL`**, her şeyden önce, tek evet/hayır sorusu. `adb devices` yok. Soru: bağlı telefon `dc27e5d0` mi; önce `--live services` (PRB7, PRB8), sonra `--live manager` (PRB1–PRB6) salt-okur koşulsun mu. Kök diyaloğunda host dokunmaz. Başka kök yöneticisinde PRB3'ten önce durulur. Hayır ise oturum durur, commit atılmaz.

**(d) `DEV5`**, evet ise, her adım bir öncekinin çıkış 0'ına bağlı. Komutlar kökten:

```text
py -3 scripts/hyperos4-probe.py --live services
py -3 scripts/hyperos4-probe.py --live manager
py -3 scripts/hyperos4-probe.py --assemble MANAGER_DUMP SERVICES_DUMP
py -3 scripts/hyperos4-probe.py --scan-file snapshots/<yeni>
```

Sıra ve kararlar plan §9.3'tedir. Özet:
- Çıkış 0: sonraki adım.
- Çıkış 1: kimlik isabeti. Değer okunmaz, aranmaz. Beklenmedik durum.
- Çıkış 2: kullanım ya da ret. Betik hatasıysa dur, kullanıcıya sor.
- Çıkış 3: telefon yok ya da adb yok. Kullanıcı `dc27e5d0`'ı bağlar ve aynı grup baştan koşar. Başka seri yok.
- Çıkış 4: başka kök yöneticisi. Kullanıcı canlı yarıyı bitirir ya da `--live manager --skip-prb3` ile PRB3 atlanır. PRB dizeleri değişmez.
- Çıkış 5: kök diyaloğu ya da 60 s zaman aşımı. Host dokunmaz. Kullanıcı izin verirse durmuş döküm silinir ve `--live manager` baştan koşar; vermezse yarı biter.
- `--assemble` snapshot adını services dökümünün UTC dakikasından kurar. Bir `__Faz10.1__probe` dosyası varsa yazmaz.
- Sonra snapshot üzerinde `--scan-file` çıkış 0, Ek A.5 PASS, `%TEMP%`'te `ishtar-faz101-*` kalmaz, iki IMPL96 sha256'sı değişmez.
- PRB9 ve PRB10 koşulmaz. Cihaza yazım yok. Smoke braketi yok.

**(e) Öngörüler** ölçümden önce plan §9.3 tablosundan okunur, kopyalanmaz diye burada kısaltılır. Tutmayan "kayıt" satırı notlara tarihli olgu olur. "Beklenmedik durum" satırı notları ve sıcak noktaları kullanıcı kararına kadar durdurur. Başlıca kayıtlar: sürüm farkı, etkinlik adı, hizmet seti farkı, dizin etiketi. Başlıca duruşlar: `com.ishtar.*` paket izi, `odm/` ya da `vendor/` altında mount, ishtar modül dizini, KSU sayısı sıfırdan büyük, HAL ya da sensör boyutu ya da dosya etiketi farklı.

**(f) `NTS-W`**, snapshot çıkış 0 ise. Tek yazar, yalnız `docs/hyperos4-adaptation-notes.md`. Görev metni Ek A.9.1 + A.9.6 aynen. Dokuz H2, bu sırayla: `Measurement run`, `Root manager and WebUI`, `Root channel`, `KernelSU state`, `Camera services`, `Restart order`, `File labels`, `Comparison with 2026-11-15`, `Inferences and open questions`. Her olguda bir `2026-` tarihi. En az iki çıkarım `[INFERENCE]`. `pref_` değeri yok. Kimlik değeri yok.

**(g) Kapanış**, beklenmedik durum yoksa sorulmadan:
- Plan §1: `5 · O3b` `done`, commit başlığı ve sonuçla.
- PROJECT_LOG §2.6 aynı satır sayısıyla yeniden; §11'e girdi.
- Bu dosya `5 · O4` için yeniden yazılır, 20 KB altında.
- Yerel commit `Window 5 O3b: device probe and notes for Faz10.1`. İzlenen dosya sayısı yeni notla artar.
- FF ve push yok.

**Kabul:** form onaylandı; iki canlı grup çıkış 0; snapshot tarandı; notlar dokuz başlığı karşılıyor; IMPL96 snapshot'ları bayt-aynı; commit yerel.

## 5. Kullanıcı kararları

| Karar | Durum | Kayıt |
|---|---|---|
| K7 HyperOS 4 | Modülü uyarla; Faz 7 ve 8 emekli | `DEC-32` |
| K9 50MP HAL | Hayır, şimdilik | `DEC-33` |
| Dilim | Yalnız `Faz10.1` | plan §9.2 karar 1 |
| `-74` | Başka yönetici: dur ya da kayıtlı PRB3 atla | karar 3 |
| `VAL-101-MANUAL` | `O3b` başı, tek evet/hayır | karar 10 |
| `5 · O3a` | Sorusuz host kapanışı, 2026-11-23 | plan §1 |

## 6. Değişmezler

1. AGC'de 50 MP'yi yeni kanıt olmadan açma (`DEC-14`). Geniş RAW tablosunu daraltma.
2. `pref_camera_picturesize_back_key` doğrudan yazılmaz. `sed -i` yok. `.agc` içe aktarma yok.
3. Kamera yığını yanlış sırada başlatılmaz. `50mp` ile DCG/LN dışlaması kalkmaz.
4. Ölçmeden iddia yok. AOSPA kanıtı HyperOS 4'e genellenmez.
5. Depoya `camera.qcom.so`, `*.apk`, `*.zip`, `*.keystore`, `blobs/*.bin` girmez.
6. Sır, kimlik değeri ve başka cihazın serisi yazılmaz. Tarama yalnız sayı ve konum basar.
7. Geçmiş yeniden yazılmaz. Push yalnız `git push origin main integrate/impl-96`, ayrı onayla. FF yalnız `git fetch . integrate/impl-96:main`, ayrı onayla.
8. Komutlar `py -3` ile. `python` ve `python3` yok.
9. Ledger, `Main-Planing.md` ve `Autopsy.md` CRLF. Diğerleri LF. Satır sonu dönüştürülmez.
10. `Kullanim.txt`, `CHANGELOG.md` ve `docs/release-manifest.md` sürüm prosedürü dışında değişmez.

## 7. Doğrulama ve taban

Doğrulayıcı: `C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/scripts/validate_planner_docs.py`

| Kontrol | Taban (`5 · O3a` açılışı) |
|---|---|
| `step1`, `step2`, `step3-preflight` `--strict` | Çıkış 0 |
| `--mode all` | Çıkış 0; yalnız `P2:6,P3:49`; `PASS_WITH_WARNINGS`; P0 0, P1 0; 47/47/10 |
| `step3` | Çıkış 0. `--strict` çıkış 1, yalnız `strict_warning` |
| `step4 --strict` | Çıkış 1; `READY`; baş `Faz10.1` |
| `build-release.py --self-test` | `SELF-TEST: PASS`; sha256 `407fb9be180d96ff0fc6d409d27ad35d4b3de10e0ea3dea8e53a1daee33cb2e0` |
| Kimlik taraması | `NOT_REDACTED=0`, `LUHN15=0` → PASS. `prose_mentions` artabilir |
| IMPL96 iki snapshot | Yukarıdaki sha256'lar |

Bayraksız `build-release.py` çalıştırılmaz. Kimlik taraması Ek A.5 betiğidir; değer basmaz.

## 8. Tuzaklar

- `gh` PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- `security-reviewer` kabuksuzdur. `local://` omp'a aittir; Grok'ta rapor geçici dosyadadır, depoya girmez.
- Ledger satırı 1–9 KB'tır ve CRLF korunur. Bu aşama ledger'a yazmaz.
- Ontology'de 2 NUL vardır; `grep` orada sessiz kalabilir. Bu aşama Ontology'ye yazmaz.
- Prob, geçici dizini deponun içindeyse adb başlatmadan çıkar. Dökümler `%TEMP%`'te `ishtar-faz101-` önekiyle durur.
- AGC tercih değeri kopyalanırsa `[value withheld]` yaz. Sabit değerler `docs/` ve `scripts/smoke.sh` içinde durur; kullanıcı olmadan maskeleme genişletilmez.
- `--grep` satır başına bağlanır (`'^Window 5 O3a:'`).

## 9. İlk mesajda ne yapmalı

1. §2'yi oku. Açılış, yayın ve dört depoyu ölç.
2. Snapshot ve taban tutuyorsa kısa Türkçe özet yaz.
3. `VAL-101-MANUAL` sorusunu sor. Cevaptan önce adb yok.
4. Evet ise §4 (d) ve (f). Öngörüler ölçümden önce okunmuş olsun.
5. Beklenmedik durum yoksa §4 (g) kapanış, sorulmadan.

---
