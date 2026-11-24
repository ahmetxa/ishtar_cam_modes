# NEXT_PROMPT - ishtar (yeni oturum için)

> **Kullanım notu:** Yeni pencereyi depo kökünde (`C:\Users\ahmet\Documents\Projeler\ishtar`) aç. İki `---` çizgisi arasını ilk mesaj olarak yapıştır.
> Pencere 6 · O5'in kapanışında yazıldı. Aşama: **kuyruk**. `6 · O5` bitti. `6` `in_progress` kalır. İlk `pending` `6+`'tır. `6 · O3i` `blocked` durur ve ilk `pending` değildir. Bu dosya FF eveti değildir. Push eveti değildir. `O3i` başlamaz. `Faz10.2` `verified` yazılmaz. `Faz10.5` başlamaz. Özettir; nihai kaynak plan §1, §9.5, §9.6, §9.7, ledger ve `PROJECT_LOG.md`'dir.

---

## 0. Rol ve ilk kurallar

Orkestratör olarak devam ediyorsun. `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`) için root tabanlı kamera özelleştirmesidir. ROM derleme bırakıldı (`DEC-28`). Pencere 6 · O5 bitti. `Faz10.3` kapalı (`:113` `verified`, `IMPL-99`). `Faz10.2` açık (`:112` `planned`). `Faz10.4` telefon yarısı kapalı (`:114` `planned`).

1. **Tek iş:** Bu yapıştırma yeni bir dilim açmaz. `6+` yer tutucudur. `Faz10.5` üçü de çıkmadan başlamaz. `6 · O3i` başlamaz. Kullanıcı bu sohbette ayrı bir FF eveti yazmadıysa FF yok. Ayrı bir push eveti yazmadıysa push yok.
2. **Plan kazanır:** bu dosya planla çelişirse plan geçerlidir; çelişki kullanıcıya söylenir. Karar 6, beş kural, 41140 kapısı ve cihaz penceresi sırası yeniden açılmaz.
3. **Ölç ve dur.** Açılış tutuyorsa commit yok. Yeni plan, alt plan, Index, Audit, `Main-Planing.md` ve Ontology yazılmaz. Ledger yazılmaz.
4. **Cihaz:** adb yok. `adb devices` yok. `setmode.sh` çağrılmaz. Zip yeniden derlenmez. Fayansa basılmaz. Karo uygulamasına kök izni verilmez.
5. **FF:** yalnız kullanıcı bu sohbette açıkça evet derse. Komut `git fetch . integrate/impl-96:main`. Push bu evetin içinde yoktur.
6. **Push:** FF olduktan sonra, ayrı evetle, yalnız `git push origin main integrate/impl-96`.
7. **Beklenmedik durum:** açılış §3'e uymaz; `setmode.sh`, `halpatch.sh` ya da `post-fs-data.sh` baytı değişmiştir; `:112` `verified` olmuştur; `IMPL-98` ya da `IMPL-100` yazılmıştır; `:114` `planned` değildir; `:111` ya da `:115` değişmiştir. Commit yok. Kullanıcıya sade dilde iki ya da üç seçenek ve önerin. Bilinen Audit farkı sapma değildir. `ishtar_cam_modes` açıksa sapma değildir. 404 ya da yeniden özel olması kaydedilir ve durdurmaz. Silme yok. Görünürlük değiştirilmez.

Kullanıcıyla Türkçe, kısa ve sade konuş. Plan, PROJECT_LOG ve bu dosya Türkçe. Ek A İngilizce kalır.

## 1. Döngü

- Bu oturum dilim açmaz. FF ve push ancak bu sohbette ayrı ayrı yazılmış evetle yapılır.
- Evet yoksa ölçümden sonra dur. `NEXT_PROMPT.md` yeniden yazılmaz.

## 2. Okuma sırası

Büyük dosyalar bütün okunmaz. Ontology'de 2 NUL vardır; `grep` orada sessiz kalabilir.

1. Plan §1 (`6`, `6 · O5`, `6 · O3i`, `6+`). Karar 6, beş kural ve 41140 yalnız durduğunu doğrulamak için §9.6'daki kapı cümleleri.
2. PROJECT_LOG §2.6 ve §11'in son girdisi (`2026-11-24: Pencere 6 · O5`).
3. Ledger `:111`–`:115`. `:111` `verified`. `:112` `planned`. `:113` `verified`, `IMPL-99`. `:114` ve `:115` `planned`. `IMPL-98` ve `IMPL-100` yoktur.

## 3. Mevcut durum

**Beklenen durum (`6 · O5` kapanışından sonra):**

- **Git:** dal `integrate/impl-96`, ağaç temiz, 117 commit. Uç konusu `Window 6 O5: final review and closing for Window 6` (`git log -1 --format=%s --grep '^Window 6 O5:'`). Etiket yok. 367 izlenen dosya. `git branch -vv` upstream göstermeyebilir. Bu sapma değildir.
- **Yayın (a), push edilmedi:** `origin/main` = yerel `main` = `77b5ded`. `origin/main..HEAD` = 23. `git ls-remote origin` üç ref = `77b5ded`.
- **Yayın (b), push edildi:** `main` = `origin/main` = `integrate/impl-96` = `HEAD`. Üç ref = `HEAD`. `origin/main..HEAD` = 0.
- **Yayın (c):** FF oldu, push olmadı. Yerel `main` = `HEAD`, `origin/main` = `77b5ded`.
- Başka yayın beklenmediktir. Hangisi olduğu kaydedilir. Bu kapanış (a) bıraktı.
- **GitHub (`6 · O5` açılışı):** dört depo HTTP 200, 2026-11-24T19:37:40Z–19:37:43Z. `ishtar_cam_modes` açık (`updated_at` 2026-11-24T08:09:56Z). `ishtar` özel. `android_device_xiaomi_ishtar` ve `android_local_manifests` açık. Hâlâ açık olmak sapma değildir.
- **Telefon:** son kayıt `6 · O3g`. Bu oturum telefonu okumaz ve yazmaz.
- **Faz10.2:** kabul tutmadı. `:112` `planned`. `IMPL-98` yok. Boş `mode.file` `stock` değildir. Çekilmemiş video kural 1 ile geçmez.
- **Faz10.3:** kapandı. `:113` `verified`, `IMPL-99`.
- **Faz10.4:** kağıt yarısı bitti. Telefon yarısı kapalı. Yönetici 41150 / `v4.3.0-r2`. 41140 kapısı kapalı. `:114` `planned`. `IMPL-100` yok.
- **Audit:** kuyruk başı hâlâ `Faz10.1`. Ledger `:111` `verified`. P0 0, P1 0, P2 6, P3 49. Engel değil.
- **Sıcak noktalar:** Ontology 455 satır, LF, NUL 2. Comprehension 180 satır, LF. Ledger 664 satır, hepsi CRLF. Index 443 satır, LF. `:165` 703 bayttır. Satır bölünmez.

## 4. Bu oturum

**(a) Açılış.** `git status`, `git log --oneline -8`, `git branch -vv`, uç, `git rev-list --count HEAD` = 117, `git tag` boş, `git ls-files` = 367. Yayın (a), (b) ya da (c) kaydedilir.

**(b) Evet yoksa dur.** Commit yok. Adb yok. Ledger yok.

**(c) FF eveti** bu sohbette ayrıca yazıldıysa yalnız `git fetch . integrate/impl-96:main`. Sonra durumu kaydet. Push yok.

**(d) Push eveti** FF'den sonra ayrıca yazıldıysa yalnız `git push origin main integrate/impl-96`. Sonra `git ls-remote origin`.

## 5. Kullanıcı kararları

| Karar | Durum | Kayıt |
|---|---|---|
| Dilim | `Faz10.2`–`Faz10.4` | plan §9.5 |
| Karar 6 | Bitti. `:165` ve `:192` | `IDX6` |
| Beş kural | §9.6'da durur | `CT6a` |
| 41140 kapısı | Telefon yarısı durur | `6 · O3i` `blocked` |
| `Faz10.2` | Kabul tutmadı. `:112` `planned` | `6 · O4` |
| `Faz10.3` | Kapandı. `:113` `verified`, `IMPL-99` | `6 · O4` |
| `Faz10.4` | Kağıt bitti. Telefon yarısı kapalı | `6 · O3h`, `6 · O3i` |
| Pencere 6 · O5 | Bitti. FF ve push yok | `6 · O5` |
| FF ve push | Ayrı evet. Bu dosya evet değildir | yayın (a) |
| `ishtar_cam_modes` | Açık kaldı. `DEC-27` metni durur | kullanıcı, 2026-11-24 |

## 6. Değişmezler

1. AGC'de 50 MP'yi yeni kanıt olmadan açma (`DEC-14`). Geniş RAW tablosunu daraltma.
2. `pref_camera_picturesize_back_key` doğrudan yazılmaz. Tercih değeri yazılmaz; kopya gerekirse `[value withheld]`. Türetilmiş boyut ve HAL akış satırı bu kuralın dışında, eski kayıtla aynı sınıftadır.
3. Kamera yığını bu oturumda durmaz ve başlamaz. `setmode.sh` çağrılmaz.
4. Ölçmeden iddia yok. Boş `mode.file`, `stock` sayılmaz.
5. Depoya `camera.qcom.so`, `*.apk`, `*.zip`, `*.keystore`, `blobs/*.bin` girmez.
6. Sır, kimlik değeri, parola ve başka cihazın serisi yazılmaz.
7. Geçmiş yeniden yazılmaz. Push yalnız `git push origin main integrate/impl-96`, ayrı onayla.
8. Komutlar `py -3` ile. `python` ve `python3` yok.
9. Ledger, `Main-Planing.md` ve `Autopsy.md` CRLF. Diğerleri LF. Satır sonu dönüştürülmez.
10. `Kullanim.txt`, `CHANGELOG.md` ve `docs/release-manifest.md` sürüm prosedürü dışında değişmez.

## 7. Tuzaklar

- `gh` PATH'te yok: `C:/Users/ahmet/AppData/Local/Microsoft/WinGet/Packages/GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe/bin/gh.exe`.
- Ledger satırı CRLF korunur. `:165` 703 bayttır; bölünmez.
- `6+` ilk `pending`'dir ve bir uygulama emri değildir. `6 · O3i` ilk `pending` değildir.
- Doğrulayıcının kuyruk başı `Faz10.1` diye kalır. Ledger `:111` ve `:113` `verified` olabilir.
- `Faz10.2` bu dosyayla kapanmaz. `:114` `planned` kalır. `IMPL-100` yazılmaz.
- `ishtar_cam_modes` açıktır. Görünürlüğü sen değiştirme. Silme yok.
- FF ve push ayrı evettir. Bu dosyayı yapıştırmak evet değildir.

## 8. İlk mesajda ne yapmalı

1. §2'yi oku. Açılışı ölç. Yayın (a), (b) ya da (c) kaydet.
2. Evet yoksa dur. Commit yok. Adb yok. `Faz10.2` satırını kapatma. `O3i` başlatma. `Faz10.5` başlatma.
3. Sapma varsa commit yok.

---
