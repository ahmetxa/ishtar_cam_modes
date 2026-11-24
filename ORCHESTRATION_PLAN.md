# ORCHESTRATION_PLAN — ishtar

> **Onay:** kullanıcı, 2026-11-13 ("onay"). Kararlar: K8 = A, konusuz kapsamı = altı karar, K7 = (a).
> **Onay 2:** kullanıcı, 2026-11-14 ("onaylıyorum"): Pencere 2 planı (§6) varsayılan kararlarla (§6.1); aşama başına oturum döngüsü, aşama sonunda sorulmadan devir ve yerel commit, beklenmedik durumda sade bir soru (§0).
> **Onay 3:** kullanıcı, 2026-11-15: oturum başına bağlam eşiği 400k token; faz ve aşama uzunlukları bu eşiğe göre boyutlanır (§0 adım 9).
> **Kural:** Her yeni sohbet penceresi (oturum) bu plandan **tek bir aşamayı** ya da onaylı birleşik aşamaları yürütür (§0); aşamaların oturumlara dağılımı bağlam bütçesiyle belirlenir (§0 adım 9). Giriş noktası `NEXT_PROMPT.md`; ayrıntı, sözleşme ve durum bu dosyadadır.
> **Öncelik:** Ölçüm ve kanonik dosyalar (ledger, `Planner-docs/`) bu plandan üstündür. Çelişki bulunursa §10'a yazılır ve kullanıcıya söylenir; plan sessizce uydurulmaz.

## 0. Pencere protokolü

**Terimler (2026-11-14).** *Pencere N*: §1'deki plan fazı (ad tarihseldir; başta her faz tek oturumdu). *Aşama*: bir fazın orkestrasyon adımı: `O0` keşif, `O1` plan (kullanıcı onayına kadar), `O2` kontrat, `O3` paralel uygulama, `O4` entegrasyon ve geçitler, `O5` son inceleme ve kapanış. *Oturum*: bir sohbet penceresi. Aşama kimliği `Pencere 2 · O2` (kısaca `2 · O2`) biçimindedir. Tek başına "Faz N" ClaudeQB proje fazıdır (§3, Adlandırma).

**Döngü (kullanıcı kararı, 2026-11-14; bütçe 2026-11-15).** Her oturum tek bir aşamayı ya da adım 9'a göre onaylanmış birleşik aşamaları yürütür. Pencere 2'de `O0`+`O1` aynı oturumdaydı (plan onayıyla biter). Pencere 3 ve 4'te `O0` ile `O1` ayrı oturumlardır; küçük Step 4 dilimlerinde birleşebilir (§9). Büyük aşama bölünür (adım 9). Fazın aşama ve görev tablosu o fazın bölümündedir (Pencere 2: §6.3). Aşama atlanmaz; oturum kendiliğinden sıradaki aşamaya geçmez.

1. **Açılış:** `NEXT_PROMPT.md`'yi oku; `git status`, `git log --oneline -8`, `git branch -vv`. §1'deki ilk `pending` satırı (aşama satırları dahil) ve fazın bölümünü oku. Önkoşul tutmuyorsa (ağaç kirli, dal farklı, beklenmeyen commit, önceki aşama `done` değil) bu beklenmedik bir durumdur (adım 6). Kontroller tutarsa aşama ayrı bir "başla" onayı beklemeden yürütülür.
2. **Yürütme:** yalnız o aşamanın görevleri. Orkestratör planlar, dağıtır, entegre eder, doğrular; alt ajan kuralları §3'te. Sonraki aşamaların ihtiyaç duyduğu her çıktı oturum bitmeden depodaki bir dosyaya yazılır (adım 8).
3. **Doğrulama:** aşamanın kabul kriterleri; §3'teki geçitler fazın belirttiği aşamada (Pencere 2: `O4`, düzeltme olursa `O5`'te yeniden). Kırmızı bir ağaçla kapanış yapılmaz.
4. **Kapanış (beklenmedik durum yoksa, sorulmadan):**
   - §1'de aşama satırı `done` olur ve kapanış commit'ini **başlığıyla** anar. Hash yazılmaz: commit kendi hash'ini taşıyamaz; hash `git log --grep '<başlık>'` ile bulunur (C0 için `git log --diff-filter=A -- ORCHESTRATION_PLAN.md`).
   - `PROJECT_LOG.md` §11'e oturum girdisi; Pencere 2'de `O4`'ten itibaren §2.6 da güncellenir.
   - `NEXT_PROMPT.md` sıradaki aşama için yeniden yazılır; sıradaki aşama başka bir fazın `O0`'ıysa o fazın girişi olarak. Bu yazım döngünün parçasıdır, ayrıca sorulmaz.
   - Değişen dosyalarda bayt ve boru kontrolü ile kimlik taraması (betik Ek A.5'te); ardından yerel kapanış commit'i onay sorulmadan atılır ve kullanıcıya `git show --stat` özeti verilir. Mesaj fazı ve aşamayı adlandırır.
   - Kullanıcıya yeni pencere açıp `NEXT_PROMPT.md`'deki metni yapıştırması söylenir.
5. **Onay kapıları (her zaman sorulur; beklenmedik durum sayılmaz):** `O1` sonunda plan onayı; `main`'in fast-forward'ı; her `git push`; cihaz eylemleri; AGC tercihlerine yazma. Depoları kullanıcı siler. Bu sorular kısa ve evet/hayır biçimindedir.
6. **Beklenmedik durum:** kapanış yapılmaz, `NEXT_PROMPT.md` yeniden yazılmaz, commit atılmaz. Kullanıcıya sade, teknik terimden arındırılmış bir dille sorulur: ne oldu, neden önemli, iki ya da üç seçenek ve önerilen seçenek. Yanıta göre devam edilir; durum çözülünce kapanış adım 4 ile yapılır. Beklenmedik durum sayılanlar:
   - açılış önkoşulunun tutmaması;
   - bir geçidin taban değerden sapması ya da kırmızı kalması;
   - ölçülen bir olgunun Ek A ya da planla çelişmesi (öngörülmüş değişiklikler, örneğin silinmesi beklenen bir deponun silinmiş olması, sayılmaz; yalnız kaydedilir);
   - P0 ya da P1 inceleme veya güvenlik bulgusu; kapsamı, bir kararı ya da git geçmişini değiştirmeyi gerektiren her düzeltme;
   - alt ajanın sahiplik dışına taşması, sözleşmeden sapması ya da işi bitirememesi, ve bunun aşama içinde giderilememesi;
   - planda olmayan bir eylem ihtiyacı (cihaz, dosya ya da depo silme, geçmişi yeniden yazma, yeni kapsam);
   - aşamayı durduran araç ya da ortam arızası (örneğin push kimlik doğrulaması).
7. **Aşama bir oturuma sığmazsa:** doğrulanmış bir noktada dur; §1'de aşama satırına `in_progress` ve kalan işi yaz; `NEXT_PROMPT.md`'yi aynı aşamanın devamı için yaz; adım 4'teki gibi commit et.
8. `local://` taslakları oturumlar arasında **taşınmaz**: bir taslak ya aynı oturumda tüketilir ya da depodaki bir dosyaya yazılır.
9. **Bağlam bütçesi (2026-11-15; eşik ve %60 hedefi kullanıcı kararı, öteki kurallar bu planın seçimi):** ölçümler ve ölçüm betiği Ek A.7'de.
   - **Eşik 400k token.** Orkestratör bağlamını Ek A.7 betiğiyle her alt ajan sonucundan sonra ve en geç her beş turda, 250k'dan sonra her turda ölçer. 300k'yı geçince yeni görev başlatmaz: elindeki işi doğrular, adım 7 ile kapanır, kapanışı 400k'dan önce bitirir. Bu, beklenmedik durum sayılmaz.
   - **Hedef 240k (eşiğin %60'ı).** Fazın `O1` planındaki aşama tablosu oturum başına bir tahmin sütunu taşır. Tahmini 240k'yı aşan aşama alt aşamalara bölünür (`O3a`, `O3b`, …); her biri ayrı oturum, ayrı §1 satırı ve ayrı kapanış commit'idir.
   - **Birleştirme:** toplam tahmini 240k'nın altında kalan ardışık aşamalar, planda gösterilip kullanıcı onaylarsa tek oturumda yürür. `O0`+`O1` birleşimi için henüz onaylı plan olmadığından bir önceki kapanışın `NEXT_PROMPT.md`'si tahminle önerir, açılışta kullanıcı onaylar.
   - **Tahmin:** açılış ≈ 23k + `NEXT_PROMPT.md`'nin her KB'ı için 0,58k. Tur başına ≈ 6k (yürütme, entegrasyon, inceleme) ya da ≈ 10–14k (plan, kontrat, uzun metin yazımı). 35k açılışla 240k ≈ 30–34 yürütme turu ya da 15–20 yazım turudur.
   - **Neden:** büyümenin kabaca yarısı ile dörtte üçü modelin kendi çıktısıdır (düşünme, edit gövdesi, görev metni) ve bağlamda kalır. Okunan Türkçe belgenin her KB'ı ≈ 0,55k token tutar.
   - **Okuma:** 20 KB'tan büyük okuma ihtiyacı scout'a verilir; scout ≤ 4 KB özet döndürür. Orkestratör büyük dosyaları `grep` ve dar `:N-M` aralıklarıyla okur, aynı aralığı ikinci kez okumaz.
   - **Alt ajanlar ve taslaklar:** dönüş blokları ≤ 4 KB; ayrıntı `local://` dosyasına yazılır. Taslaklar `cp` ile yerine konur ve betikle doğrulanır; orkestratör taslağı yeniden yazmaz.
   - **Yazım:** yeni ya da yeniden yazılan satırlar ≤ 600 bayt hedefler; uzun bir satırı düzeltmek bütün satırı yeniden yazdırır ve edit yanıtında geri getirir. `todo` listesi ≤ 8 madde, yalnız durum değişince güncellenir.
   - **Devir:** `NEXT_PROMPT.md` ≤ 20 KB; her oturumun başında bütünüyle bağlama girer, ayrıntı plana ve PROJECT_LOG'a atıfla verilir.

## 1. Durum tablosu

Durum sözlüğü: `pending`, `in_progress`, `done`, `blocked`.

| Pencere | Faz | Kapsam | Önkoşul | Durum | Commit / kanıt |
|---|---|---|---|---|---|
| 0 | Keşif, plan, sözleşme | O0 keşif, O1 plan (onaylandı), K8 = A (dal yeniden kuruldu), bu dosya, NEXT_PROMPT ve PROJECT_LOG güncellemesi | — | done | `70946ff`, `03b0898`, `775b321`; C0 `Window 0: orchestration plan, K8 redaction, handoff for window 1` (`git log --diff-filter=A -- ORCHESTRATION_PLAN.md`); inceleme sonrası takip commit'i `Window 0 follow-up: align handoff with plan, rename review IDs` |
| 1 | IMPL-96 uygulaması | Ledger IMPL-96 (§4–§8, `DEC-27`…`DEC-32`); README ve UNTRACKED kaymaları (T2); iki `-o` satırı (T3); inceleme; C1 | Pencere 0 | done | C1 `IMPL-96: repository move, ROM-build retirement, HyperOS 4 baseline` (`git log --grep 'IMPL-96: repository move'`); ledger 644 → 653 satır (21 satır yalnız ekleme, 9 yeni satır), geçitler taban değerde; bu dosyada §1, §3 (Adlandırma), §5.1 (W3 `:143` ve W4 `:61` hedefleri), §6 (W5, SEC ve sıra), §10, Ek A.2, A.4 notu ve A.5 (sıra) güncellendi; C1 kullanıcının gece talimatıyla, diff gösterilmeden atıldı (PROJECT_LOG §11) |
| 2 | Kapanış ve yayın | PROJECT_LOG bayat satırları (W5); push öncesi güvenlik ve içerik incelemesi; NEXT_PROMPT'u koşu 21'e hazırlama (W6); `main` FF; push; silinecek depoların ölçümü. Aşamalar §6.3 | Pencere 1; push kararı | done | aşama satırları aşağıda; son kapanış `Window 2: project log sweep and handoff for planning run 21` (`git log --grep '^Window 2:'`); FF ve push 2026-11-15'te ayrı onaylarla yapıldı: `origin`'de `main` ve `integrate/impl-96` = C2 (PROJECT_LOG §11); takip commit'i `Window 2 follow-up: context budget and stage sizing` (`git log --grep '^Window 2 follow-up:'`): bağlam bütçesi (§0 adım 9, Ek A.7), Pencere 3–5+ oturum düzeni (§1, §7–§9), `NEXT_PROMPT.md` `3 · O0` için |
| 2 · O0+O1 | Keşif ve plan | Üç scout; ölçümler (Ek A.6); keşif envanteri (§6.2); onaylı plan (§6); aşama döngüsü (§0) | Pencere 1 | done | `Window 2 O0-O1: approved plan, discovery facts, stage-per-session loop` (`git log --grep 'Window 2 O0-O1'`) |
| 2 · O2 | Kontrat | K0 (§6.3) | 2 · O0+O1 | done | `Window 2 O2: contract for the project log sweep and the run 21 handoff` (`git log --grep '^Window 2 O2:'`); envanter doğrulandı, 84 → 97 madde (bir madde çıkarıldı, kullanıcı onayıyla 15 yer eklendi: §6.1 karar 8, §6.5.1); §6.5, §7, §10 ve A.6 güncellendi; kimlik taraması geçti |
| 2 · O3 | Paralel uygulama | W5 ∥ SEC-A1 ∥ SEC-A2 ∥ SEC-A3 ∥ REV-3 | 2 · O2 | done | `Window 2 O3: project log sweep and pre-push reviews` (`git log --grep 'Window 2 O3'`); W5 envanterin 97 maddesini karşıladı (96'sı uygulandı, §2.6 maddesi gereği gibi dokunulmadı); tek ajanlı ilk deneme bağlam taşmasıyla bozuk düzenleme yaptı ve geri alındı, iş parçalara bölündü (P1 `task` ajanı; P2–P5 salt-okur taslak ajanları ve orkestratörün `edit` entegrasyonu); SEC-A1 ve SEC-A2 bulgu yok; SEC-A3 bir P3 (yerel yollar, kabul); REV-3 P0/P1 yok, P2 `UNTRACKED-BY-DESIGN.md:36` düzeltici task ile düzeltildi, P3 ledger → §10; Ek A.6'ya `O3OPN` ve `G12b`; kimlik taraması geçti |
| 2 · O4 | Entegrasyon ve geçitler | I2a → GATE | 2 · O3 | done | `Window 2 O4: integration and gates` (`git log --grep '^Window 2 O4:'`); açılış ölçümü Ek A.6 `O4OPN` (üç depo 19:34:57Z'de hâlâ 200); I2a: W5 sahiplik kontrolü geçti (`2 · O2` → `2 · O3` arasında dört dosya; PROJECT_LOG'da §11 dışındaki her değişiklik §6.2 envanterinin satırlarında, §2.6 değişmemiş; dördüncü dosya `UNTRACKED-BY-DESIGN.md:36`, REV-3 düzeltmesi); PROJECT_LOG §2.6 aynı satır sayısıyla yeniden yazıldı, sonraki satır numaraları kaymadı; GATE (19:42Z): V1–V3 taban değerde, bayt ve boru kontrolü geçti; kimlik taraması geçti (`prose_mentions=16`); §10'a iki madde; kullanıcı onayıyla takip commit'i `Window 2 O4 follow-up: anchor the O2 commit lookups` (`git log --grep '^Window 2 O4 follow-up:'`): §1 `:45` ve §6.4 `:341`'deki `2 · O2` aramaları konu satırına bağlandı, `NEXT_PROMPT.md`'nin dal durumu güncellendi |
| 2 · O5 | Son inceleme ve kapanış | W6 ∥ REV-1 → REV-2 ∥ SEC-B → FIX (gerekirse, sonra GATE) → I2b → C2 → FF (onay) → RID → PUSH (onay) → LSR | 2 · O4 | done | `Window 2: project log sweep and handoff for planning run 21` (`git log --grep '^Window 2:'`); açılış ölçümü Ek A.6 `O5OPN` (üç depo 20:07:24Z'de ve C2'den önce 21:11:12Z'de hâlâ 200); W6: A parçası (`task`, başlık ve §0–§3) 100K bağlama ulaştı ve `partial` döndü, B parçası (§4–§11) geniş bağlamlı salt-okur ajanın taslağı, A'nın iki maddesinin düzeltmesiyle birlikte orkestratörce `edit` ile uygulandı ve betikle doğrulandı; REV-2'nin plan parçası ve SEC-B'nin `PROJECT_LOG.md` parçası W6'ya bağlı olmadığı için W6 ile paralel çalıştı; REV-1 (iki parça): P0/P1 yok, P2/P3 bulguları düzeltici task ile `PROJECT_LOG.md` §1–§10'da 30 satır içi düzeltmeyle giderildi (FIX); REV-2 plan parçası: P0/P1 yok, 1 P2 ve 7 P3 orkestratörce plana işlendi; REV-2 `NEXT_PROMPT.md` parçası: P0/P1 yok, 2 P2 ve 9 P3 düzeltici task ile 14 satırda giderildi (FIX), plana düşen üç uzantı §7'ye işlendi; SEC-B (iki parça): bulgu yok; GATE (FIX'ten sonra, 20:56Z): V1–V3 taban değerde; bayt ve boru kontrolü geçti; kimlik taraması geçti (`prose_mentions=16`); §10'a `O5` maddeleri; C2'den sonra, 2026-11-15: FF 08:14:45Z, RID geçti (`NOT_REDACTED=0`, `LUHN15=0`), PUSH 08:15:01Z, LSR: iki ref = C2 (PROJECT_LOG §11) |
| 3 | Planlama koşusu 21 | Step 1 + Step 2: Faz 7/8 emekli; K7 = (a) için faz ve alt planlar; önce K9 ve kapsam soruları. Oturum düzeni ve bütçe §7 | Pencere 2 | done | aşama satırları aşağıda; plan ve onay §7.2 (`3 · O1`); son kapanış `Window 3: planning run 21 and handoff for the twelfth audit` (`git log --grep '^Window 3:'`); FF ve push `3 · O5`'te C3'ten sonra, ayrı onaylarla; sonucu Pencere 4 açılışı `git ls-remote origin` ile doğrular ve kaydeder |
| 3 · O0 | Keşif | Açılış ölçümleri ve "Açılışta ayrıca"; sekiz açılış sorusu (yanıtlar §7'ye); üç scout; keşif envanteri (§7) | Pencere 2 | done | `Window 3 O0: discovery for planning run 21` (`git log --grep '^Window 3 O0:'`); açılış `W3OPN` (durum (b)); sekiz yanıt §7'de, K9 = hayır (§2; `DEC-33` koşu 21'de); dört salt-okur scout (§7'deki S3 ikiye bölündü); envanter §7.1 (≈ 13 KB); PROJECT_LOG push cümleleri güncel; `NEXT_PROMPT.md` kapanışa girmediği için kullanıcı onaylı takip commit'i `Window 3 O0 follow-up: hand-off for stage 3 O1` |
| 3 · O1 | Plan | Aşama ve görev tablosu, oturum başına bağlam tahminiyle (§0 adım 9); kullanıcı onayı | 3 · O0 | done | `Window 3 O1: plan for planning run 21` (`git log --grep '^Window 3 O1:'`); plan §7.2, onay 2026-11-15 (form, dört soruda öneriler); `PRB` 13:01Z'de yürütüldü (§7.1 `W3P01`–`W3P04`; SukiSU-Ultra v4.3.0-r1 cihazda doğrulandı); S5–S7 scout'ları, olgular `W3F29`–`W3F32`; bağlam plan sunumunda 206k, onayda 235k |
| 3 · O2a | Step 1 | `Main-Planing.md` (§7.2 Step 1 listesi; metni kullanıcı onaylar); `--mode step1 --strict`; tahmin ≈ 225k | 3 · O1 | done | `Window 3 O2a: Step 1 for planning run 21` (`git log --grep '^Window 3 O2a:'`); açılış tuttu, dört depo 200; `ST1-R` iki scout, `ST1-D` iki paralel taslak scout'u; inceleme P0/P1 yok, P2'ler düzeltildi; onay 14:10Z (C01–C03 dahil); 316 → 406 satır, CRLF, NUL 0; `step1 --strict` çıkış 0, `all` yalnız `missing_phase_folder` (beklenen); kimlik taraması geçti; bağlam 86k → 241k (PROJECT_LOG §11) |
| 3 · O2b | Step 2 kontratı | §7.3: alt plan sözleşmesi, ortak bağlam, `3 · O4` hedef tablosu; tahmin ≈ 225k | 3 · O2a | done | `Window 3 O2b: Step 2 contract for planning run 21` (`git log --grep '^Window 3 O2b:'`); açılış tuttu, dört depo 200; `ST2-R` üç scout; plan tablosu formla onaylandı (dal sürer); §7.3: snapshot kararı (Step 2 durmaz, `Main-Planing.md` sha256 sabit), sahiplik haritası, `3 · O4` hedefleri; inceleme P1 1, P2 4, P3 7, kullanıcı onayıyla düzeltildi; bayt, boru, kimlik geçti; bağlam 82k → 268k (PROJECT_LOG §11) |
| 3 · O3a | Step 2 taslakları | `Faz10.1`–`Faz10.3` (`SP1`–`SP3`, `CPa`); tahmin ≈ 185k | 3 · O2b | done | `Window 3 O3a: Step 2 drafts 10.1-10.3 for planning run 21` (`git log --grep '^Window 3 O3a:'`); açılış tuttu; gece 429/402 kesintisi, `SP1`–`SP3` yeniden; taslak betiği PASS; `CPa`; `step2 --strict` 0, `all` 0 (`subplan_count=45`); REV ∥ SEC P1 5, P2 6, P3 11 ve teyitte P2 2, P3 4 "hepsi" onayıyla düzeltildi; §7.3 `:718`, §10; onaylı takip commit'i `Window 3 O3a follow-up: scope the hand-off line-length gate` |
| 3 · O3b | Step 2 taslakları | `Faz10.4`, `Faz10.5` (`SP4`, `SP5`, `CPb`); tahmin ≈ 155k | 3 · O3a | done | `Window 3 O3b: Step 2 drafts 10.4-10.5 for planning run 21` (`git log --grep '^Window 3 O3b:'`); açılış tuttu, dört depo 200; betik 10.4–10.5'e genişletildi; `CPb` kararları §7.3 `:719`–`:720`; `step2 --strict` 0, `all` 0 (`subplan_count=47`); REV ∥ SEC P1 3, P2 4, P3 9 ve teyitte P2 1, P3 1 "hepsi" onayıyla düzeltildi; §10 `:808`–`:811`; bağlam PROJECT_LOG §11 |
| 3 · O4 | Entegrasyon ve geçitler | Ledger, Index, Ontology, Hetzner satırları (`I3a`, `I3b`); `GATE3`; tahmin ≈ 233k | 3 · O3b | done | `Window 3 O4: integration and gates for planning run 21` (`git log --grep '^Window 3 O4:'`); açılış tuttu, dört depo 200; üç taslak scout'u, betikle yalnız ekleme; ledger 662 satır, §4 34/1/5/7; PROJECT_LOG §5.5; `GATE3` geçti (`step3-preflight --strict` 0); teyit P2 2, P3 5 düzeltildi; §10 `:812`–`:817`; onaylı takip commit'i `Window 3 O4 follow-up: record line shifts and FIX3 items` |
| 3 · O5 | Son inceleme ve kapanış | `REV-4` ∥ `SEC-C` → `FIX3` → `C3` → FF (onay) → `RID` → push (onay) → `LSR`, `DEL3`; tahmin ≈ 215k | 3 · O4 | done | `Window 3: planning run 21 and handoff for the twelfth audit` (`git log --grep '^Window 3:'`); açılış tuttu, dört depo 200; `REV-4` dört, `SEC-C` üç parça: P0 0, P1 0, P2 9, P3 24; kapsam "hepsi" (form): üç taslak scout'u, 86 işlem betikle, satır sayıları sabit; istisnalar §10; teyit: reviewer P2 3, P3 5, security-reviewer 0, hepsi bu aşamada düzeltildi (`fix-t`); `GATE3` tabanda; bağlam PROJECT_LOG §11 |
| 4 | 12. denetim | Step 3 (`run-step3.md`); oturum düzeni §8 | Pencere 3 | done | aşama satırları aşağıda; plan ve onay §8.2 (`4 · O1`); son kapanış `Window 4 O5: final review and closing for the twelfth audit` (`git log --grep '^Window 4 O5:'`); FF ve push `4 · O5`'te C4'ten sonra, ayrı onaylarla; sonucu Pencere 5 açılışı `git ls-remote origin` ile doğrular ve kaydeder |
| 4 · O0 | Keşif | Açılış ve yayın doğrulaması; taban ve `--mode step3` ölçümü; S1–S3 scout'ları; keşif envanteri (§8.1) | Pencere 3 | done | `Window 4 O0: discovery for the twelfth audit` (`git log --grep '^Window 4 O0:'`); açılış `W4OPN` (C3 push edilmiş); dört depo 200; taban tuttu; S1–S3 ilk gönderimde 429 ile durdu, taze gönderildi; envanter §8.1 (`W4F01`–`W4F27`); PROJECT_LOG push cümleleri güncel; bağlam PROJECT_LOG §11 |
| 4 · O1 | Plan | Aşama ve görev tablosu, kullanıcı onayı (§8.2); birleşim `O1+O2` açılışta onaylandı, `O1` onayında bağlam 200k'yı geçince `O2` ayrıldı | 4 · O0 | done | `Window 4 O1: plan for the twelfth audit` (`git log --grep '^Window 4 O1:'`); açılış `W4O1OPN`, dört depo 200; taban tuttu; `W4O1P01` kapasite yoklaması (reviewer 1M), `W4O1P02` ledger dilim baytları; plan "onay" (C: 6 çalışma, 2 oturum; sekiz karar öneriyle); bağlam PROJECT_LOG §11 |
| 4 · O2 | Denetim kontratı | §8.3: reviewer girdisi ve dosya listeleri (≤ 400 KB), İngilizce görev metni, dönüş biçimi, kimlik, bulgu dosyası, `4 · O4` birleştirmesi, geçitler, sahiplik, `PAT4` desen listesi (`CT4`); tahmin ≈ 220k | 4 · O1 | done | `Window 4 O2: audit contract for the twelfth audit` (`git log --grep '^Window 4 O2:'`); açılış `W4O2OPN`, dört depo 200; taban tuttu; §8.3 sekiz maddeyle; Ek A.8 (görev metni, altı çalışma bloğu, `PAT4` betiği); `W4O2P02`: altı çalışma 349.931–389.140 B, cov-d hafif okumayla bölünmedi; `W4O2P01`: `PAT4` 164 isabet; bağlam PROJECT_LOG §11 |
| 4 · O3a | İnceleme: Faz10 | `cov-a` ∥ `rdy-a` ∥ `sec-a` → `FND-a`; bulgu dosyası `AUDIT12_FINDINGS.md` doğar; tahmin ≈ 185k | 4 · O2 | done | `Window 4 O3a: Phase 10 reviews for the twelfth audit` (`git log --grep '^Window 4 O3a:'`); açılış tuttu, dört depo 200; taban tuttu; görev metni Ek A.8 aynen; cov-a, rdy-a tam; sec-a (`security-reviewer`) kabuksuz olduğu için `partial`, kullanıcı (b): `reviewer` ile yeniden (dördüncü reviewer); `AUDIT12_FINDINGS.md`: `AUDIT-FIX-58`–`-89`, P0 0, P1 0, P2 5, P3 27; bağlam PROJECT_LOG §11 |
| 4 · O3b | İnceleme: Faz 1–9 | `cov-b` ∥ `cov-c` ∥ `cov-d` ∥ `PAT4` → `FND-b`; tahmin ≈ 195k | 4 · O3a | done | `Window 4 O3b: Phase 1-9 reviews for the twelfth audit` (`git log --grep '^Window 4 O3b:'`); açılış tuttu, dört depo 200; taban tuttu; görev metni Ek A.8 aynen; üç çalışma tam (P3 6, 8, 6); `PAT4` kalibrasyonla aynı (164, S5/S6 0), tek bulgu grubu cov-d-02 ile birleşti; `AUDIT12_FINDINGS.md`: `AUDIT-FIX-90`–`-109`, P0 0, P1 0, P2 0, P3 20; bağlam PROJECT_LOG §11 |
| 4 · O4 | Birleştirme ve geçitler | `AUD-D1`–`AUD-D3` → `AUD-W` → `GATE4`: Audit şablonla yeniden yazılır; tahmin ≈ 235k (taslaklardan sonra 200k'yı geçerse `GATE4` `4 · O4b`'ye) | 4 · O3b | done | `Window 4 O4: merged audit and gates for the twelfth audit` (`git log --grep '^Window 4 O4:'`); açılış tuttu, dört depo 200; taban tuttu; üç scout taslağı betikle birleşti: Audit 635 satır, 102.309 B, §12 47 satır (34/7/1/5), §13 65 satır; `-90`, `-96` denetim metniyle `resolved`; `GATE4`: P0 0, P1 0, P2 6, P3 49, `PASS_WITH_WARNINGS`, kuyruk `READY` (baş `Faz10.1`); yeni taban §3; bağlam PROJECT_LOG §11 |
| 4 · O5 | Son inceleme ve kapanış | `REV-5` ∥ `SEC-D` → `FIX4` → `GATE4` → `C4` → FF (onay) → `RID` → push (onay) → `LSR`, `DEL4`; tahmin ≈ 220k | 4 · O4 | done | `Window 4 O5: final review and closing for the twelfth audit` (`git log --grep '^Window 4 O5:'`); açılış tuttu, dört depo 200; taban tuttu; `REV-5` ∥ `SEC-D` tam: P0 0, P1 0, P2 2, P3 2; `FIX4`: Audit 8 satır, bulgu dosyası 1 satır (maske); `GATE4` tabanla aynı; FF, push ve `DEL4` C4'ten sonra (Pencere 5 açılışı kaydeder); bağlam PROJECT_LOG §11 |
| 5 | İlk Step 4 dilimi | 12. denetimin kuyruğu, baş `Faz10.1` (§9.1); `5 · O1` dilimi seçti: yalnız `Faz10.1` (§9.2); oturumlar bütçeyle (§0 adım 9, §9) | Pencere 4 | done | aşama satırları aşağıda; son kapanış `Window 5 O5: final review and closing for Faz10.1` (`git log --grep '^Window 5 O5:'`); FF ve push C5'ten sonra, ayrı onaylarla; sonucu sonraki açılış kaydeder |
| 5 · O0 | Keşif | Açılış, yayın ve dört depo; taban; S1–S3 scout'ları; keşif envanteri (§9.1); `O0`+`O1` koşullu birleşimi açılışta onaylandı | Pencere 4 | done | `Window 5 O0: discovery for the first Step 4 slice` (`git log --grep '^Window 5 O0:'`); açılış `W5OPN` (yayın durum (a): C4 push edilmiş); dört depo 200; taban tuttu; envanter §9.1 (`W5F01`–`W5F30`); `O0` sonunda bağlam 140k'yı aştı, `O1` ayrı oturum; bağlam PROJECT_LOG §11; onaylı takip commit'i `Window 5 O0 follow-up: shifted pipe exception lines in the hand-off` (`git log --grep '^Window 5 O0 follow-up:'`): `NEXT_PROMPT.md` boru istisnaları `:187`, `:1061` |
| 5 · O1 | Plan | Dilim seçimi; aşama ve görev tablosu, oturum başına tahminle (§0 adım 9); `O2`–`O4` birleşim önerisi; §9.1 `W5F30` açık konuları; kullanıcı onayı | 5 · O0 | done | `Window 5 O1: plan for the first Step 4 slice` (`git log --grep '^Window 5 O1:'`); açılış `W5O1OPN` (yayın durum (a): push edilmedi, `origin/main..HEAD` 2); dört depo 200; taban ve snapshot tuttu; S4, S5 scout'ları; on karar iki formla, onunda öneri; plan §9.2 "onay" (form): yalnız `Faz10.1`, beş oturum; `W5F24`'ün on satırında `pref_48m_key` değeri maskelendi (karar 8); bağlam PROJECT_LOG §11 |
| 5 · O2 | Kontrat | §9.2 `CT5`: prob arayüzü, `-86` dosya modu, PRB tablosu, öngörü ve karar kuralları, `-74` kuralı, not iskeleti, sıcak nokta kuralları, görev metinleri (§9.3); tahmin ≈ 200k | 5 · O1 | done | `Window 5 O2: contract for Faz10.1` (`git log --grep '^Window 5 O2:'`); açılış `W5O2OPN` (yayın durum (a): push edilmedi, `origin/main..HEAD` 3); dört depo 200; taban ve snapshot tuttu; S6–S8 scout'ları; §9.3 (arayüz, çıkış kodları, PRB sha256, öngörüler, karar kuralları, not iskeleti, sıcak nokta kuralları, VAL komutları) ve Ek A.9 (İngilizce görev metinleri); cihaza dokunulmadı; bağlam PROJECT_LOG §11; onaylı takip commit'i `Window 5 O2 follow-up: pinned adb error and manager parsing in Ek A.9.2` (`git log --grep '^Window 5 O2 follow-up:'`): Ek A.9.2 madde 5–7 ve 12 (adb hata satırları, yönetici ayrıştırması, öz-test örnekleri), `NEXT_PROMPT.md` beklenen durumu |
| 5 · O3a | Host işi | `PRB-W` → `PRB-R` ∥ `PRB-S` → `PRB-F` → `HV5`: F10.1-01, -02, `-86`; telefon yok; tahmin ≈ 175k | 5 · O2 | done | `Window 5 O3a: host probe for Faz10.1` (`git log --grep '^Window 5 O3a:'`); açılış `W5O3aOPN` (yayın durum (a): push edilmedi, `origin/main..HEAD` 5; ağaçta yalnız izlenmeyen prob, kullanıcı onaylı); dört depo 200 (2026-11-23T12:52:27Z); snapshot ve taban tuttu; `PRB-R` ve `PRB-S` P0 0, P1 0, P2 0, P3 0; `HV5` PASS; telefon yok; bağlam PROJECT_LOG §11 |
| 5 · O3b | Cihaz ve kanıt | `VAL-101-MANUAL` (onay) → `DEV5` → `NTS-W`: F10.1-03, -04, -08, -05; tahmin ≈ 185k | 5 · O3a | done | `Window 5 O3b: device probe and notes for Faz10.1` (`git log --grep '^Window 5 O3b:'`); açılış tuttu (yayın durum (a): push edilmedi, `origin/main..HEAD` 6); dört depo 200 (2026-11-23T15:53:36Z); `VAL-101-MANUAL` evet; iki canlı grup çıkış 0; snapshot `20261123-1629`; notlar dokuz başlık; kayıt: sürüm 41150, etkinlik adı, `data/app` 16; duruş yok; bağlam PROJECT_LOG §11 |
| 5 · O4 | Sıcak noktalar ve geçitler | `ONT5` → `CMP5` → `LDG5` → `GATE5`: F10.1-06, -07, ledger `IMPL-97`; tahmin ≈ 170k | 5 · O3b | done | `Window 5 O4: hot spots and gates for Faz10.1` (`git log --grep '^Window 5 O4:'`); Ontology 455 satır, LF, NUL 2, 7 kontrol baytı aynı sırada (`:315`–`:320`); `EV-46`–`EV-49`; ledger 663 satır, hepsi CRLF, `:111` `verified`, `IMPL-97`; `GATE5` tabanda (`READY`, baş `Faz10.1`); iki IMPL96 snapshot bayt-aynı; bağlam PROJECT_LOG §11 |
| 5 · O5 | Son inceleme ve kapanış | `REV-6` ∥ `SEC-E` → `FIX5` → `GATE5` → `C5` → FF (onay) → `RID` → push (onay) → `LSR`, `DEL5`; tahmin ≈ 210k | 5 · O4 | done | `Window 5 O5: final review and closing for Faz10.1` (`git log --grep '^Window 5 O5:'`); `REV-6` P0 0, P1 0, P2 0, P3 2; `SEC-E` P0 0, P1 0, P2 1, P3 0; `FIX5` notlarda iki yer ve günlükte altı maske; `GATE5` tabanda; FF ve push bu commit'ten sonra |
| 6 | Sonraki Step 4 dilimleri | `Faz10.2`–`Faz10.4` bu pencerede (§9.5); `Faz10.5` en son | Pencere 5 | in_progress | `6 · O5` bitti. `Faz10.2` ve `Faz10.4` açık. `6 · O3i` `blocked` |
| 6 · O0 | Keşif | Açılış, yayın (a), dört depo, taban; notlar, ledger `:111`–`:115`, Index, `Faz10.2`–`Faz10.4` kabul ve cihaz adımları; envanter §9.4 | Pencere 5 | done | `Window 6 O0: discovery for the next Step 4 slices` (`git log --grep '^Window 6 O0:'`); yayın (a), `origin/main..HEAD` 9; dört depo 200; taban tuttu; birleşim hayır |
| 6 · O1 | Plan | Dilim `Faz10.2`–`Faz10.4`; karar 6 Index iki satır; karar 7 beş kural; 41140 kapıda durur | 6 · O0 | done | `Window 6 O1: plan for Faz10.2 through Faz10.4` (`git log --grep '^Window 6 O1:'`); onay 2026-11-24, form, dört öneri |
| 6 · O2a | Kontrat, ortak ve Faz10.2 | `CT6a`: karar 6, karar 7, 41140, cihaz penceresi, Faz10.2 VAL; tahmin ≈ 210k | 6 · O1 | done | `Window 6 O2a: contract for Faz10.2` (`git log --grep '^Window 6 O2a:'`); §9.6 ve Ek A.10; telefon yok; Index yazılmadı |
| 6 · O2b | Kontrat, Faz10.3 ve Faz10.4 | `CT6b`; tahmin ≈ 210k | 6 · O2a | done | `Window 6 O2b: contract for Faz10.3 and Faz10.4` (`git log --grep '^Window 6 O2b:'`); §9.7, Ek A.11 ve Ek A.12; telefon yok; Index yazılmadı |
| 6 · O3a | Index sırası | `IDX6`: yalnız `:165` ve `:192`; tahmin ≈ 140k | 6 · O2b | done | `Window 6 O3a: Index order for the device window` (`git log --grep '^Window 6 O3a:'`); `:165` ve `:192`; telefon yok |
| 6 · O3b | Faz10.2 host | `H2`: `setmode.sh` F10.2-05 ve F10.2-06; tahmin ≈ 170k | 6 · O3a | done | `Window 6 O3b: setmode retarget for Faz10.2` (`git log --grep '^Window 6 O3b:'`); telefon yok; F10.2-01 cümlesi PROJECT_LOG §11 |
| 6 · O3f | Faz10.3 host | `H3`: temizlik betiği, fixture, iki belge; tahmin ≈ 210k | 6 · O3b | done | `Window 6 O3f: host cleanup script for Faz10.3` (`git log --grep '^Window 6 O3f:'`); telefon yok |
| 6 · O3c | Faz10.2, değişmemiş v2.2 | `DEV2A`: F10.2-02, -03, -04; tahmin ≈ 170k | 6 · O3f | done | `Window 6 O3c: unchanged v2.2 bracket for Faz10.2` (`git log --grep '^Window 6 O3c:'`); yayın (a); iki snapshot; sensör bağlı, HAL bağlı değil; erken günlük yok |
| 6 · O3d | Faz10.2, düzenli paket | `DEV2B`: zip kapısı, kurulum, beş mod; tahmin ≈ 190k | 6 · O3c | done | `Window 6 O3d: edited package and first modes for Faz10.2` (`git log --grep '^Window 6 O3d:'`); yayın (a); beş mod geçti; pencere açık |
| 6 · O3e | Faz10.2, kalan modlar | `DEV2C`: dört mod, `50mp`, reboot, diff; tahmin ≈ 190k | 6 · O3d | done | `Window 6 O3e: remaining modes for Faz10.2` (`git log --grep '^Window 6 O3e:'`); yayın (a); dört mod ve `50mp` reddi; pencere kapandı |
| 6 · O3g | Faz10.3 cihaz | `DEV3`: F10.3-01 ve yazım; tahmin ≈ 170k | 6 · O3e | done | `Window 6 O3g: AGC cleanup bracket for Faz10.3` (`git log --grep '^Window 6 O3g:'`); yayın (a); üçlü tuttu; yazım geçti; pencere kapandı |
| 6 · O3h | Faz10.4 kağıt | `H4`: F10.4-02..09 ve -13; tahmin ≈ 230k | 6 · O3g | done | `Window 6 O3h: tile and WebUI sources for Faz10.4` (`git log --grep '^Window 6 O3h:'`); telefon yok |
| 6 · O3i | Faz10.4 telefon | `DEV4`: F10.4-10'dan sonrası; tahmin ≈ 210k | kapı açık ve `F10.2-04` | blocked | 41140 kapısı kapalı. İlk `pending` bu satır değil |
| 6 · O4 | Sıcak noktalar ve geçitler | `LDG6` → `GATE6`; biten dilimler; tahmin ≈ 190k | 6 · O3h | done | `Window 6 O4: hot spots and gates for the finished slices` (`git log --grep '^Window 6 O4:'`); `:113` `verified`, `IMPL-99`; `:112` kabul tutmadığı için `planned`; `:114` `planned`; bağlam PROJECT_LOG §11 |
| 6 · O5 | Son inceleme ve kapanış | `REV-7` ∥ `SEC-F` → `FIX6` → `GATE6` → `C6` → FF (onay) → push (onay); tahmin ≈ 210k | 6 · O4 | done | `Window 6 O5: final review and closing for Window 6` (`git log --grep '^Window 6 O5:'`); REV-7 P0 0, P1 0, P2 0, P3 1; SEC-F P0 0, P1 0; FIX6 günlük `:1541` 151; GATE6 tabanda; FF ve push bu commit'ten sonra |
| 6+ | K7 = (a) Step 4 dilimleri | `6 · O1` planından sonraki kuyruk; `Faz10.5` en son (§9.2 karar 1) | Pencere 6 | pending | İlk `pending` bu satır. `6 · O5` `done`. `6 · O3i` `blocked`. `Faz10.5` üçü çıkmadan başlamaz |

Her faz §0'daki aşamalarla yürür; bir fazın aşama satırları o fazın `O1` planında eklenir. Pencere 3'ün `O0` ve `O1` satırları 2026-11-15'te bütçe kuralıyla, `O2a`–`O5` satırları aynı gün `3 · O1` planıyla (§7.2) eklendi (§0 adım 9). Pencere 5'in `5`, `5 · O0` ve `5 · O1` satırları 2026-11-19'da `5 · O0` kapanışında eklendi; `5+` satırı `6+` oldu. `5 · O2`–`5 · O5` satırları aynı gün `5 · O1` planıyla (§9.2) eklendi.

Pencere 6'nın `6`, `6 · O0` ve `6 · O1` satırları 2026-11-24'te `6 · O0` kapanışında eklendi. `6 · O2a`–`6 · O5` satırları aynı gün `6 · O1` planıyla (§9.5) eklendi. Koşu sırası `O2a`, `O2b`, `O3a`, `O3b`, `O3f`, `O3c`, `O3d`, `O3e`, `O3g`, `O3h`, `O4`, `O5`'tir. `6 · O2a`, `6 · O2b`, `6 · O3a`, `6 · O3b`, `6 · O3f`, `6 · O3c`, `6 · O3d`, `6 · O3e`, `6 · O3g`, `6 · O3h`, `6 · O4` ve `6 · O5` `done`. `6 · O3i` `blocked` durur. İlk `pending` `6+`'tır. `Faz10.2` kabulü tutmadı; `:112` `planned` kaldı. `Faz10.3` kapandı (`:113` `verified`). `Faz10.4` telefon yarısı kapalıdır. `Faz10.5` başlamaz.

## 2. Kararlar (2026-11-13)

| Kimlik | Konu | Karar | Ledger kaydı (Pencere 1) |
|---|---|---|---|
| Depo taşıma | `origin` | Özel `ahmetxa/ishtar_cam_modes`; 62 commit aynı hash'lerle | `DEC-27` |
| K2 | ROM derleme | Bırakıldı. Telefon HyperOS 4'te; 2026-11-13'te gözlendi (ROM 2026-09-23 derlemesi) | `DEC-28` |
| Konusuz | `DEC-28` ile | `DEC-07`, `DEC-08`, `DEC-22`, `DEC-24`, `DEC-25`, `DEC-26` | §8 notları |
| K1 | `Kullanim.txt` | (b) Bir sonraki sürümde düzeltilir | `DEC-29` |
| K5, K6 | Üç ROM deposu | Silinecek; silmeyi kullanıcı yapar. 2026-11-13 ölçümünde üçü de duruyor | `DEC-30` |
| K8 | Probe snapshot'ındaki cihaz kimlikleri | A: push'tan önce redaksiyon; push edilmemiş üç commit yeniden kuruldu. Geçmişi yeniden yazmama kuralına (`NEXT_PROMPT.md` §6 madde 16) kayıtlı, tek seferlik istisna | `DEC-31` |
| K7 | Projenin HyperOS 4'teki yönü | (a) Modülü HyperOS 4'e uyarla | `DEC-32` |
| K3 | Kernel iddiası | Düştü; `docs/rom-build-device-notes.md:79-84`'teki açık girdi kapanır | IMPL-96 satırı |
| K4 | Temizlik | Uygulandı (beş öğe, Ek A `K4`) | IMPL-96 satırı |
| K9 | 50MP HAL katmanının HyperOS 4 HAL'inde (`2a955e68…`) yeniden türetilmesi | **Hayır, şimdilik (2026-11-15, `3 · O0`):** HAL katmanı HyperOS 4'te kapalı kalır, sensör katmanı sürer; ileride yeniden açılabilir (§7, soru 1) | `DEC-33` (koşu 21 yazar) |
| Push | `main` ve `integrate/impl-96` | **Yapıldı (2026-11-15, ayrı onaylarla):** iki ref de C2 (§1; PROJECT_LOG §11). Takip commit'i de aynı gün `main`'e ileri sarıldı ve push edildi (reflog; `W3OPN`, §7.1) | — |
| Pencere 2 planı | Görevler, sıra, kapsam | Onaylandı (2026-11-14, "onaylıyorum"); kararlar §6.1 | — |
| Döngü | Oturum yapısı | Pencere 2'de her aşama ayrı oturumda (`O0`+`O1` birlikte); Pencere 3'ten itibaren bağlam bütçesiyle (§0 adım 9, Onay 3); kapanışta `NEXT_PROMPT.md` ve yerel commit sorulmadan; FF ve push ayrı onay; beklenmedik durumda sade soru (§0) | — |

## 3. Her pencerede geçerli kurallar

**Roller.**
- **Orkestratör (ana oturum):** plan, dağıtım, entegrasyon, doğrulama ve commit. Sıcak noktalar yalnız onundur: `Planner-docs/Planing-Ledger.md`, `Main-Planing.md`, `Sub-Planing-Index.md`, `Sub-Planing-Audit.md`, `Project-Ontology.md`; `CHANGELOG.md`; sürüm yerleri (`ishtar-cam-modes/module.prop`, `customize.sh`); üretilen `docs/release-manifest.md`; `.gitignore`, `.gitattributes`; `snapshots/` (kanıt, düzeltilmez); bu dosya; tüm git işlemleri.
- **Alt ajanlar:** Görev metni kendi kendine yeter (hedef dosya yolları, değişiklik, kabul kriteri, yasak alanlar). Ajan yalnız sahip olduğu dosyaya yazar; başka bir dosyada sorun görürse düzeltmez, raporlar. Doğrulayıcı, test ya da format çalıştırmaz. Dönüşte şu blok zorunludur: `status`, `changed_files`, `acceptance` (kriter / karşılandı mı / kanıt), `contract_deviations`, `open_issues`. Sıcak noktalar için yalnız taslak üretir (`local://…`).
- Aynı anda en fazla 4 uygulama ajanı çalışır. `task` aracında `isolated` ve `outputSchema` yok; yalıtım ayrık dosya sahipliğiyle sağlanır. `librarian` ve `designer` ajanları bu ortamda yok.
- **Adlandırma:** Görev kimlikleri (`W1`–`W6`, `T3`, `I1`, `REV`, `SEC`; Pencere 2 için ayrıca `K0`, `SEC-A1`–`SEC-A3`, `SEC-B`, `REV-1`–`REV-3`, `I2a`, `I2b`, `GATE`, `FIX`, `FF`, `RID`, `PUSH`, `LSR`), aşama kimlikleri `O0`–`O5` ve Ek A olgu kimlikleri (`G`, `D`, `V`, `REL`, `T3`, `TRAP`, `M1`, `E`, `AUD11`, `OPN`; A.6'da `OPN2`, `G4b`, `G8b`, `L653`, `LSH`, `SH8`, `CDATE`, `RID0`, `SEC0`, `SMK-O`, `O2`'de eklenen `O2OPN`, `G8c`, `G1b`, `CLOG`, `LMAP`, `C1MAP`, `O3`'te eklenen `G12b`; sonraki aşamaların açılış ölçümleri `O3OPN` biçiminde) yalnız bu plana aittir. Main-Planing risk kimlikleri `R1`–`R12`, kararlar `K1`–`K9` ve `DEC-NN`, kontrol listesi `C-NN`, ClaudeQB `Faz n.m` / `Fn.m-NN` ile karışmasın diye böyle seçildi (önceki oturumun `R21` → `RUN21` düzeltmesiyle aynı gerekçe); `K0` bir görev kimliğidir, karar değildir. Ek A'daki `K3` ve `K4` satırları ise karar etiketlerini bilerek yeniden kullanır; plana özgü değildir. `C1` ve `C2` faz kapanış commit'leridir; Pencere 2'nin aşama commit'leri başlıklarıyla anılır (§6.4).
- **Adlandırma, Pencere 3 (2026-11-15, §7.2):** görev kimlikleri `PRB`, `ST1-R`, `ST1-D`, `ST1-A`, `ST1-W`, `ST2-R`, `ST2-K`, `SP1`–`SP5`, `CPa`, `CPb`, `I3a`, `I3b`, `GATE3`, `REV-4`, `SEC-C`, `FIX3`, `DEL3` (silinecek depoların ölçümü; `RID` Ek A.5 anlamında kalır); faz kapanış commit'i `C3`. Olgu kimlikleri `W3OPN`, `W3O1OPN`, `W3F01`–`W3F32`, `W3P01`–`W3P04`. `PRB` komutları `PRB1`–`PRB10` (`C1`–`C3` commit'leriyle karışmasın diye); `S1`–`S7` scout adlarıdır.
- **Adlandırma, Pencere 4 (2026-11-16, §8.1):** olgu kimlikleri `W4OPN`, `W4F01`–`W4F27`; `S1`–`S3` scout adları, `S3-01`–`S3-32` S3'ün madde numaralarıdır; S1'in dilim etiketleri (`cov-a`–`cov-d`, `rdy-a`, `rdy-b`, `sec-a`) öneridir. Görev kimliklerini ve faz kapanış commit'inin adını `4 · O1+O2` seçer.
- **Adlandırma, Pencere 4 görevleri (2026-11-17, §8.2):** `CT4` (kontrat), `cov-a`–`cov-d`, `rdy-a` (`Faz10.1`–`10.5`), `sec-a` (reviewer çalışmaları; S1 etiketleri), `PAT4` (desen taraması), `FND-a`, `FND-b`, `AUD-D1`–`AUD-D3`, `AUD-W`, `GATE4`, `REV-5`, `SEC-D`, `FIX4`, `DEL4` (`FF`, `RID`, `PUSH`, `LSR` Ek A.5 anlamında); faz kapanış commit'i `C4`. Olgu kimlikleri `W4O1OPN`, `W4O1P01`, `W4O1P02`. Reviewer'ın geçici bulgu kimliği `<çalışma>-NN` (ör. `cov-a-01`); kalıcısı `AUDIT-FIX-58`'den (`4 · O2`). `4 · O2` (§8.3, Ek A.8) ekledi: olgu kimlikleri `W4O2OPN`, `W4O2P01` (`PAT4` kalibrasyonu), `W4O2P02` (çalışma baytları); desen kimlikleri `PAT4-S1`–`S8`, `PAT4-R1`–`R6`; `PAT4`'ün geçici kimliği `PAT4-<desen>-NN`.
- **Adlandırma, Pencere 5 (2026-11-19, §9.1):** olgu kimlikleri `W5OPN`, `W5F01`–`W5F30`; `S1`–`S3` scout adları (S1 kuyruk, bulgular ve Audit §14; S2 `Faz10.1`; S3 bağımlılık haritası). Görev kimliklerini ve faz kapanış commit'inin adını `5 · O1` seçer.
- **Adlandırma, Pencere 5 görevleri (2026-11-19, §9.2):** `CT5` (kontrat), `PRB-W` (prob yazarı), `PRB-R`, `PRB-S` (prob incelemeleri), `PRB-F` (düzeltme), `HV5` (host doğrulaması), `DEV5` (cihaz penceresi), `NTS-W` (not yazarı), `ONT5`, `CMP5`, `LDG5` (sıcak noktalar), `GATE5`, `REV-6`, `SEC-E`, `FIX5`, `DEL5` (`FF`, `RID`, `PUSH`, `LSR` Ek A.5 anlamında); faz kapanış commit'i `C5`. Olgu kimliği `W5O1OPN`; `S4`, `S5` scout adları (S4 `Faz10.1` alt planı, S5 Audit §12–§14). `Faz10.1`'in ledger kaydı `IMPL-97`. `5 · O2` (§9.3) ekledi: olgu kimliği `W5O2OPN`; `S6`–`S8` scout adları (S6 öngörüler, S7 not tüketicileri, S8 host gelenekleri); görev blokları Ek A.9.1–A.9.6.
- **Adlandırma, Pencere 6 görevleri (2026-11-24, §9.5):** `CT6a` ve `CT6b` kontratı yazar. `IDX6` yalnız Index `:165` ve `:192`. `H2` yalnız `setmode.sh`. `H3` temizlik betiği ve iki belge. `H4` Faz10.4 kağıt işi. `DEV2A`, `DEV2B`, `DEV2C` Faz10.2 cihaz pencereleri. `DEV3` Faz10.3 cihazı. `DEV4` Faz10.4 telefon yarısı, kapı kapalı. `LDG6`, `GATE6`, `REV-7`, `SEC-F`, `FIX6`, `DEL6`. `FF`, `RID`, `PUSH`, `LSR` Ek A.5 anlamında kalır. Faz kapanışı `C6`. Olgu kimliği `W6O1OPN`. `6 · O2a` (§9.6) ekledi: olgu kimliği `W6O2aOPN`; `H2` görev metni Ek A.10. `6 · O2b` (§9.7) ekledi: olgu kimliği `W6O2bOPN`; `H3` görev metni Ek A.11; `H4` görev metni Ek A.12.
- **Ledger numaraları, Pencere 6:** bittiğinde `IMPL-98` `Faz10.2`, `IMPL-99` `Faz10.3`, `IMPL-100` `Faz10.4` (telefon yarısı da biterse). `6 · O1` ledger satırı yazmaz.

**Geçitler** (fazın belirttiği aşamada bir kez, orkestratör; Pencere 2'de `O4`, düzeltme olursa `O5`'te yeniden):
- `py -3 C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/scripts/validate_planner_docs.py --root . --mode all` → çıkış 0, `error_count=0`, `warning_count=1` (`step4_has_nonblocking_warnings=P2:6,P3:49`), `audit_status=PASS_WITH_WARNINGS`, `p0_findings=0`, `p1_findings=0`, `subplan_count=47`, `index_reference_count=47`, `phase_folder_count=10`, `secret_findings=0` (12. denetim tabanı, `4 · O4` `GATE4`, 2026-11-19, S3-32; önce koşu 21'in `P2:1,P3:9`'u). `step2`, `step1`, `step3-preflight` `--strict`: bulgu yok, çıkış 0. `--mode step3` çıkış 0; `--strict` ile yalnız aynı uyarının `strict_warning`'i, çıkış 1. Kimlik taraması (Ek A.5) PASS, `prose_mentions=28`.
- Aynı komut `--mode step4 --strict` ile: yalnız bilinen `strict_warning` hatası (baseline, regresyon değil); `execution_queue_state=READY`, kuyruk başı `Faz10.1`.
- `py -3 scripts/build-release.py --self-test` → `SELF-TEST: PASS`, VAL-BUILD2 sha256 `407fb9be180d96ff0fc6d409d27ad35d4b3de10e0ea3dea8e53a1daee33cb2e0`. Bayraksız çalıştırma `dist/` zip'ini ve `docs/release-manifest.md`'yi yeniden yazar; sürüm prosedürü dışında çalıştırılmaz.
- Dokunulan dosyalarda bayt kontrolü (CRLF/LF sayısı, NUL) ve tablo boru sayıları; `git diff --stat` ile sahiplik kontrolü.

**Bayt kuralları.** Ledger, `Main-Planing.md` ve `Autopsy.md` CRLF; diğer her şey LF. Satır sonu dönüştürme yapılmaz. `Project-Ontology.md`'de 2 NUL bayt var; grep orada sessizce sonuç vermeyebilir. CRLF bir dosyada ilk `edit`ten sonra bayt sayımıyla CRLF'nin korunduğu doğrulanır; korunmuyorsa durulur. Ledger satırları 1–9 KB'tır (en büyüğü ≈ 8,8 KB): değişen satır baştan sona yeniden yazılır, uygulamadan sonra her değişen satır için difflib ile "yalnız ekleme" kontrolü yapılır (kopyalama hatasını yakalar). Bilinen tek istisna, IMPL-96'da beş §4 satırının `Updated At` hücresidir.

**Gizlilik.** Probe snapshot'ının redaksiyondan önceki IMEI ve `persist.sys.miui.sno` değerleri hiçbir dosyaya, rapora ya da mesaja yazılmaz; kontroller maskeli yapılır. Redaksiyonsuz özgün yalnız depo dışındaki `../ishtar-arsiv/impl-96-unredacted.bundle`'da ve yerel reflog'da durur. Başka cihazların seri numaraları kayda geçmez.

**Git.** Aşama kapanış commit'i beklenmedik durum yoksa onay sorulmadan atılır (§0 adım 4; kullanıcı kararı, 2026-11-14); mesaj fazı ve aşamayı adlandırır. Başka her commit kullanıcı onayıyla atılır. `main`'in fast-forward'ı ve her push ayrı onay ister. Geçmiş yeniden yazılmaz; K8 tek kayıtlı istisnadır. Push yalnız açık refspec ile yapılır: `git push origin main integrate/impl-96`; `--all` ve `--mirror` asla. Push'tan sonra `git ls-remote origin` ile hash karşılaştırılır. Geçmiş GitHub MCP dosya araçlarıyla gönderilmez.

**Cihaz.** Her adb komutu `platform-tools/adb.exe -s dc27e5d0` ile; betikler `ANDROID_SERIAL=dc27e5d0 MSYS_NO_PATHCONV=1` ile çalışır (`smoke.sh`'in `-s` seçeneği yok; `-o` yalnız ad alır). Ajan yalnız salt-okunur komut çalıştırır. Kurulum, mod değiştirme, deklanşör, izin diyaloğu gibi fiziksel eylemler kullanıcıdadır ve onay ister. Her cihaz değişikliği `smoke.sh` ile önce ve sonra ölçülür; yalnız `BEGIN COMPARABLE`…`END COMPARABLE` karşılaştırılır.

**Dil.** Kullanıcıyla Türkçe. `Planner-docs/`, `docs/`, `README.md`, `UNTRACKED-BY-DESIGN.md` İngilizce. `PROJECT_LOG.md`, `NEXT_PROMPT.md` ve bu dosya Türkçe; Ek A İngilizce (İngilizce ledger metnine kaynaklık eder).

## 4. Pencere 0 — Keşif, plan, sözleşme

**Durum:** done.

- **O0 keşif:** Dört paralel scout (`LedgerMap`, `PlanDocsMap`, `ModuleMap`, `DocsFactCheck`). Git, GitHub, yedek kopyalar ve telefon salt-okunur ölçüldü; doğrulayıcı ve self-test baseline'da. Olgular Ek A'da, kapsam dışı bulgular §10'da.
- **O1 plan:** Kullanıcı onayladı. "Her pencere bir faz" yapısı kullanıcının isteğidir.
- **K8 = A:**
  - Redaksiyonsuz dal ucu depo dışına yazıldı: `../ishtar-arsiv/impl-96-unredacted.bundle` (77.094 B; sha256 `b9fa9c5cd5d0ae78f9f051ab62ecbfc2d9b2fa2fecd33f40247ef88bf58f6cd3`; `git bundle verify` geçti; önkoşulu `7fa0a51`).
  - Dal `main` üzerinde yeniden kuruldu: `37edb5f` → `70946ff` (probe'da yalnız satır 42, 190 ve 191 `<redacted>`); `6a20999` → `03b0898` ve `fcceaab` → `775b321` (içerik birebir aynı). Eski uca göre ağaç farkı yalnız bu üç satır.
  - Maskeli tarama: tüm ref'lerden erişilebilen geçmişte ve izlenen dosyalarda üç değer 0 kez geçiyor (önce: üçü de yalnız `37edb5f`'te birer kez). Adlandırılmış yedek dal yok.
- **Geçitler:** Doğrulayıcı ve self-test baseline'da.

## 5. Pencere 1 — IMPL-96 uygulaması

**Hedef:** 2026-11-13 oturumlarının ledger kaydı (IMPL-96) ve O2 kapsamındaki belge kaymaları; tek commit C1.
**Önkoşul:** Pencere 0 `done`; ağaç temiz; dal `integrate/impl-96`. Açılışta silinecek depolar `gh api repos/ahmetxa/<ad>` ile yeniden ölçülür (404 = silindi) ve IMPL-96'ya ölçüldüğü hâliyle yazılır.
**Girdi:** Ek A (olgular, DEC metinleri, ledger çapaları ve gelenekleri). Ek A'daki satır numaraları 2026-11-13 ağacına aittir; her düzenlemeden önce yeniden doğrulanır.

| # | Ajan | Hedef ve kapsam | Yazma yetkisi | Kabul kriteri |
|---|---|---|---|---|
| W1 | task `LedgerDraftA` | §5 IMPL-96 satırı. §6 notları: `:527` depo, `:529` v2.2/13, `:531` cihaz (HyperOS 4, modül kurulu değil), `:541` derleme bırakıldı | yalnız taslak `local://impl96-draft-a.md` | §5 satırı 7 boru, `## 6.` başlığına bitişik; her ekleme "çapa + konum + metin"; yalnız Ek A olguları; İngilizce |
| W2 | task `LedgerDraftB` | §4: Faz6.1, 7.2, 7.3, 8.1, 8.3 hücrelerine tarihli not (durumlar değişmez; `Updated At` 2026-11-13; 11. denetim 2026-09-14'te yapıldı; `:101`'deki "tenth audit" ifadesine düzeltme notu; Faz7.2 `Run ID`'ye eksik `IMPL-94`). §7: yeni üst girdi; `:564` tetikleyicisi ateşlendi; `:549`, `:551`, `:553`, `:555`'teki "outstanding" notlarına kapanış notu. §8: `DEC-27`…`DEC-32` satırları; `DEC-01`'e `Previous status, kept:` biçiminde not; altı karara konusuz notu. **Hepsi ekleme biçiminde:** başlık ya da var olan metin yeniden yazılmaz; `Updated At` dışında hiçbir hücre değiştirilmez | yalnız taslak `local://impl96-draft-b.md` | §4'te 10, §8'de 7 boru; sözlük dışı durum değeri yok; her çapa dosyada bir kez geçiyor |
| W3 | task `ReadmeDrift` | `README.md`: §5.1'deki W3 tablosu | `README.md` | Yalnız tablodaki yerler; LF; İngilizce; yalnız Ek A olguları |
| W4 | task `UntrackedDrift` | `UNTRACKED-BY-DESIGN.md`: §5.1'deki W4 tablosu | `UNTRACKED-BY-DESIGN.md` | W3 ile aynı |
| T3 | orkestratör | `-o snapshots/<…>` → `-o <…>` | `docs/release-checklist.md:165`, `docs/agc-12mp-configuration.md:202` | Yalnız bu iki satır |
| I1 | orkestratör | W1 ve W2 taslaklarını ledger'a `edit` ile uygula | `Planner-docs/Planing-Ledger.md` | CRLF=LF, NUL=0; satır sayısı 644 + eklenenler; değişen satırlarda difflib yalnız ekleme gösterir (istisna: beş §4 satırının `Updated At` hücresi); doğrulayıcı baseline'da; `--word-diff` yalnız beklenen değişiklikleri gösterir |
| REV ∥ SEC | reviewer ∥ security-reviewer | C1 adayı diff: olgu doğruluğu (Ek A, snapshot'lar), biçim, kapsam taşması; sır, kimlik, sunucu adresi | salt-okur | P0/P1 yok. Varsa ledger'ı orkestratör, diğer dosyaları düzeltici task düzeltir; geçitler yeniden çalışır |

**Sıra:** W1 ∥ W2 ∥ W3 ∥ W4 (ve T3) → I1 → geçitler → REV ∥ SEC → düzeltmeler → kapanış.
**Kapanış (§0.4):** tek commit C1 `IMPL-96: repository move, ROM-build retirement, HyperOS 4 baseline`: ledger, `README.md`, `UNTRACKED-BY-DESIGN.md`, `docs/release-checklist.md`, `docs/agc-12mp-configuration.md`, bu dosya (§1'de Pencere 1 `done`, C1 başlığıyla), `PROJECT_LOG.md` (§11'e kısa girdi) ve Pencere 2 için yeniden yazılan `NEXT_PROMPT.md`. Onayla commit edilir.

### 5.1 W3 ve W4 hedef tabloları

Yerler alıntılanan metinle bulunur (satır numaraları 2026-11-13 ağacına aittir). Hedef metin İngilizce yazılır; olgular Ek A'dadır (kaynak sütunu).

**W3 — `README.md`**

| Yer | Şu an | Hedef | Kaynak |
|---|---|---|---|
| :3-5 | "… and an AOSPA Android 16 track." | Cümle kalır; eklenir: Android 16 izi 2026-11-13'te bırakıldı (`DEC-28`); telefon HyperOS 4'te ve projenin hiçbir modülü kurulu değil | A.1 DEC-28; D1, D7 |
| :18 | "Source at v2.1 / versionCode 12." | "Source at v2.2 / versionCode 13." | REL |
| :19 | "Standalone module symlinking `aon_front.pb` into `/vendor`." | Modül `/vendor/lib64/camera`'yı kopyalar, `aon_front.pb`'yi ekler ve dizini bind-mount eder; dosya zaten varsa çıkar (HyperOS 4 bunu kendisi sağlıyor) | E3, D6 |
| :20 | "two smali sources, the experimental HAL patch table, and the reproduction recipe" | Gerçek içerik | E4 |
| :24-30 Documentation | Kök belgeler için satır yok; `docs/` satırı iki dosya sayıyor | `PROJECT_LOG.md`, `NEXT_PROMPT.md`, `ORCHESTRATION_PLAN.md` (Türkçe süreklilik belgeleri) ve `CHANGELOG.md` (modül sürüm notları) satırları; `docs/` = 18 belge (biçim, prosedür, kanıt, runbook) | E5 |
| :75-81 sürüm tablosu | v2.1 "Most recent, and currently installed on device `dc27e5d0`…" | v2.1 → v2.2 ile aşıldı. Tablo altına: `dist/` (`*.zip` ile dışlanır) `scripts/build-release.py` çıktılarını tutar: v2.2 (AOSPA A15'e IMPL-81 ile kuruldu) ve kökteki v2.1 zip'inden farklı bir IMPL-76 v2.1 derlemesi; HyperOS 4'te proje modülü kurulu değil | REL, E6, D7 |
| :142 | "`scripts/` … `smoke.sh`, the read-only device state snapshot." | `build-release.py` (deterministik sürüm derleyici, `--self-test`) eklenir | ModuleMap; V3 |
| :143 | "`<UTC yyyymmdd-HHMM>__<subplan>__<label>.txt`" | Ad, operatörün yazdığı saati taşır ve güvenilmez (bazı dosyalarda UTC, bazılarında UTC+3); başlıktaki `taken` satırı UTC'dir ve esastır (inceleme düzeltmesi; ilk hedef yalnız "UTC+3" diyordu) | E7 |
| :144 | "`common_clone.log`, `kernel_clone.log` … clone logs, 32 and 86 bytes." | Satır kaldırılır (2026-11-13'te silindi, K4; içerik `PROJECT_LOG.md` §2.1'de alıntılı) | K4, E11 |
| :148+ Orientation | Okuma `Planner-docs/` ile başlıyor | Önce `NEXT_PROMPT.md` → `ORCHESTRATION_PLAN.md`, sonra var olan liste | plan §0 |
| :186 Exclusions | `snapshots/` dışlanmış gibi yazılmış | Satır kaldırılır: `snapshots/` izleniyor (`FIND-2.2-03`) | E13 |
| (yok) remote | README deponun remote'unu hiç anmıyor | Tek cümle: remote, özel GitHub deposu `ahmetxa/ishtar_cam_modes` (`DEC-27`); push yalnız açık refspec ile | G3, E12 |

**W4 — `UNTRACKED-BY-DESIGN.md`**

| Yer | Şu an | Hedef | Kaynak |
|---|---|---|---|
| :9-10 | "Faz 1.6 … may absorb this content into the root README. Until it runs, this file is the record." | Faz 1.6 çalıştı (verified, 2026-08-30); `README.md` dışlamaları özetler; bu dosya ayrıntılı kayıt olarak kalır | E1 |
| :36 | "The tracked set is 84 files." | 84, Faz 1.1 rakamı olarak kalır; yazım anında `git ls-files \| wc -l` ile ölçülen sayı ve tarihi eklenir | G12 |
| :38-41 | "`common_clone.log` records that the `common_sm8550` clone failed (`fatal: …`)" | `fatal:` satırı `kernel_clone.log`'daydı; `common_clone.log` yalnız `Cloning into 'common_sm8550'...` içeriyordu; ikisi de (hiç izlenmedi) 2026-11-13'te silindi (K4); içerik `PROJECT_LOG.md` §2.1'de | K4, E11 |
| :61 | "Rebuild from the tagged tracked source. **Faz 1.2 audits these five archives …**" | Bayt bayt yeniden üretilemez: geçmiş v2.1'de (`ff6934e`) başlar, v1.0/v1.9/v2.0'ın kaynağı depoda yok; `scripts/build-release.py` yalnız `ishtar-cam-modes`'u paketler ve `dist/`'teki v2.1 derlemesi (IMPL-76) kökteki arşivden farklıdır; etiket yok; arşivler saklanır. Faz 1.2 denetimi temiz kapandı (`DEC-05`, IMPL-02, 2026-08-24). İnceleme düzeltmesi: ilk hedef "izlenen kaynaktan `scripts/build-release.py` ile derlenir" diyordu | E2, E6, E8; `git show ff6934e:ishtar-cam-modes/module.prop` → `version=v2.1`; `scripts/build-release.py:50` (`MODULE_DIR`), 2026-11-13 |
| :63 | "Transient tooling output. Not needed; content quoted in section 1 above." | 2026-11-13'te silindi (K4); içerik `PROJECT_LOG.md` §2.1'de | K4 |
| :89 | "… is the `Faz 1.2` audit and open decision `DEC-05`." | Yanıtlandı: beş arşivin hiçbirinde keystore yok; `DEC-05` 2026-08-24'te temiz kapandı (IMPL-02) | E2 |
| :128-132 | "This repository is **local-only**. No remote is configured, and adding one is open decision `DEC-01` …" | 2026-09-10'dan beri özel remote (`DEC-01`, IMPL-90: `ahmetxa/ishtar`); 2026-11-13'ten beri `origin` = özel `ahmetxa/ishtar_cam_modes` (`DEC-27`), geçmiş aynı hash'lerle; önce `DEC-05` temizlendi; `snapshots/` tam çözünürlüklü çekimler taşıdığı için remote özel kalır | G3, G4, E9 |
| §4 Regenerable Module Artifacts | `ishtar-cam-modes/candidates/*.bin` için satır yok | Satır eklenir: Faz 5.1 aday blob'u (`dcgB-m0-12bit.bin`), `ishtar-cam-modes/tools/mode0_12bit.py` ile yeniden üretilir; hiçbir mod geçişi kanıtlanmamış bir varyantı seçemesin diye `blobs/` dışında tutulur (`.gitignore:56-58`) | E10 |

## 6. Pencere 2 — Kapanış ve yayın

**Hedef:** Oturum belgelerinin bayat satırlarını temizlemek, push edilecek her şeyi incelemek, NEXT_PROMPT'u koşu 21'e hazırlamak, dalı yayınlamak.
**Önkoşul:** Pencere 1 `done` (C1 var).
**Durum:** `done` (2026-11-14). `O0`+`O1` 2026-11-14'te bitti: üç scout, ölçümler (Ek A.6), keşif envanteri (§6.2); kullanıcı planı varsayılan kararlarla onayladı ("onaylıyorum", 2026-11-14; §6.1). `O2` (K0) 2026-11-14'te bitti: envanter doğrulandı ve 97 maddeye çıktı (§6.5.1, karar 8); W5 kontratı ve `O3` ortak bağlamı §6.5'te; Pencere 3 girdileri §7'de, yeni bulgular §10'da. `O3` 2026-11-14'te bitti: W5 envanterin 97 maddesini karşıladı (96'sı uygulandı, §2.6 maddesi gereği gibi dokunulmadı; tek ajanlı ilk deneme bağlam taşmasıyla bozuk bir düzenleme yaptı ve geri alındı, iş parçalara bölündü); SEC-A1–A3 ve REV-3'te P0/P1 yok; bulgular §10'da, REV-3'ün P2'si `UNTRACKED-BY-DESIGN.md:36`'da düzeltici task ile düzeltildi. `O4` 2026-11-14'te bitti: I2a'nın W5 sahiplik kontrolü geçti, PROJECT_LOG §2.6 güncel aşamaya göre yazıldı, geçitler (V1–V3) taban değerde (Ek A.6 `O4OPN`; PROJECT_LOG §11); iki yeni bulgu §10'da (arama belirsizliği kullanıcı onayıyla takip commit'inde düzeltildi). `O5` 2026-11-14'te bitti: W6 `NEXT_PROMPT.md`'yi Pencere 3 · O0+O1 için yazdı; REV-1, REV-2 ve SEC-B'de P0/P1 yok; P2/P3 bulguları düzeltici task'larla (`PROJECT_LOG.md` 30 satır, `NEXT_PROMPT.md` 14 satır) ve plana işlenerek giderildi; geçitler FIX'ten sonra taban değerde (§1, §10; PROJECT_LOG §11). FF, RID, push ve LSR kapanış commit'inden sonra yapılır; sonuçları Pencere 3 açılışında kaydedilir (§7).
**Güncelleme (2026-11-15):** FF, RID, push ve LSR yapıldı: `origin`'de `main` ve `integrate/impl-96` = C2 (§1; PROJECT_LOG §11). Ardından takip commit'i `Window 2 follow-up: context budget and stage sizing` bağlam bütçesini ekledi (§0 adım 9).
**Sabitler:** Pencere 2 cihaza komut göndermez ve ledger'a yazmaz (`DEC-30` yürütme notu koşu 21'de). Ek A.4 çapaları Pencere 1'e aitti; ledger artık 653 satır (Ek A.6 `L653`, `LSH`).

### 6.1 Kararlar (2026-11-14, kullanıcı onaylı)

| # | Konu | Karar |
|---|---|---|
| 1 | W5 kapsamı | (a) Geniş: plandaki W5 maddeleri ve aynı sınıftan, C1, `03b0898` ve Pencere 1'in sonucu yüzünden eskiyen her şey (§6.2). AOSPA dönemi anlatısı silinmez: şimdiki durum iddiası olan cümle düzeltilir, tarihsel cümleye tarihli not eklenir |
| 2 | Plan §7 | (a) Koşu 21 tuzakları ve keşif düzeltmeleri §7'ye, yeni bulgular §10'a yazılır; yeni sorular Pencere 3'ün açılış sorularına eklenir (K0, `O2`) |
| 3 | İnceleme düzeni | (a) SEC-A1–A3 ve REV-3 `O3`'te W5 ile paralel; REV-1, REV-2 ve SEC-B `O5`'te |
| 4 | C1 bulguları (REV-3) | (a) Ledger bulguları §10'a (koşu 21); öteki dosyalardaki bulgular düzeltici task ile sonraki kapanış commit'ine; amend yok |
| 5 | Kimlik kontrolünün yorumu | (a) Değer taşıyan satır (`[anahtar]: [değer]`, `anahtar=değer`, `anahtar: değer`) `<redacted>` olmalı; anahtarı yalnız düzyazıda anan satır sayılır ve raporlanır ama hata sayılmaz (Ek A.5) |
| 6 | Sonuç cümleleri | Yalnız sonuç varken yazılır: I2a (`O4`) o anda bilinen olguları, I2b (`O5`; FIX ve GATE'ten sonra, C2'den hemen önce) geçit değerlerini ve SEC/REV hükümlerini yazar. I2b farkı ayrıca bayt/boru kontrolünden ve kimlik taramasından geçer (danışman notu, 2026-11-14) |
| 7 | Aşama döngüsü | §0. `NEXT_PROMPT.md` her aşama sonunda yeniden yazıldığı için koşu 21 devri (W6) `O5`'e taşındı ve C2'ye girer |
| 8 | K0'ın envantere eklediği 15 yer (`O2`) | (a) Ekle: W5 hepsini düzeltir (kullanıcı, 2026-11-14, "ekle"; öteki seçenekler: yalnız mekanik olanlar (kayan satır numaraları ve "commit edilmedi") ya da hiçbiri; §6.5.1) |

### 6.2 Keşif envanteri (`O0`, 2026-11-14, ağaç `9ee505f`)

W5'in `PROJECT_LOG.md` iş listesi. Yerler alıntıyla bulunur; satır numaraları `9ee505f` ağacına aittir (PROJECT_LOG §1–§10 o günden beri değişmedi, `O2OPN`). K0 (`O2`, 2026-11-14) listeyi betikle ve iki salt-okur scout'la doğruladı, düzeltti ve kullanıcı onayıyla genişletti (§6.5.1); `O2`'de eklenen satırlar "(K0)" ile işaretli. Alıntılar “…” içindedir; "satır çapası" satırı bulur, "satır içi" alıntı yalnız o satırda aranır. Son sütundaki kimlikler Ek A.1, A.2 ve A.6'dadır. §2.6 ve §11'e W5 dokunmaz (§0 adım 4).

| Yer | Şu an (alıntı) | Güncel olgu → hedef | Kaynak |
|---|---|---|---|
| §1 `:9` | “Bu belgedeki ölçümlerin hepsi telefonda AOSPA Vauxite (Android 15) ve KernelSU Next varken yapıldı”; “**2026-11-13 kullanıcı beyanı (ölçülmedi):**” | Şimdiki durum iddiası: "hepsi" yerine 2026-11-13'ten önceki ölçümler (AOSPA Vauxite, KernelSU Next ve "(DEV §2-3)" kalır); HyperOS 4 2026-11-13'te gözlendi ve aynı gün salt-okur ölçüldü (`70946ff`, §2.3; ROM, kernel 5.15.215 ve KernelSU dahil). Etiketteki "(ölçülmedi)" kalkar; "Çinli bir geliştiricinin portu" kullanıcı beyanı olarak, "ROM derleme fikri bırakıldı" kullanıcı kararı (`DEC-28`) olarak kalır | D1–D3, OPN, G2, A.1 |
| §1 `:15` | “İkisi de herkese açık; henüz hiç derlenmedi” | Yalnız "henüz hiç derlenmedi" değişir: hiç derlenmedi; derleme 2026-11-13'te bırakıldı (`DEC-28`); iki depo silinecek (`DEC-30`) ve `O3OPN` ölçümünde duruyorsa öyle yazılır. "İkisi de herkese açık" doğru, kalır | A.1, G8b, G8c, O3OPN |
| §1, §2.3 `:14`, `:127`, `:131`, `:132` | “L:638”; “L:640”; “L:642” | `L:647`; `L:649`; `L:651` | LSH, LMAP |
| `:3`, §2 `:43` | “Durum tarihi **2026-11-13**”; “## 2. Şu an neredeyiz (2026-11-13)” | Yazım tarihi | — |
| `:5` (K0) | “`Ö13` bu oturumun 2026-11-13 ölçümü” | Belge sonraki oturumlarda düzenlendiği için "bu oturumun" → "2026-11-13 oturumunun"; yeni ölçümler `Ö13` ile değil, tarihleriyle etiketlenir (§6.5.2) | — |
| §2.1 `:46` | “**Dal ve commit'ler (2026-11-13 oturum sonu):**”; “sonra C0 (`ORCHESTRATION_PLAN.md`'yi ekleyen commit)” | Etiket yazım tarihine çekilir. C0 `b603516`, C0 takip commit'i `c2abd46`, C1 (ilk anılışta başlığıyla) ve Pencere 2 aşama commit'leri (başlıklarıyla); commit sayıları `O3OPN`'den. Satırdaki "`main` 63 commit" ve "Etiket yok" doğru | G2, G4b, CLOG, O3OPN |
| §2.1 `:47` | “`DEC-27` atandı; ledger'a Pencere 1'de yazılır” | Ledger §8 `:605` | L653, LMAP |
| §2.1 `:49` | “`7fa0a51` ve `integrate/impl-96` dalı push edilmedi. Push Pencere 2'de karara bağlanır” | Yazım anında doğru: yalnız tarihlenir (`O3OPN`) ve push'un `2 · O5`'te, C2'den sonra ayrı onayla yapılacağı eklenir (plan §0 adım 5). Push'tan sonraki güncelleme Pencere 3 açılışında (§7) | G4b, O3OPN, A.5 |
| §2.1 `:52` | “Ölçüm (2026-11-13, `gh api`): üç depo da hâlâ var.” | `O3OPN`'deki ölçüm (UTC zamanı ve sonuç); önceki ölçümler 2026-11-14T07:23:21Z ve 10:03:48Z, üçü de 200. I2a yeniden ölçer | G8b, G8c, O3OPN |
| §2.1 `:54` | “- 344 izlenen dosya.” | `O3OPN`'deki sayı ve tarihi (örnek biçim "350 izlenen dosya (YYYY-AA-GG)"); `:53`'teki "(Ö13)" etiketi `:55`–`:57` için kalır | G12, OPN2, O3OPN |
| §2.1 `:60` | “Ledger 11. denetimi hâlâ "outstanding" sayıyor; düzeltmesi IMPL-96'da.” | Cümlenin tamamı şimdiki durum iddiası: IMPL-96 notları yazıldı (ledger `:100`, `:552`, `:554`, `:556`, `:558`); notsuz kalanlar `:51`, `:57`–`:60`, `:589` (§8 `:783`) | LSH, LMAP |
| §2.1 `:61` | “IMPL satırı hâlâ yok (IMPL-96)” | IMPL-96 satırının (4). maddesi kaydediyor (ledger `:525`) | L653, LMAP |
| §2.1 `:59` (K0), `:63`, `:64` | “**Commit durumu (2026-11-13):**”; “son sürüm C0'dadır”; “5. C0 (`ORCHESTRATION_PLAN.md`, bu günlük ve `NEXT_PROMPT.md`'yi taşıyan commit) işlendi” | Etiket yazım tarihine çekilir; C0 = `b603516`; bu günlüğün ve `NEXT_PROMPT.md`'nin sonraki sürümleri `c2abd46`, C1 ve Pencere 2 aşama commit'lerinde (dosya listeleri CLOG'da). Aynı cümle §2.6 `:237`'de de var; W5 ona dokunmaz | G2, CLOG |
| §2.1 `:67` | “(47 commit, 225 dosya, remote yok) bayattır (§8)” | Kısmen düzeldi: ledger `:528`'deki IMPL-96 notu remote'u ve commit sayılarını yazıyor, dosya sayısını yazmıyor (§8 `:784`) | LSH, LMAP |
| §2.2 `:83` | “cihazda kurulu v2.2 ile bayt-özdeşliği bozar” | Yalnız "cihazda kurulu" → "yayımlanan" (bayt-özdeşliği gerekçesi yayımlanan v2.2 zip'i için geçerli, `DEC-29`); arkasına tarihli not: v2.2 AOSPA A15'te kuruluydu (IMPL-81), HyperOS 4'te proje modülü kurulu değil | D7, E6, REL, A.1 |
| §2.3 `:98` | “(yamasız APK'da bu anahtar yok)” | Anahtar prefs dosyasında yok; APK'da olup olmadığı ölçülmedi | D9; plan §10 |
| §2.3 `:104` | “(DEV; salt-okur adb; ledger'a işlenmedi)” | Yalnız "ledger'a işlenmedi" değişir: ledger'da IMPL-96 satırının (4). maddesi (`:525`); "DEV; salt-okur adb;" kalır | L653, LMAP |
| §2.4 `:147` | “Ledger §5'te IMPL-01 … IMPL-95 kayıtlı” | IMPL-96 de kayıtlı (`:525`) | L653 |
| §2.4 `:165` | “**Sıradaki numaralar:** `IMPL-96`”; “(Pencere 1'de ledger'a yazılacak)” | Sıradaki `IMPL-97`; `DEC-27`…`DEC-32` ledger'da (`:605`–`:610`; "ayrıldı" da düşer); sonraki `DEC-33` | L653, LMAP |
| §2.4 `:166` | “Pencere 1'de ledger'a işlenecek” | Konusuz notları ledger'da (`:582`, `:583`, `:599`, `:601`, `:603`, `:604`) | A.1, LSH, LMAP |
| §2.5 `:174` | “kayıt `IMPL-96`'da (`DEC-28` atandı; ledger'a Pencere 1'de yazılır)” | Ledger `:606`; §7 üst girdisi `:550` | L653, LSH, LMAP |
| §2.5 `:176` | “L:549”; “L:598-601” | `L:552`; `L:601-604` | LSH |
| §2.5 `:217` | “(PRP:231-246)” | `PRP:239-254` | SH8 |
| §2.5 `:220` | “`DEC-07` açık” | Tarihli not: 2026-11-13'ten beri konusuz (`DEC-28`); `:174` bölümün kalanını tarihsel sayar | A.1 |
| §2.6 `:228`–`:240` | “### 2.6 Bu oturumun durumu (Pencere 0, 2026-11-13)” | W5 dokunmaz; orkestratör `O4`'ten itibaren (I2a) aşama kapanışlarında günceller | §0 |
| §3.1 `:289` | “etkisi `Faz7.3`'te doğrulanacak” | Tarihli not: `Faz7.3` amaçsız (`DEC-28`); durum "implemented" kalır | AUD11, A.1 |
| §3.1 `:292` | “henüz kiralama yapılmadı” | "kiralama hiç yapılmadı; ROM derleme 2026-11-13'te bırakıldı (`DEC-28`)"; gelecek iddiası yazılmaz | A.1 |
| §3.1 `:294` | “kuyruğun başında” | 11. denetimin kuyruğu 2026-11-13'ten beri geçersiz | AUD11 |
| §3.2 `:342` (K0) | “L:357, L:632” | `L:632` → `L:641` (`FIND-3.5-01`, `FIND-4.5-02`); `L:357` değişmez | LSH, LMAP |
| §3.2 `:407` | “IMPL-96 (devam ediyor)”; “Ledger satırı Pencere 1'de yazılacak”; “ledger satırı yazılmadı”; kanıt “§2.6, §11” | IMPL-95 satırının biçiminde: koşu yazıldı (`L:525`, C1 başlıkla); kanıt `L:525`, C1, `snap 20261113-1819` ve `snap 20261113-1821`; sonuç hücresi yalnız Ek A olgularıyla (IMPL-96 kaydı yazıldı; push `2 · O5`'te, depo silme `DEC-30` bekliyor) | L653, LMAP, CLOG, E7, G4b |
| §3.3 `:417` (K0) | “(L:559, L:609;” | `L:562`, `L:618` | LSH, LMAP |
| §3.3 `:440` | “`DEC-26`: `Faz7.2` Scaleway'e taşındı; snapshot kesilmedi; commit edilmedi” | Yalnız "commit edilmedi" için tarihli not: 2026-11-13'te `7fa0a51`'de değiştirilmeden commit edildi; "snapshot kesilmedi" kalır | G1, G1b |
| §3.3 `:454` | “PRP:41, PRP:62” | `PRP:49`, `PRP:70` | SH8 |
| §3.3 `:455` | “PRP:105” | `PRP:113` | SH8 |
| §3.3 `:456` | “`-52/53/54` kapandı, `-55/56/57` yeni açıldı; commit edilmedi” | `:440` gibi: tarihli not, 2026-11-13'te `7fa0a51`'de commit edildi; AUDIT-FIX ifadeleri kalır; isteğe bağlı not: kuyruk 2026-11-13'ten beri geçersiz | G1, G1b, AUD11 |
| §3.5 `:494` | “Dal `main`'deki 62 commit”; “`origin/main`'den sonraki dört commit push edilmedi (§2.1)” | Liste `integrate/impl-96` dalının commit'leridir, eskiden yeniye: ilk 62'si `origin/main`'de (`587e3b5`), `7fa0a51` yerel `main`'in 63.'sü, sonrakiler yalnız dalda; liste `O3OPN`'deki uca kadar; push durumu `O3OPN`'den. "satır sonundaki italik parantezler sonradan eklenmiş nottur" cümlesi kalır | G4b, OPN2, O3OPN |
| §3.5 (yeni gruplar) | — | Son grubun (`**2026-09-14 (2)**`) arkasına: **2026-11-13 (6):** `7fa0a51` *(main)*, `70946ff`, `03b0898`, `775b321`, `b603516`, `c2abd46`; **2026-11-14 (N):** C1, `2 · O0+O1`, `2 · O2` (hash yerine adla). Konular CLOG'dan aynen; HEAD notu yazılmaz; `2 · O3` ve sonrası listeye girmez | CDATE, CLOG |
| §3.5 `:574` | “*(origin/main)*” (`f8a05ca` satırı) | Tarihli not: eski remote'un (`ahmetxa/ishtar`) ucuydu | G6, E9 |
| §3.5 `:577`, `:578`, `:581` | “*(push edilmedi)*” | Not kalkar: `587e3b5`'e kadar hepsi push edildi | G4b |
| §3.5 `:582` | “*(HEAD, push edilmedi)*” | “*(origin/main)*” | G4b |
| §4 `:584` | “## 4. Kararlar (DEC-01 … DEC-26)” | `DEC-01 … DEC-32` | L653 |
| §4 `:586` | “(satır :569–:601;” | §8 başlığı `:572`, satırlar `:576`–`:610` | L653, LSH, LMAP |
| §4 `:588` | “**Açık kararlar (2026-11-13):**”; “Kalan 23 kararın hepsi yanıtlandı ya da kapandı” | Etiket yazım tarihine çekilir. Açık: `DEC-09` (koşullu) ve K9 (henüz DEC yok); `DEC-07`, `DEC-08` konusuz (`DEC-28`); kernel-upstream iddiası düştü (K3); "Kalan 23" → "Kalan 31" (toplam 32 karar); "(fact sheet D2)" → ledger §8 `:576`–`:610` | A.1, K3, L653, LMAP |
| §4 `:592`, `:593` | “– → **AÇIK** (IMPL-92 ile 2026-09-11'de güncellendi)”; “**AÇIK** (kullanıcı); `F8.1-06`/`-07` sonrası kapanır”; “2026-09-13 öneri → **AÇIK**”; “**AÇIK** (kullanıcı); Faz 7'ye bağlı” | Durum hücreleri (ikinci ve dördüncü alıntı) → "konusuz (`DEC-28`, 2026-11-13)"; tarih hücrelerine (birinci ve üçüncü) " → konusuz 2026-11-13" eklenir; kimlik hücrelerindeki kalın kalkar (kalın açık kararı işaretler, `:594`); kaynak `ledger:582`, `:583`. Yalın "**AÇIK**" `:594`'te (`DEC-09`, açık) de geçer; ona dokunulmaz | A.1, LSH, LMAP |
| §4 `:592`–`:617` | `ledger:573`…`ledger:601` hücreleri | Her biri +3; örnek DEC-09 `:584`, DEC-01 `:602`, DEC-26 `:604` | LSH, LMAP |
| §4 `:595` | DEC-01 satırı | Yanıt korunur; tarihli not: 2026-11-13'te depo `ahmetxa/ishtar_cam_modes`'a taşındı (`DEC-27`), eski depo silinecek (`DEC-30`); ledger `:602` | A.1, G3, LSH |
| §4 `:613`, `:615`–`:617` | DEC-22, DEC-24, DEC-25, DEC-26 durum hücreleri | "yanıtlandı…" korunur, arkasına "; 2026-11-13'ten beri konusuz (`DEC-28`)"; `:617`'de `docs/build-environment.md:118-130` → `:126-138` | A.1, SH8, LMAP |
| §4 (yeni satırlar) | — | `DEC-27`…`DEC-32`, `DEC-26` satırının (`:617`) arkasına, §6.5.2 madde 7'deki biçimde; `DEC-30` durumu `O3OPN`'deki ölçümle; `DEC-31` yalnız anahtar adlarıyla | A.1, L653, LMAP, O3OPN |
| §4 `:619` | “ledger'a IMPL-96 ile (Pencere 1) yazılacak” | Yazıldı (`:605`–`:610`) | L653 |
| §4 `:623`, `:624`, `:627`, `:628`, `:629` | “(`DEC-29` atandı; ledger'a Pencere 1'de yazılır)”; “Faz 7/8'i emekliye ayırır (`DEC-28` atandı; ledger'a Pencere 1'de yazılır)”; “`delete_repo` yok; silmeyi kullanıcı yapar (`DEC-30` atandı; ledger'a Pencere 1'de yazılır)”; “(§2.1). Silmeyi kullanıcı yapar (`DEC-30` atandı; ledger'a Pencere 1'de yazılır)”; “(`DEC-32`, Pencere 1'de yazılacak)” | Sırasıyla: yazıldı (ledger `:607`, `:606`, `:608`, `:608`, `:610`); hücrelerin geri kalanı doğru | L653, LMAP |
| §4 `:631` | “ledger'a Pencere 1'de işlenecek” | İşlendi: konusuz notları ledger `:582`, `:583`, `:599`, `:601`, `:603`, `:604`'te (IMPL-96) | A.1, LMAP |
| §4 `:633` | “ledger satırı Pencere 1'de” | Yazıldı (`:525`) | L653 |
| §4 `:634` | “Pencere 2'de sorulur” | Yazım anında doğru; yalnız kesinleşir: `2 · O5`'te, C2'den sonra, ayrı onayla (plan §0 adım 5). Push'tan sonraki güncelleme Pencere 3 açılışında (§7) | G4b, A.5 |
| §5.1 `:642` | “ledger:638–:642” | `:647`–`:651` | LSH |
| §5.2 `:656`; §5.3 `:669` | “bu duvarlardan birine dair yeni kanıt gerekir (ledger:586)” (`:656`); satır çapası “"50 MP end-to-end in AGC" hedefi”, satır içi “ledger:586” (`:669`) | `:589` (ikisinde de). Yalın "ledger:586" `:605`'te de geçer (`:592`–`:617` maddesi) | LSH, LMAP |
| §5.2 `:657` | “ledger:632” | `:641` | LSH |
| §5.2 `:663` | “ledger:629” | `:638` | LSH |
| §5.3 `:677` | “ledger:598, :601” | `:601`, `:604` | LSH |
| §5.4 `:691` | “HAL yama tablosunun HyperOS 4'te geçerliliği ölçülmedi” | Kısmen doğru (tablo HyperOS 4'te hiç denenmedi): HAL farklı (`2a955e68…`, 2026-11-13'te ölçüldü); tablo AOSPA HAL'ine (`c3fa63a8…`) kilitli; HAL koruması kapalı başarısız olur [ÇIKARIM]; yeniden türetme K9. Cümledeki parantez kalır | D4, M1, A.1 |
| §6 `:695` | “README:143 ve Faz3.7:71 UTC diyor” | "Çelişki" cümlesi E7'nin açıklamasıyla değişir (ad saati operatörün yazdığı saattir, güvenilmez; başlıktaki `taken` UTC'dir ve esastır); README C1'de düzeldi (`:153`); `Faz3.7:71` sürüyor (`ORCHESTRATION_PLAN.md` §10, koşu 21). Aynı satırdaki "170 `.txt`" için tarihli not: 2026-11-13'te IMPL96 çifti eklendi; zaman damgalı `.txt` adı 172 | E7, C1MAP, A.1 |
| §6 `:732` | “snapshot'ı da IMPL satırı da yok” | IMPL-96 satırının (4). maddesi kaydediyor; snapshot yok. Aynı satıra tarihli not: daha yeni kayıt 2026-11-13 IMPL96 çifti (`70946ff`; salt-okur HyperOS 4 tabanı, bracket değil) | L653, LMAP, G2, E7 |
| §7 `:738` (K0) | “2026-09-14 (run 20, commit edilmedi)” | Son değişiklik C1 (IMPL-96); run 20 2026-11-13'te `7fa0a51`'de commit edildi; "§6/§7'de bayat satırlar" kısmen notlu (LMAP; §8) | G1b, LMAP |
| §7 `:741` (K0) | “2026-09-14; commit edilmedi; kuyruğu ve §14 kiralama promptu” | "commit edilmedi" → 2026-11-13'te `7fa0a51`'de commit edildi; hücrenin geri kalanı doğru | G1b |
| §7 `:747` (K0) | “2026-09-14; değiştirildi ama commit edilmedi” | 2026-11-13'te `7fa0a51`'de commit edildi; `03b0898` başına 8 satırlık tarihsel not ekledi; "**2026-11-13'ten beri tarihsel**" kalır | G1b, SH8 |
| §7 `:748` (K0) | “**izlenmiyor**; hiçbir yerden referans yok; IMPL satırı yok” | `03b0898`'den beri izleniyor; IMPL-96 satırının (4). maddesi kaydediyor (`L:525`); aynı hücredeki "telefon sonradan HyperOS 4 portuna geçti" → 2026-11-13'te gözlendi | G2, LMAP, A.1 |
| §7 `:749` | “:165 yol hatası” | C1'de düzeldi (T3) | T3, A.1 |
| §7 `:770`, `:771` (K0) | “son sürüm C0'da (`git log --diff-filter=A -- ORCHESTRATION_PLAN.md`)” (iki satırda) | Her iki satır: ilk sürüm `775b321`; sonraki sürümler `c2abd46`, C1 ve Pencere 2 aşama commit'lerinde (CLOG); tarih hücresi yazım tarihine | CLOG |
| §8 `:781` | “11. denetim "outstanding"”; “Denetim yapıldı (2026-09-14, PASS_WITH_WARNINGS); commit edilmedi” | **Çözüldü (IMPL-96; ledger `:100`, `:552`):** denetim yapıldı (2026-09-14, PASS_WITH_WARNINGS) ve 2026-11-13'te `7fa0a51`'de commit edildi; "dosya:satır" `:100`, `:552` olur | LSH, LMAP, G1, G1b |
| §8 `:783` | “Step 3 yeniden denetimi "outstanding"” | **Kısmen çözüldü (IMPL-96):** eski `:551`, `:553`, `:555` artık `:554`, `:556`, `:558` ve notlu; `:51`, `:57`–`:60` ve `:589` notsuz (`ORCHESTRATION_PLAN.md` §10, koşu 21) | LSH, LMAP |
| §8 `:784` | satır çapası “`Planner-docs/Planing-Ledger.md:527`”; “62 commit, 344 izlenen dosya, `origin` var, 4 commit ileride” | "dosya:satır" `:528` olur. **Kısmen çözüldü (IMPL-96, ledger `:528`):** not remote'u ve commit sayılarını yazıyor, dosya sayısını değil. "güncel gerçek": `origin/main` `587e3b5` (62), `main` 63; dal ve izlenen dosya sayısı `O3OPN`'den | LSH, LMAP, G4b, O3OPN |
| §8 `:785` (K0) | “v2.2/13, mod `50mp`, HAL `fe0245a4…` (2026-09-20 ölçümü)” | "dosya:satır" `:530`, `:532`, `:534` olur. **Kısmen çözüldü (IMPL-96):** `:530` ve `:532` notlu, `:534` notsuz. "güncel gerçek": 2026-11-13'ten beri HyperOS 4, proje modülü kurulu değil, HAL `2a955e68…`; 2026-09-20 değerleri AOSPA A15'e ait | LSH, LMAP, D4, D7 |
| §8 `:781`–`:793`, `:809`, `:810`, `:817`–`:820` | ledger satır atıfları | Kaymaya göre (LSH; LMAP ile karşılaştırılır); `:524`'e kadar olanlar değişmez | LSH, LMAP |
| §8 `:796` (K0) | “Hepsi aşıldı; v2.2 kurulu; taban `fe0245a4…`; Faz3.7 verified” | Tarihli not: v2.2 AOSPA A15'te kuruluydu; 2026-11-13'ten beri HyperOS 4'te proje modülü kurulu değil | D7 |
| §8 `:801` (K0) | “Audit:350,385; ledger:590” | `ledger:593` (`DEC-16`) | LSH, LMAP |
| §8 `:811` | “`docs/pre-rental-plan.md:32`, `:233-234`, `:252-253`”; “PRP:31,122,181,205” | `:40`, `:241-242`, `:260-261`; `PRP:39,130,189,213` | SH8 |
| §8 `:812` | “sonuç `snapshots/snapshots/…` olur” | Çözüldü (C1, T3); anlatı düzeltilir: dizin olmadığı için dosya yazılmaz, betik yine `stored:` basar [ÇIKARIM] | SMK-O, T3, A.1 |
| §8 `:816` | “`devir-teslim-promptu.md:247`” | Dosya 2026-11-13'te silindi (K4) | K4 |
| §8 `:822` | README satırı (“`README.md:18`, `:19`, `:20`, `:77-78`, `:142`, `:143`, `:186`”) | **Çözüldü (C1):** bugünkü yerler `:18`–`:20` → `:20`–`:22`, `:77-78` → `:85-86` (ve yeni `dist/` paragrafı `:94`), `:142`–`:143` → `:152`–`:153`; `:186` (Exclusions) silindi. "dosya:satır" hücresi kayıt olarak kalır | C1MAP, A.1 |
| §8 `:823` | UNTRACKED satırı; “344 dosya”; “ledger:576, :599” | **Çözüldü (C1):** bugünkü yerler C1MAP'e göre; "344 dosya" → `O3OPN`'deki sayı; aynı hücredeki "hata `kernel_clone.log`'da" → log 2026-11-13'te silindi (K4), içeriği §2.1'de; kanıt `ledger:579`, `:602` | C1MAP, O3OPN, K4, E11, LSH |
| §8 `:825` (K0) | “IMPL-96; `--mode all` 1 uyarı (strict ile error); 62 commit, `origin`” | **Çözüldü (K4):** dosya 2026-11-13'te silindi. "güncel gerçek": sıradaki `IMPL-97`; `origin/main` 62, `main` 63 ve dal `O3OPN`'den; geri kalanı doğru | K4, L653, O3OPN |
| §8 `:827` | “`DEC-27` IMPL-96'da kaydedilecek”; “`docs/pre-rental-plan.md:250`”; “eski depo yerelde `ishtar-eski`” | Kaydedildi (`DEC-27` `:605`; DEC-01 `:602` notlu); `docs/pre-rental-plan.md:250` → `:258` (belge 2026-11-13'ten beri tarihsel, `03b0898`); "eski depo yerelde `ishtar-eski`" → yerel remote kaldırıldı, `ahmetxa/ishtar` silinecek (`DEC-30`) | L653, LMAP, SH8, G6 |
| §8 `:828` | “`README.md:144`; `UNTRACKED-BY-DESIGN.md:38-41`, `:63`” | **Çözüldü (C1):** UNTRACKED `:38`–`:39`, `:61`; README satırı kaldırıldı | C1MAP, K4, E11, A.1 |
| §8 `:829` | “Telefon AOSPA A15 + KernelSU Next”; “kullanıcı beyanı: HyperOS 4 portu, kernel 5.15.215; ölçülmedi” | Ölçülmüş değerler yazılır: `OS4.0.0.44.WMACNXM`, kernel `5.15.215-KylinKernel-260925-Release`, KernelSU `4.3.0-r1`, KernelSU Next uygulaması yok (2026-11-13; `70946ff`; ledger §6 `:532`; DEV `:223`–`:244`); yalnız "ölçülmedi" düşer | D1–D11, G2, LMAP |
| §8 `:848` | “**README / UNTRACKED-BY-DESIGN:**” maddesi (T2) | **Çözüldü (C1):** remote cümlesi README `:38`'de; `candidates/*.bin` satırı UNTRACKED `:71`'de | C1MAP, A.1 |
| §8 `:849` | “`:165` yol hatası düzeltilmeli (T3)” | T3 C1'de düzeldi; maddenin geri kalanı sürer | T3, A.1 |
| §8 `:850` | “IMPL-96'nın kapsamı §2.6'daki L biriminde” | IMPL-96 yazıldı (`:525`; §6 `:528`, `:530`, `:532`, §7 `:552`–`:558` ve §8 konusuz notları); notsuz kalan "outstanding" metinleri (`:51`, `:57`–`:60`, `:589`) koşu 21'e | L653, LMAP |
| §9 `:863` | “Çözüldü; v2.2 kurulu (VAL-INSTALL)” | "Çözüldü (VAL-INSTALL)" korunur; "v2.2 kurulu" için tarihli not: AOSPA A15'te kuruluydu, HyperOS 4'te kurulu değil | D7, E6 |
| §9 `:865` | “HyperOS 4 portuna geçti (2026-11-13)”; “Dosyalar farklıysa 16 noktalı tablo ve sensör varyantları uymaz; ölçülmedi (`NEXT_PROMPT.md` §4.3)” | "geçti (2026-11-13)" → "2026-11-13'te gözlendi". Ölçülmüş değerler: HAL farklı (`2a955e68…`), sensör aynı (`EXPECT_MD5`), 2026-11-13; tablo sonucu `:691` gibi ([ÇIKARIM]); K9 karar verir (`ORCHESTRATION_PLAN.md` §2, §7); NEXT_PROMPT bölüm atfı kalkar | D4, D5, M1, A.1 |
| §9 `:867` (K0) | “HyperOS 4'e uyarlama seçilirse (K7) yeniden tersine mühendislik gerekebilir” | K7 = (a) seçildi (`DEC-32`): 50MP katmanı için yeniden tersine mühendislik K9'a bağlı | A.1 |
| §9 `:874` | “`origin`'de 62 commit var; `7fa0a51` ve `integrate/impl-96` push edilmedi.” | Yazım anında doğru: tarihlenir (`O3OPN`); push `2 · O5`'te ayrı onayla; push'tan sonraki güncelleme Pencere 3 açılışında (§7) | G4b, O3OPN, A.5 |
| §9 `:875` | “**N4 Ledger geride:**”; “silinen dosyalar ve depolar” | **Çözüldü (IMPL-96)**; aynı maddedeki "silinen … depolar" → silinen dosyalar (K4) ve silinecek depolar (`DEC-30`; `O3OPN`'de duruyorsa öyle) | L653, K4, G8c, O3OPN, A.1 |
| §9 `:876` (K0) | “Uyarlama seçilirse (K7-a)” | "Uyarlama seçildi (K7 = (a), `DEC-32`)"; cümlenin geri kalanı doğru | A.1 |
| §9 `:878` | “2026-09-20 oturumunun kaydı yok (süreklilik boşluğu); IMPL-96 kaydeder.” | Kaydedildi (`:525`, madde 4) | L653, LMAP |
| §10 `:885` | “sıradaki **IMPL-96**” | `IMPL-97` | L653 |
| §10 `:888` | “ledger'a Pencere 1'de yazılacak” | Yazıldı (`:605`–`:610`) | L653 |
| §10 `:923` | “md5 `ce65f862…`” | "Kullanılan" geçmiş zamana: AOSPA döneminde kullanılan derleme (`ce65f862…`); HyperOS 4'te kurulu olan yamasız V9.6 (`fa4066eb…`) | D9 |
| §10 `:932`–`:934` | barista, `fixes.diff` ve Teardown maddeleri | Tarihli not: Faz 7 işi `DEC-28` ile tarihsel | A.1 |

**`O2` girdileri** (kaynak `W6Window3Inputs` scout raporu, 2026-11-14; satır atıfları `9ee505f` ağacına göre, `:159` o ağaçtaki plan satırıdır). K0 2026-11-14'te hepsini kaynağında doğruladı ve düzeltilmiş hâlleriyle §7'ye ve §10'a işledi; geçerli metin oradadır:
- **§7 düzeltmeleri:**
  - `:159`'daki AUDIT-FIX eşlemesi: Hetzner satırlarını (`Main-Planing.md:75`, `:211`, `:265`) yalnız `AUDIT-FIX-57` kapsar (`Sub-Planing-Audit.md:380`); `-41` §8 adım 5'tir (`Main-Planing.md:277`; Audit `:383`), `-42` `:22`, `:61` ve `:288`'dir (Audit `:384`). "Emekli bölümlerle birlikte kapanır" yalnız `:211` için doğrudur; `:75` (§3) ve `:265` (R9) ayrı düzenleme ister.
  - `AUDIT-FIX-57` ayrıca `Project-Comprehension.md` EV-20 (`:51`) ve CQ-13 (`:25`) ile `docs/reverse-engineering-toolchain.md:220`'yi kapsar. İlki §3'teki sıcak nokta listesinde yok; ikincisi `Planner-docs/` dışında, Step 1 ve Step 2'nin yazma sınırının ötesinde.
  - Seçenek (ii) "Faz 7 ve 8 emekli" ile çelişir: Faz 8'in kamera yarısı sürerse Faz 8 ancak kısmen emekli olur; başlığı (`Main-Planing.md:221`) ve yol haritası satırı (`:126`) yeniden yazılır.
  - Faz 6: ledger `:98` "VAL-BUILD still deferred to Phase 7 by design" diyor, Index `:177` doğrulamayı Faz 7'ye bağlıyor; §7 yalnız `Faz6.1`'i anıyor.
  - ClaudeQB süreci: Step 1 için handoff dosyası yok (yalnız `run-step2.md`, `run-step3.md`, `run-step4.md`); Step 1 yalnız `Main-Planing.md`'yi yazar (`First-Planner.md:10-11`, `:363-364`); Step 2 `Main-Planing.md`'yi düzenleyemez (`Second-Planner.md:61`); ikisinin aynı oturumda yapılması kullanıcının açık isteğini gerektirir (`SKILL.md:11`, `workflow-quality.md:120`); `run-step2.md:27` tam ayrıştırma ister, koşu 21 ise sınırlıdır (koşu 12–15, 19, 20 emsali); `/claudeqb:claudeqb` komutunu Claude Code'da kullanıcı yazar (`SKILL.md:4`, `disable-model-invocation: true`); omp altında dosyalar mutlak yolla okunur, doğrulayıcı `py -3 <mutlak yol>` ile çalışır.
- **§7 tuzakları (`validate_planner_docs.py`):**
  - Yol haritasından Faz 7/8 satırını silmek ya da ilk hücreyi `~~7~~` yapmak `extra_phase_folder_without_main_phase` üretir (`:163`, `:1011-1013`); `--strict` bunu hataya çevirir (`:1286-1290`).
  - `superseded` satırı dolu `Superseded By` ister (`:848-849`); ledger'daki ilgili §4 satırlarında bu hücre bugün `-`.
  - Denetim durumu dosyadaki ilk `status:` eşleşmesinden okunur (`:1071-1078`); bugün `Sub-Planing-Audit.md:18`.
  - Seçenek (i): klasörü olmayan yeni `10` yol haritası satırı `--strict` olmadan da hatadır (`missing_phase_folder`, `:1010`), ardından `phase_has_no_subplans` (`:1039`); Step 1 ile Step 2 arasında yalnız `--mode step1 --strict` anlamlıdır.
  - H1 düzeni yalnız `—` ya da `-` kabul eder (`:165`; en dash `–` hatadır); dosya adı küçük harfli kebab-case olmalı (`:157`); uygulama sözleşmesinde `Validation Command IDs` `-` ya da `none` olamaz; 160 karakterden uzun `## 3.`/`## 7.` gövdeleri üç ya da daha çok dosyada tekrar ederse uyarı verir (`:1046-1049`; strict'te hata).
  - Dosyası olmayan alt plana ledger §4 satırı `missing_ledger_subplan` üretir (`:830`): satırlar Step 2 dosyaları yazdıktan sonra eklenir. §4 tablosundaki boş satır sonraki satırların okunmasını sessizce durdurur (`:404-430`).
  - `--mode step4 --strict` 11. denetimin geçersiz kuyruğuna karşı yine geçer: Pencere 4'ten önce Step 4 başlatılmaz.
- **§10'a yeni bulgular:**
  - §10'daki ledger satır atıfları ve Ek A.4 çapaları C1 öncesine göre numaralı; güncel karşılıkları `LSH` ile (örnek: `:575` → `:578`, `:582-583` → `:585-586`, `:586` → `:589`, `:633` → `:642`).
  - `Main-Planing.md` ve Ontology değişmez 11 Hetzner'i hâlâ anıyor; bu, `DEC-26`'dan (Scaleway) beri zaten bayattı.

### 6.3 Aşamalar ve görevler

| Aşama | # | Ajan | Hedef ve kapsam | Yazma yetkisi | Kabul kriteri | Bağımlı |
|---|---|---|---|---|---|---|
| `O2` | K0 | orkestratör | Kontrat: (1) §6.2'deki her alıntıyı ve satır numarasını betikle doğrula, tutmayanı düzelt (alıntı hiç yoksa ya da iddia yanlışsa maddeyi gerekçesiyle çıkar); (2) W5'in yazım kurallarını yeni §6.5'e yaz (tarihli not biçimi, §8'de çözülen satırların işaretlenmesi, §3.5 grupları, §4'e eklenecek satırlar, atıf kuralları); (3) §6.2'deki `O2` girdilerini §7'ye (düzeltmeler, tuzaklar, yeni açılış soruları) ve §10'a işle; (4) Pencere 2 alt ajan ortak bağlamını §6.5'e yaz (olgu kaynakları, dil ve bayt kuralları, kimlik ve atıf kuralları, sahiplik, dönüş bloğu) | `ORCHESTRATION_PLAN.md` | LF, CR 0, NUL 0, tablo boruları sabit; her olgu Ek A'da ya da o oturumda ölçülmüş; ledger, `Planner-docs/`, `docs/` ve `PROJECT_LOG.md` §1–§10 dokunulmamış | `2 · O0+O1` |
| `O3` | W5 | task `ProjectLogUpdate` | §6.2 envanteri, K0'ın yazdığı §6.5 kurallarıyla | `PROJECT_LOG.md` §1–§10 (§2.6 hariç) | Türkçe, LF, CR 0; kimlik değeri yok; ledger ile çelişki yok; değişen her cümlenin alıntı çapası tek; bölüm numaraları ve başlık sırası korunur; NEXT_PROMPT'a yalnız adıyla atıf; §2.6 ve §11'e dokunulmaz | K0 |
| `O3` | SEC-A1 | security-reviewer | `origin/main..HEAD` (oturum açılışındaki HEAD), `git log -p` ara hâller dahil: `snapshots/`, `docs/`, `README.md`, `UNTRACKED-BY-DESIGN.md` | salt-okur | P0/P1 yok: sır, Luhn adayı, `dc27e5d0` dışında seri numarası, sunucu adresi | K0 |
| `O3` | SEC-A2 | security-reviewer | Aynı aralık: `Planner-docs/` | salt-okur | Aynı | K0 |
| `O3` | SEC-A3 | security-reviewer | Aynı aralık: `PROJECT_LOG.md`, `NEXT_PROMPT.md`, `ORCHESTRATION_PLAN.md` ve commit üstverisi | salt-okur | Aynı | K0 |
| `O3` | REV-3 | reviewer | C1 diff'i, yalnız ledger, `README.md`, `UNTRACKED-BY-DESIGN.md` ve `docs/`: Ek A'ya karşı olgu doğruluğu, biçim, kapsam | salt-okur | P0/P1 yok; bulgular karar 4'e göre | K0 |
| `O4` | I2a | orkestratör | W5 sahiplik kontrolü (`git diff --stat`, yalnız §1–§10); §2.6'yı güncel aşamaya göre yaz; depoları `gh api` ile yeniden ölç; `O3` bulgularının nereye yönlendirildiğini kaydet | `PROJECT_LOG.md` §2.6 ve §11, `ORCHESTRATION_PLAN.md` | W5 dışı değişiklik yok; o anda bilinmeyen sonuç yazılmaz | `O3` |
| `O4` | GATE | orkestratör | §3 geçitleri: doğrulayıcı `--mode all` ve `--mode step4 --strict`, `--self-test`, bayt/NUL/boru | — | V1–V3 taban değerde | I2a |
| `O5` | W6 | task `HandoffRewrite` | `NEXT_PROMPT.md`'yi Pencere 3 · `O0`+`O1` (koşu 21) için yaz: §0 döngüsü; K9 ve §7'deki açılış soruları başta; koşu 21 tuzakları; Pencere 2 sonucu; push'un C2'den hemen sonra onayla yapılacağı ve Pencere 3 açılışında `git ls-remote origin` ile doğrulanacağı | `NEXT_PROMPT.md` | Türkçe, LF; plan §0, §3 ve §7 ile tutarlı; kimlik değeri ve C2 hash'i yok; PROJECT_LOG'a yalnız bölümle atıf | `O4` |
| `O5` | REV-1 | reviewer | `PROJECT_LOG.md`'nin son hâli: W5 değişiklikleri ve kalan bayatlık; Ek A, A.6 ve ledger'a karşı | salt-okur | P0/P1 yok | `O4` |
| `O5` | REV-2 | reviewer | `NEXT_PROMPT.md` ve Pencere 2'de plana yapılan değişiklikler; plan, ClaudeQB ve doğrulayıcıya karşı | salt-okur | P0/P1 yok | W6 |
| `O5` | SEC-B | security-reviewer | SEC-A tabanından (`O2` kapanış commit'i) sonraki commit'ler ve `git diff HEAD` | salt-okur | Bulgu yok | W6 |
| `O5` | FIX | task (dosya sahibine göre) | P0/P1 düzeltmeleri; FIX olursa GATE yeniden | İlgili dosya | Bulgu kapandı | REV-1, REV-2, SEC-B |
| `O5` | I2b | orkestratör | Geçit değerleri ve SEC/REV hükümleri: §11 girdisi, `NEXT_PROMPT.md`'deki Pencere 2 sonucu, §1 satırları; fark ayrıca bayt/boru ve kimlik taramasından geçer | `PROJECT_LOG.md` §2.6 ve §11, `NEXT_PROMPT.md` (yalnız sonuç cümleleri), `ORCHESTRATION_PLAN.md` | O ana kadarki bütün sonuçlar yazılı | FIX, GATE |
| `O5` | C2 | orkestratör | Kapanış commit'i `Window 2: project log sweep and handoff for planning run 21` (döngü kuralıyla, onay sorulmadan) | git | Ağaç temiz | I2b |
| `O5` | FF | **kullanıcı onayı** | `git fetch . integrate/impl-96:main` (yalnız ileri) | git | `main` = C2 | C2 |
| `O5` | RID | orkestratör | Ek A.5 kimlik kontrolü: tüm ref'ler ve izlenen dosyalar, C2 dahil; yalnız sayılar ve konumlar | — | Geçti | FF |
| `O5` | PUSH | **kullanıcı onayı** | `git push origin main integrate/impl-96` (`--all` ve `--mirror` asla) | git | — | RID |
| `O5` | LSR | orkestratör | `git ls-remote origin` ile yerel hash karşılaştırması; sonuç sohbette; Pencere 3 açılışında yeniden doğrulanır ve kaydedilir | — | İki ref = C2 | PUSH |

### 6.4 Sıra, kapanışlar ve girdiler

- **`O2`:** K0 → kapanış `Window 2 O2: contract for the project log sweep and the run 21 handoff`.
- **`O3`:** W5 ∥ SEC-A1 ∥ SEC-A2 ∥ SEC-A3 ∥ REV-3 (tek uygulama ajanı W5) → bulguların yönlendirilmesi (P0/P1: FIX ya da beklenmedik durum; ledger bulguları: §10) → kapanış `Window 2 O3: project log sweep and pre-push reviews`.
- **`O4`:** I2a → GATE → kapanış `Window 2 O4: integration and gates`.
- **`O5`:** W6 ∥ REV-1 → REV-2 ∥ SEC-B → FIX (gerekirse; ardından GATE) → I2b → C2 `Window 2: project log sweep and handoff for planning run 21` (Pencere 2'nin son kapanışı; Pencere 3 devrini taşır; onay sorulmadan) → FF (**onay**) → RID → PUSH (**onay**) → LSR. FF, RID, PUSH ve LSR C2'den sonra, aynı oturumda yapılır; sonuçlar sohbette raporlanır, Pencere 3 açılışında `git ls-remote origin` ile yeniden doğrulanıp kaydedilir.
- **Silinecek depolar:** `gh api repos/ahmetxa/<ad>` ile I2a'da ve C2'den önce ölçülür (404 = silinmiş). Silinmişse PROJECT_LOG'a yazılır; ledger'daki `DEC-30` yürütme notu koşu 21'de.
- **SEC ve REV girdileri** (`local://` oturumlar arasında taşınmaz; ilgili oturumda yeniden üretilir; `O0`'daki boyutlar sırasıyla 69 KB, 321 KB, 412 KB, 9 KB ve 136 KB):
  - SEC-A1: `git log -p --reverse --no-color --format=fuller origin/main..HEAD -- snapshots docs README.md UNTRACKED-BY-DESIGN.md`
  - SEC-A2: `git log -p --reverse --no-color --format=fuller origin/main..HEAD -- Planner-docs`
  - SEC-A3: `git log -p --reverse --no-color --format=fuller origin/main..HEAD -- PROJECT_LOG.md NEXT_PROMPT.md ORCHESTRATION_PLAN.md` ve `git log --reverse --no-color --format=fuller --stat origin/main..HEAD`
  - REV-3: `git diff --no-color c2abd46 <C1> -- Planner-docs/Planing-Ledger.md README.md UNTRACKED-BY-DESIGN.md docs/` (C1: `git log --grep 'IMPL-96: repository move'`)
  - SEC-B: `git log -p --reverse --no-color <O2 kapanışı>..HEAD` (`git log -1 --format=%h --grep '^Window 2 O2:'`) ve `git diff HEAD`

### 6.5 W5 kontratı ve `O3` ortak bağlamı (K0, 2026-11-14)

Bu bölüm `2 · O3`'ün kontratıdır: W5'in görev metni 6.5.2 ile 6.5.3'ü, SEC-A1–A3 ve REV-3'ün görev metinleri 6.5.3'ü olduğu gibi kopyalar. Olgu kaynağı Ek A'dır (A.1, A.2, A.6); bu bölüm Ek A ile çelişirse Ek A'daki ölçüm kazanır ve çelişki kullanıcıya söylenir.

#### 6.5.1 Envanter doğrulaması (K0 adım 1, 2026-11-14)

- **Yöntem:** `py -3` betiği §6.2 tablosunun 84 satırını ayrıştırdı; her “…” alıntısının `PROJECT_LOG.md`'de kaç kez ve hangi satırlarda geçtiğini verilen satırlarla karşılaştırdı (PROJECT_LOG §1–§10 `9ee505f`'ten beri değişmedi, `O2OPN`). Hedef sütunundaki ledger, `PRP`, `docs/build-environment.md`, README ve UNTRACKED satırları betikle içerikten doğrulandı (A.6 `LMAP`, `SH8`, `C1MAP`). İki salt-okur scout (`InventoryRowsA`, `InventoryRowsB`) her maddeyi PROJECT_LOG bağlamında ve Ek A'ya karşı okudu.
- **Alıntılar:** hepsi bulundu ve verilen satırlarda. `:827`'deki alıntı eksik yazılmıştı (`docs/` öneki), düzeltildi. Sekiz maddenin alıntısı başka satırlarda da geçiyordu (`:54`, `:64`, `:174`, `:592`–`:593`, `:623`–`:629`, `:656`/`:669`, `:781`, `:784`): genişletildi, satır başına ayrıldı ya da satır çapasına bağlandı.
- **Çıkarılan madde:** `:795`, `:796`, `:804`, `:806` için "UNTRACKED `:61`/`:63` atıfları" yanlış okumaydı: bu satırlar `Main-Planing.md`, `Faz7.2` ve `Faz8.2`'nin `:61`/`:63` satırlarını anıyor ve C1 bu dosyalara dokunmadı. UNTRACKED atıfları `:823` ve `:828` maddelerinde.
- **Düzeltilen hedefler** (scout bulguları; eski ve yeni tablo betikle karşılaştırıldı): 84 maddeden 47'sinin hedefi düzeltildi ya da daraltıldı, 1'inin yalnız alıntısı genişletildi (`:174`), 12'sinin yalnız kaynak sütunu tamamlandı, 23'ü aynı kaldı, 1'i çıkarıldı. Cümlenin hâlâ doğru kısmı korunur (örnek `:15`, `:83`, `:104`, `:440`, `:456`, `:613`–`:617`); Ek A'da olmayan iddia yazılmaz (`:292`'de "hiç yapılmayacak" yerine "hiç yapılmadı"; `:691`, `:923`); aynı satırdaki ikinci bayatlık eklendi (`:695`, `:732`, `:823`, `:827`, `:865`, `:875`). C1'in ledger notlarının varlığı ve içeriği betikle doğrulanıp `LMAP`'e yazıldı; `:528` notu remote'u ve commit sayılarını yazıyor ama dosya sayısını yazmıyor, bu yüzden `:67` ve `:784` "kısmen" oldu.
- **Yazım anında doğru olan üç madde** (`:49`, `:634`, `:874`; push durumu) kaldı ve yalnız tarihlenir. Push'tan sonraki güncelleme Pencere 3 açılışında yapılır (§7).
- **Eklenen yerler** (kullanıcı kararı, 2026-11-14, "ekle"; §6.1 karar 8; karar 1a'nın sınıfı): 15 yer, 14 yeni satırda (`:770` ve `:771` tek satır): `:5`, `:342`, `:417`, `:738`, `:741`, `:747`, `:748`, `:770`, `:771`, `:785`, `:796`, `:801`, `:825`, `:867`, `:876`. Ayrıca `:59`'daki tarih etiketi var olan `:63`/`:64` maddesine eklendi. "(K0)" işareti bu 15 satırda.
- **Değerlendirilip eklenmeyenler:** `:12`–`:14` (modülün AOSPA'daki davranışı; `:9`'un düzeltilmiş cümlesi çerçeveliyor), `:66` (kimlik kuralı ve G11 sonucu hâlâ doğru), `:216` (§2.5'i `:174` tarihsel sayıyor), `:660` (§5.2'deki AOSPA bulgusu, tarihsel).
- **Son durum:** 97 madde. Her alıntı dosyada yalnız kendi maddesinin satır(lar)ında geçer; "satır içi" işaretli alıntı yalnız satır çapasının satırında aranır (betik, 2026-11-14).

#### 6.5.2 W5 yazım kuralları (`PROJECT_LOG.md` §1–§10)

1. **Kapsam:** yalnız §6.2'deki satırlar. §2.6 ve §11'e dokunulmaz (§2.6 I2a ve I2b'nin, §11 aşama kapanışlarınındır). Bölüm numaraları ve başlık sırası korunur; başlık metni yalnız §6.2'nin söylediği yerde değişir (`:43`, `:584`). Envanter dışında bayatlık görülürse düzeltilmez; dönüş bloğunda `open_issues`'a satır ve kısa alıntıyla yazılır.
2. **Çapa:** her değişiklik §6.2'deki satır numarası ve alıntıyla bulunur. `O2`'de betikle doğrulandı: her alıntı dosyada yalnız kendi maddesinin satır(lar)ında geçer (6.5.1). Düzenlemeden önce satır yeniden okunur; numara kaymışsa alıntı esastır. Alıntı bulunamazsa ya da hedef satırların dışında da geçiyorsa madde uygulanmaz ve `contract_deviations`'a yazılır. "Satır çapası" verilen maddelerde (`:669`, `:784`) satır o çapayla bulunur, değişiklik aynı satırdaki ikinci alıntıya yapılır.
3. **Şimdiki durum iddiası** (bugünü anlatan cümle, tablo hücresi ya da durum değeri) yerinde düzeltilir; cümlenin hâlâ doğru kısmı korunur, not eklenmez.
4. **Tarihsel cümle** (bir tarihte olanı anlatan) silinmez, yeniden yazılmaz; hemen arkasına tarihli not eklenir: ` *(YYYY-AA-GG notu: …)*`. Biçim §3.5'in geleneğidir ("satır sonundaki italik parantezler sonradan eklenmiş nottur", `:494`). Tarih notun yazıldığı gündür; olgunun kendi tarihi notun içinde yazılır (örnek metin: "2026-11-13'ten beri konusuz (`DEC-28`)"). Tablo hücresinde de aynı biçim kullanılır; not içinde `|` olmaz.
5. **Tarih damgaları:** `:3` ("Durum tarihi") ve `:43` (§2 başlığı) yazım tarihine çekilir.
6. **§3.5 commit geçmişi:**
   - Giriş cümlesi (`:494`): liste `integrate/impl-96` dalının commit'leridir, eskiden yeniye; ilk 62'si `origin/main`'de (`587e3b5`), `7fa0a51` yerel `main`'in ucudur (63); push durumu `O3OPN`'den.
   - Var olan satırlardaki notlar §6.2'ye göre (`:574`, `:577`, `:578`, `:581`, `:582`).
   - Yeni gruplar son grubun (`**2026-09-14 (2)**`) arkasına, aynı biçimde: `**YYYY-AA-GG (N)**` başlığı ve her commit için ``- `kısa hash` konu``. Tarih +0300 yazar tarihidir (CDATE). C1 ve Pencere 2 aşama commit'leri hash yerine adla yazılır: `- C1: <konu>`, `- 2 · O0+O1: <konu>`, `- 2 · O2: <konu>`. Konular A.6 `CLOG`'dan aynen alınır. Liste `O3OPN`'de ölçülen uca kadar gider; `2 · O3`'ün kendi commit'i listeye girmez.
7. **§4 kararlar:**
   - Başlık `## 4. Kararlar (DEC-01 … DEC-32)`; `:586` ve `:588` §6.2'ye göre.
   - `DEC-27`…`DEC-32` satırları `DEC-26` satırının (`:617`) arkasına, numara sırasıyla, aynı 6 sütunla (7 boru): `| DEC-NN | 2026-11-13 → 2026-11-13 | soru | hüküm | durum | ledger:N |`. Soru ve hüküm Ek A.1'den Türkçe özetlenir; kaynak `ledger:605`…`ledger:610` (LMAP). Durum `yanıtlandı`; `DEC-30` için `yanıtlandı; silmeyi kullanıcı yapar` ve `O3OPN`'deki ölçüm (tarih ve sonuç); `DEC-31` için `yanıtlandı ve yürütüldü`.
   - Konusuz kararlar (`DEC-07`, `DEC-08`, `DEC-22`, `DEC-24`, `DEC-25`, `DEC-26`): açık durum (`**AÇIK**`) şimdiki durum iddiasıdır ve "konusuz (`DEC-28`, 2026-11-13)" ile değiştirilir; yanıtlanmış durum tarihseldir, korunur ve arkasına "; 2026-11-13'ten beri konusuz (`DEC-28`)" eklenir. `DEC-07` ve `DEC-08`'in tarih hücresine " → konusuz 2026-11-13" eklenir. Önceki durumu ledger `Previous status, kept:` ile tutuyor; bu tablo bir özettir.
8. **§8 belge kaymaları:** çözülen satır silinmez. "güncel gerçek" hücresi `**Çözüldü (<kanıt>):**` ile başlar ve bugünkü gerçeği yazar (hücredeki eski "güncel" ifade bayatsa düzeltilir); kısmen çözülmüşse `**Kısmen çözüldü (<kanıt>):**` ve kalan iş. Kanıt: commit (kısa hash; C1 başlıkla), ledger satırı ya da IMPL kimliği. "ne diyor" hücresi kayıttır, değişmez.
9. **Atıflar:**
   - Ledger (`L:N`, `ledger:N`, `Planing-Ledger.md:N`): biçim korunur; numara LSH ile çevrilir ve A.6 `LMAP` ile karşılaştırılır. LMAP'te olmayan bir hedef, ledger'dan yalnız o satır okunarak (`:raw:N-N`) içerikle doğrulanır. LSH yalnız ekleme olduğu için kural §8'in "dosya:satır" hücreleri dahil her yerde geçerlidir.
   - `docs/pre-rental-plan.md` (`PRP:N`) ve `docs/build-environment.md`: N ≥ 3 için N + 8 (SH8).
   - `README.md` ve `UNTRACKED-BY-DESIGN.md`: C1 bu satırları yeniden yazdı ya da sildi. §8'deki çözülmüş satırın "dosya:satır" hücresi C1 öncesi numarayla kayıt olarak kalır; bugünkü yer çözüm notunda A.6 `C1MAP`'e göre verilir.
   - Commit'ler kısa hash'le (7 karakter); C1, C2 ve Pencere 2 aşama commit'leri yalnız başlıkla (C1'in ilk anılışında başlığı yazılır).
   - `NEXT_PROMPT.md`'ye yalnız adıyla atıf yapılır; bölüm numarası yazılmaz (dosya her aşamada yeniden yazılır).
   - Satır numarası yalnız o oturumda okunmuş güncel satırdan yazılır; tahmin yok.
   - Ek A olgu kimlikleri (`G…`, `D…`, `LSH`, `CLOG` …) günlüğe kaynak diye yazılmaz; kanıt doğrudan anılır (snapshot yolu, ledger satırı, commit, ölçüm zamanı). Aşama kimlikleri (`2 · O4` gibi) yazılabilir.
10. **Zamanla değişen olgular** (commit sayıları, push durumu, izlenen dosya sayısı, silinecek depoların durumu) yazım anındaki değerlerdir. `O3` orkestratörü bunları açılışta ölçer ve W5'i başlatmadan önce A.6'ya `O3OPN` satırı olarak yazar; W5 yalnız oradan alır. W5 git, `gh`, adb ya da doğrulayıcı çalıştırmaz.
11. **Dil ve bayt:** Türkçe; LF; CR 0; NUL 0; satır sonu dönüştürülmez. Her tablo satırının boru sayısı kendi tablosunun başlığıyla aynı kalır (örnek: §4 karar tablosu 7, §4 oturum kararları tablosu 4, §7 4, §8 5); yeni §4 satırları 7 boru; not ve alıntılarda `|` yok.
12. **Gizlilik:** IMEI ve `persist.sys.miui.sno` değerleri, token, anahtar, parola, sunucu adresi ve `dc27e5d0` dışındaki cihaz serileri yazılmaz.
13. **Kabul:** §6.3'teki W5 satırı ve 1–12. maddeler; dönüş bloğu 6.5.3'teki gibi.

#### 6.5.3 `O3` alt ajan ortak bağlamı

- **Proje:** `ishtar`, kullanıcının Xiaomi 13 Ultra'sı (`dc27e5d0`; SM8550, Sony IMX989) için root tabanlı kamera özelleştirmesidir: `ishtar-cam-modes` KernelSU modülü (v2.2 / versionCode 13), `ishtar-aon-fix` ve AGC (`org.codeaurora.snapcam`) yapılandırması. Ölçümlerin çoğu AOSPA A15 dönemine aittir; telefon 2026-11-13'ten beri HyperOS 4'te (`DEC-28`) ve projenin modülleri kurulu değil. Kanonik kayıt `Planner-docs/Planing-Ledger.md`; süreklilik belgeleri `PROJECT_LOG.md`, `NEXT_PROMPT.md` ve `ORCHESTRATION_PLAN.md`.
- **Olgu kaynakları:** plan Ek A.1 (kararlar), A.2 (2026-11-13 olguları) ve A.6 (Pencere 2 olguları, `O3OPN` dahil). Ek A'da olmayan olgu yazılmaz; gerekiyorsa raporlanır. Cihaz olguları 2026-11-13 ölçümüdür ve Pencere 2'de teyit edilmedi; AOSPA A15 kanıtı HyperOS 4'e, arka kamera kanıtı ön kameraya genellenmez. Ledger ile plan çelişirse ledger kazanır; çelişki raporlanır.
- **Dil ve bayt:** `PROJECT_LOG.md`, `NEXT_PROMPT.md` ve plan gövdesi Türkçe; Ek A, `Planner-docs/`, `docs/`, `README.md` ve `UNTRACKED-BY-DESIGN.md` İngilizce. Ledger, `Main-Planing.md` ve `Autopsy.md` CRLF, öteki dosyalar LF; satır sonu dönüştürülmez. `Project-Ontology.md`'de 2 NUL bayt var; orada grep sessiz kalabilir. Büyük dosyalar parça parça okunur (ledger satırları tek tek, `:raw:N-N`).
- **Kimlik ve atıf:** 6.5.2 madde 9 ve 12. İnceleme raporları değer değil anahtar ve satır yazar; sır, Luhn adayı ya da seri numarası için yalnız dosya ve satır.
- **Sahiplik:** W5 yalnız `PROJECT_LOG.md` §1–§10'a yazar (§2.6 hariç). SEC-A1, SEC-A2, SEC-A3 ve REV-3 salt-okurdur. §3'teki sıcak noktalar, `NEXT_PROMPT.md` ve bütün git işlemleri orkestratöründür. Ajan başka bir dosyada sorun görürse düzeltmez, raporlar. Ajanlar doğrulayıcı, test, formatlayıcı, git, `gh` ya da adb çalıştırmaz. Aynı anda en fazla 4 uygulama ajanı çalışır; `O3`'te yalnız W5.
- **Girdiler:** SEC/REV girdilerini orkestratör §6.4'teki komutlarla aynı oturumda `local://` altına üretir ve yolunu görev metnine yazar (`local://` oturumlar arasında taşınmaz). Aralık `origin/main..HEAD`; HEAD, `O3` açılışındaki uçtur (`2 · O2` kapanış commit'i).
- **Dönüş bloğu (zorunlu):** `status` (`done`, `partial` ya da `blocked`), `changed_files` (salt-okur ajanlarda boş), `acceptance` (kriter / karşılandı mı / kanıt), `contract_deviations` (sözleşmeden her sapma ve nedeni), `open_issues` (inceleme ajanlarında bulgular: `P0`–`P3`, dosya:satır, kanıt, önerilen yönlendirme).
- **Yönlendirme** (§6.1 karar 3 ve 4, §0 adım 6): P0/P1 bulgusu FIX'e ya da beklenmedik durum olarak kullanıcıya gider; ledger bulguları §10'a (koşu 21); öteki dosyalardaki bulgular düzeltici task ile sonraki kapanış commit'ine; amend yok.

## 7. Pencere 3 — Planlama koşusu 21 (Step 1 + Step 2)

**Önkoşul:** Pencere 2 `done`. **Başlamadan kullanıcıya sorulacaklar** (`3 · O0`'ın ilk işi; yanıtlar tarihle bu bölüme yazılır):
1. **K9:** 50MP HAL katmanı HyperOS 4 HAL'inde yeniden türetilsin mi? Faz 3/4 benzeri statik analiz gerekir (R10 bağlam riski). Türetilmezse HAL katmanı HyperOS 4'te devre dışı kalır, sensör katmanı sürer.
   - **Yanıt (2026-11-15):** Hayır, şimdilik. HAL katmanı HyperOS 4'te kapalı kalır, sensör katmanı sürer; K9 ileride yeniden açılabilir. Karar `DEC-33`; ledger'a koşu 21 yazar (§2, K9 satırı). Aday alt plan 3 düşer.
2. **Kutucuk/WebUI zinciri:** Uzun basış `com.rifsxd.ksunext`'e bağlı ve bu ROM'da yok. Kurulu KernelSU `4.3.0-r1`'in yöneticisi ve WebUI desteği önce ölçülür. Zincir uyarlansın mı, kaldırılsın mı?
   - **Yanıt (2026-11-15):** Uyarlansın. Kullanıcı beyanı: telefonda yönetici artık `com.rifsxd.ksunext` değil, SukiSU (salt-okur ölçüm `3 · O1`'de doğrular). Kullanıcı fikri, koşu 21 değerlendirir: aynı arayüzlü yeni bir uygulama modülle sistem uygulaması olarak mount edilsin; amaç kök yöneticileri arasında uyum.
3. **AGC tuzakları:** 10 tuzak 37 değerinde kurulu. HyperOS 4 için yeni, korumalı bir temizleme prosedürü kapsama girsin mi? Var olan tek prosedür (`docs/phase3-preconditions.md:71-119`) AOSPA'ya özel ve yedeksiz.
   - **Yanıt (2026-11-15):** Evet. HyperOS 4 için yedekli yeni bir temizleme prosedürü kapsamda (aday alt plan 6); yedeksiz temizlik yasağı sürer.
4. **v2.3 kapsamı:** `Kullanim.txt` (`DEC-29`), modül içindeki bayat yorumlar, tile-app `versionName`.
   - **Yanıt (2026-11-15):** Üçü de: `Kullanim.txt` (`DEC-29`), modüldeki bayat yorumlar, tile-app `versionName`.
5. **Faz 8'in emekliliği:** K7 = (a) seçeneği Faz 8'i belirler: (i)'de Faz 7 ve 8 tümüyle emekli olur; (ii)'de Faz 8 ancak kısmen emekli olur, başlığı (`Main-Planing.md:221`) ve yol haritası satırı (`:126`) yeniden yazılır.
   - **Yanıt (2026-11-15):** (i). Yeni faz "ClaudeQB Phase 10" (klasör `Faz-10-Plans`); Faz 7 ve 8 tümüyle emekli, satırları ve bölümleri yerinde tarihli notla kalır.
6. **`Faz6.2`'nin VAL-BUILD bağı:** ledger `:98` (`Faz6.2`, `verified`) "`VAL-BUILD` still deferred to Phase 7 by design" diyor; Index `:177` doğrulamayı Faz 7'ye bağlıyor. Faz 7 emekli olunca bu doğrulama düşer mi, yeni bir alt plana mı taşınır?
   - **Yanıt (2026-11-15):** Düşer. ROM derlemesi bırakıldığı için (`DEC-28`) doğrulama konusuz; ledger `:98` ve Index `:177`'ye not düşülür, yeni alt plan açılmaz.
7. **Step 1'in yazamadığı Hetzner satırları:** `AUDIT-FIX-57` ayrıca `Project-Comprehension.md` (`CQ-13` `:25`, `EV-20` `:51`) ve `docs/reverse-engineering-toolchain.md:220`'yi kapsıyor. Step 1 yalnız `Main-Planing.md`'yi yazar; Step 2 `Planner-docs/` altına yazabilir ama Comprehension §3'teki sıcak nokta listesinde yok; toolchain belgesi ikisinin de sınırı dışında. Bunları kim, ne zaman düzeltir (koşu 21'de orkestratör ya da §10 yoluyla 12. denetim)? Step 1.5 (Autopsy) çalışırsa Comprehension ve Ontology onun yazma sınırı içindedir (`SKILL.md:93`; soru 8).
   - **Yanıt (2026-11-15):** Koşu 21'de orkestratör düzeltir: Comprehension `CQ-13`, `EV-20` ve toolchain `:220` (Ontology değişmez 11 zaten orkestratörün); 12. denetim doğrular.
8. **Oturum düzeni:** ClaudeQB Step 2'yi yeni bir oturuma devreder (`SKILL.md:11`; `workflow-quality.md:120` istisna anmadan "must" der); bütçe kuralı da Step 1 ile Step 2'yi ayrı oturumlara koyar (aşağıda, "Oturum düzeni ve bütçe"). Var olan bir projede ClaudeQB Step 1'den sonra Step 1.5'i (Autopsy) kendiliğinden çalıştırır (`SKILL.md:78-79`); bu projede Step 1.5 yalnız koşu 2'de çalıştı (ledger `:18`), Step 1 değişiklikleri (koşu 12, 16, 17) onu atladı. Koşu 21'in Step 2'si sınırlı olacak (yalnız yeni alt planlar; emsal: koşu 10, 13–15, 19 ve 20 "bounded amendment", koşu 12 "Step 2 + Step 1 amendment — bounded"; yeni alt plan yaratan sınırlı Step 2: koşu 18, yalnız Faz 7 ve 8, ledger `:39`; Step 1 değişikliği: koşu 17, `Main-Planing.md` ve Ontology, ledger `:38`; ledger §2), oysa `run-step2.md:27` bütün ana fazları ve destek belgelerini tam okumayı ister. Sınırlı Step 2 ve Step 1.5'in atlanıp atlanmayacağı onaylanıyor mu?
   - **Yanıt (2026-11-15):** Onaylandı: Step 1 ve Step 2 ayrı oturumlarda, Step 2 yalnız yeni alt planlarla sınırlı. Step 1.5 (Autopsy) atlanır.

**Açılışta ayrıca:** `2 · O5`'in FF, RID, push ve LSR sonuçları takip commit'iyle PROJECT_LOG §11'e yazıldı (2026-11-15). Açılışta `git ls-remote origin` ile yeniden doğrulanır (takip commit'inin push durumu dahil) ve PROJECT_LOG'un push durumunu anlatan cümleleri bu sonuca göre güncellenir (§6.5.1). Takip commit'i push edilmemişse `3 · O0` açılışta sorar (§0 adım 5).

Bu cümlelerin `2 · O3` kapanışındaki yerleri: §2.1 `:49`, §3.5 giriş cümlesi `:494`, §4 Push satırı `:653`, §8 `:803` ve `:844`, §9 `:893`. Depo silme durumunu anlatan yerler (silme ölçülünce Pencere 3 günceller; I2a ve I2b ölçüm sonucunu yalnız §2.6 ve §11'e yazar): §1 `:15`, §2.1 `:51`–`:52`, §3.1 `:292` ("girdiler GitHub'da"; `2 · O5` REV-1), §4 `:608` (`DEC-01` notu) ve `:634` (`DEC-30`), §8 `:846`, §9 `:893`–`:894`.

§2.6 her yazımda (takip commit'i dahil) aynı satır sayısıyla yazıldı, `2 · O5`'in REV-1 düzeltmeleri satır eklemedi; yerler yine de alıntıyla bulunur.

**Oturum düzeni ve bütçe (kullanıcı isteği, 2026-11-15; §0 adım 9):** Pencere 2'nin aşamaları 46–121 tur sürdü ve 323k–738k bağlama ulaştı (Ek A.7). Hedef 240k, oturum başına yaklaşık 30–34 yürütme turu ya da 15–20 yazım turudur. Varsayılan dağılım aşağıdadır; `3 · O1` yanıtlara göre kesinleştirir ve §1'e satırlarını ekler. Tahminler §0 adım 9'daki formülle, 20 KB'lık `NEXT_PROMPT.md` (açılış ≈ 35k) için hesaplandı.

| Oturum | Kapsam | Tahmin |
|---|---|---|
| `3 · O0` | Açılış ölçümleri (`W3OPN`, keşif envanterinin ilk satırı) ve "Açılışta ayrıca"; sekiz soru; üç scout (aşağıda); keşif envanteri bu bölüme (≤ 15 KB) | 35k + 25 × 6k ≈ 185k |
| `3 · O1` | Aşama ve görev tablosu, tahmin sütunuyla; kullanıcı onayı | 35k + 15 × 10k ≈ 185k |
| `3 · O2a` | Step 1: `Main-Planing.md` (metni kullanıcı onaylar); `--mode step1 --strict` | 35k + 15 × 12k ≈ 215k |
| `3 · O2b` | Step 2 kontratı: alt plan listesi, ortak bağlam, ledger, Index ve Ontology hedef tablosu | 35k + 15 × 12k ≈ 215k |
| `3 · O3a`, `3 · O3b` | Step 2 taslakları: oturum başına en çok üç alt plan (ortanca alt plan 19 KB); betikle doğrulanır, `cp` ile yerine konur | her biri 35k + 25 × 6k ≈ 185k |
| `3 · O4` | Ledger (satırlar 1–9 KB), Index ve Ontology; geçitler | 35k + 30 × 6k ≈ 215k |
| `3 · O5` | İncelemeler (dönüş ≤ 4 KB), FIX, kapanış; FF ve push (onay) | 35k + 30 × 6k ≈ 215k |

- **`3 · O0` scout'ları** (her biri ≤ 4 KB döner): S1 ClaudeQB yönergeleri (`SKILL.md`, First-, Autopsy- ve Second-Planner, `workflow-quality.md`, `run-step2.md`) ve doğrulayıcı kipleri; S2 Step 1 yüzeyleri (`Main-Planing.md`, `AUDIT-FIX-41`, `-42` ve `-57`, Comprehension ve Ontology yerleri); S3 ledger ve Index çapaları ile aday alt planlar için mevcut kanıt.
- **Step 1.5 (Autopsy)** çalışacaksa (soru 8) ayrı bir oturumdur: `Autopsy.md` 40 KB, Ontology 84 KB, Comprehension 55 KB; okuma scout'larla, yazım `cp` ile.

**Step 1 — `Main-Planing.md`** (CRLF; yalnız orkestratör; metni kullanıcı onaylar):
- Faz 7 ve Faz 8 §6 yol haritasından **silinmez**; satırlar ve bölümler yerinde, tarihli notla emekli edilir ("Retired 2026-11-13 by `DEC-28`"). Satır silmek `extra_phase_folder_without_main_phase` uyarısı üretir; `--strict` bunu hataya çevirir.
- K7 = (a) için iki seçenek; seçimi kullanıcı yapar: (i) yeni Faz 10 (klasör `Faz-10-Plans`; her yerde "ClaudeQB Phase 10" diye yazılır, çünkü `50MP-Entegrasyon-Plani.md`'nin Faz 10'u ayrı bir şeydir) ya da (ii) Faz 8'in kamera yarısının HyperOS 4'e yeniden hedeflenmesi (yeni alt planlar `Faz8.4` ve sonrası). Seçenek (ii) "Faz 7 ve 8 emekli" ile çelişir: Faz 8 ancak kısmen emekli olur; başlığı (`Main-Planing.md:221`, "Camera work on Android 16 and kernel LTS merge") ve yol haritası satırı (`:126`) kamera ve kernel işini birleştirdiği için ikisi de yeniden yazılır, ilk hücre `8` kalır (soru 5).
- R8 gerçekleşti (HAL `2a955e68…`); R9 konusuz. Hetzner ifadelerini yalnız `AUDIT-FIX-57` kapsar (`Sub-Planing-Audit.md:380`): `Main-Planing.md:211` Faz 7 bölümündedir ve emekli bölümle birlikte kapanır; `:75` (§3) ve `:265` (§7, R9) emekli bölümlerin dışındadır, ayrı düzenleme ister. Bulgu aynı ifadeyi dört yerde daha sayar: `Project-Comprehension.md` `CQ-13` (`:25`) ve `EV-20` (`:51`), Ontology değişmez 11 (`:429`), `docs/reverse-engineering-toolchain.md:220` (soru 7). Aynı Step 1 değişikliğine bağlı iki bulgu daha var: `AUDIT-FIX-41` §8 adım 5 (`:277`, AGC fotoğraf boyutu pini; Audit `:383`) ve `AUDIT-FIX-42` `:22`, `:61` ve `:288`'deki Android 16 / `beryl` ifadeleri (Audit `:384`).
- §4'teki hedef son durum ("From a clean AOSPA build…") K7 = (a)'ya göre yeniden yazılır.

**Ledger (orkestratör):** §2'ye koşu 21 satırı; §3'e yeni snapshot (`SNAP-…-MAIN`, Step 2 varsa `-SUBPLANS`). §4'te `Faz7.2`, `Faz7.3`, `Faz8.1`, `Faz8.3` → `superseded` (`Superseded By` kanıtlı olmalı; bugün dördünde de `-`); `Faz6.1` koşu 21'in kararıyla; `Faz6.2`'nin VAL-BUILD bağı (ledger `:98`, Index `:177`) soru 6'ya göre; yeni alt planlar `planned`. Silme yapıldıysa `DEC-30` yürütme notu; `DEC-32`'ye koşu 21 atfı.
**Index (orkestratör):** Emekli alt planlar üstü çizili ve "Do not revive" notlu; yeni girdiler eklenir.
**Ontology (orkestratör, bayt-korumalı):** Değişmez 10 (gerçekleşti) ve 11 (`:429`; emekli; Hetzner, `AUDIT-FIX-57`).
**Comprehension ve `docs/reverse-engineering-toolchain.md:220`:** sahibi soru 7'ye göre belirlenir; Step 1 ikisine de, Step 2 toolchain belgesine yazamaz.
**Step 2 — yeni alt planlar:** Paralel task ajanları her alt planın **taslağını** aynı oturumda `local://` altına yazar (§0 adım 8); son `Faz-N-Plans/*.md` dosyalarını orkestratör yazar (ClaudeQB: "parent writes final artifacts", `run-step2.md:17`). Biçim: H1 `# Faz N.M — …`; 13 başlık, her biri en az 20 karakter; §9'da uygulama sözleşmesi tablosu (`Path | State | Purpose | Validation Command IDs`; State ∈ existing, modified, proposed, generated, external, deferred); TODO/TBD yok; §3, §6, §8 ve §11 gövdelerinde 80+ karakterlik aynı cümle, mevcut 42 alt plan dahil, toplam 5 ya da daha çok kez geçmez (aynı dosyadaki tekrarlar da sayılır; doğrulayıcı `:201-202`, `:954-960`); numaralarda boşluk yok.
**Aday alt planlar** (koşu 21 kesinleştirir):
1. HyperOS 4 kamera yığınının salt-okunur ölçümü: değişmez 3 için servis adları (`setmode.sh:52-58`, `:79-83` AOSPA adlarını kullanıyor), `chcon` etiketleri, `/data/adb/ksu/.allowlist`, yönetici ve WebUI.
2. Sensör katmanı: v2.2 değişmeden HyperOS 4'te, smoke bracket ile (kurulum kullanıcıda).
3. 50MP HAL katmanının yeniden türetilmesi (yalnız K9 = evet).
4. Kutucuk/WebUI zinciri.
5. v2.3 sürümü: `Kullanim.txt`, sürüm yerleri, CHANGELOG, manifest; AON modülünün HyperOS 4'te gereksizliği.
6. AGC tuzak denetimi ve korumalı temizleme (kullanıcı kapsama alırsa).

**Geçitler:** `--mode step2 --strict` ve `--mode step3-preflight --strict`; `subplan_count` yeni toplamı gösterir.

**Doğrulayıcı tuzakları** (`validate_planner_docs.py`, `O2`'de 2026-11-14'te okundu; numaralar o dosyanın satırlarıdır):
- Yol haritası satırı `^\|\s*(\d+)\s*\|` ile okunur (`:163`). Faz 7/8 satırını silmek ya da ilk hücreyi `~~7~~` yapmak fazı ana plandan düşürür; var olan `Faz-7-Plans`/`Faz-8-Plans` klasörleri `extra_phase_folder_without_main_phase` uyarısı verir (`:1011-1013`). `--strict` her uyarıyı `strict_warning=…` hatasına çevirir (`:1286-1290`). §6'nın tamamı taranır (`### Phase N` alt bölümleri ve öteki tablolar dahil; `:391-400`, `:536-541`): ilk hücresi sayı olan her tablo satırı faz sayılır; emeklilik notları ve yeni tablolar ilk sütuna sayı koymaz.
- `superseded` §4 satırı kanıtlı bir `Superseded By` ister (`:848-849`, uyarı `ledger_superseded_missing_target`); boş hücre, `-`, `none`, `n/a` ve `unknown` kanıt sayılmaz (`UNKNOWN_CELL_VALUES`, `:284`).
- Denetim durumu dosyadaki ilk `… status: PASS|PASS_WITH_WARNINGS|BLOCKED` biçimli eşleşmeden okunur (büyük-küçük harf duyarsız; `overall audit status`, `final status`, `denetim durumu` biçimleri de sayılır; `:1070-1078`); bugün `Sub-Planing-Audit.md:18`. Yeni durumun üstünde eski bir durum alıntılanırsa o okunur. Değer ayıraçtan hemen sonra, yalnız boşlukla ayrılmış gelmeli (`:1071-1075`): `**Overall audit status: PASS_WITH_WARNINGS.**` eşleşir, `**Overall audit status:** PASS_WITH_WARNINGS` eşleşmez; dosyada başka eşleşme yoksa `audit_status_missing` hatası çıkar (`:1231`).
- Seçenek (i): klasörü olmayan `10` satırı `--strict` olmadan da hatadır (`missing_phase_folder`, `:1010`), alt plansız klasör de (`phase_has_no_subplans`, `:1039`). İkisi `--mode step2` ve üstünde çalışır, `--mode step1`'de çalışmaz (`:1328-1329`): Step 1 ile Step 2 arasında `--mode step1 --strict` ve, Step 1.5 çalışırsa, `--mode autopsy --strict` anlamlıdır (`autopsy` kipi Step 1 denetimine ek olarak `Autopsy.md`'yi (zorunlu), Ontology'yi, ledger'ı ve Comprehension'ı denetler, klasör kontrolü yapmaz; `:1330-1333`, `:854-889`; taban değeri Pencere 3'te ölçülür). Kipler: `step1`, `autopsy`, `step2`, `step3-preflight`, `step3`, `step4`, `all` (`:1317`).
- Alt plan dosya adı `FazN.M-` önekiyle başlar (büyük F), önekten sonrası küçük harfli kebab-case olmalı (`:157`; değilse `invalid_subplan_filename` hatası, `:582`); H1 ayıracı yalnız `—` ya da `-` (`:165`; en dash `–` `missing_or_invalid_h1` hatası verir, `:926`). Uygulama sözleşmesinde `Purpose` ve `Validation Command IDs` kanıtlı olmalı; `-` ya da `none` hatadır (`:990-993`).
- En az 160 karakterlik aynı `## 3. Description` ya da `## 7. Planned Work Breakdown` gövdesi üç ya da daha çok dosyada geçerse `repeated_section_body` uyarısı verir (`:949-952`, `:1045-1049`); `--strict`'te hata.
- Dosyası olmayan alt plana ledger §4 satırı `missing_ledger_subplan` uyarısı verir (`:829-830`): satırlar Step 2 dosyaları yazdıktan sonra eklenir. §4 tablosundaki boş satır tabloyu böler; ardından gelen satırlar başlıksız kalır ve sessizce okunmaz (`markdown_tables`, `:404-429`).
- `--mode step4 --strict` kuyruğu yalnız denetim dosyasından okur: 11. denetimin geçersiz kuyruğuyla da p0/p1 geçidi geçer (V2). Pencere 4'ten önce Step 4 başlatılmaz.

**ClaudeQB süreci:** Step 1'in handoff dosyası yok (`references/handoffs/` yalnız `run-step2.md`, `run-step3.md`, `run-step4.md`). Step 1 yalnız `Main-Planing.md`'yi yazar (`First-Planner.md:10-11`, `:363-364`); Step 2 yalnız `Planner-docs/` altına yazar (`Second-Planner.md:20-25`) ve `Main-Planing.md`'yi düzenleyemez (`:61`). `/claudeqb:claudeqb` komutunu Claude Code'da kullanıcı yazar (`SKILL.md:4`, `disable-model-invocation: true`); omp altında dosyalar mutlak yolla okunur, doğrulayıcı `py -3 <mutlak yol>` ile çalışır. Sınırlı Step 2 ve Step 1.5 için soru 8. Var olan bir projede ClaudeQB Step 1'den sonra Step 1.5'i (Autopsy) kendiliğinden çalıştırır (`SKILL.md:78-79`); Step 1.5 `Autopsy.md`'yi (CRLF), kanıt varsa `Project-Ontology.md` ve `Project-Comprehension.md`'yi de yazabilir (`SKILL.md:93`); Step 1 ve Step 1.5 var olan ledger'ı güncelleyebilir (`Second-Planner.md:45`). Step 1.5'in yönergesi `references/Autopsy-Planner.md` (`SKILL.md:90`). Atlanıp atlanmayacağı soru 8'dedir.

### 7.1 Keşif envanteri (`3 · O0`, 2026-11-15, ağaç `6632a18`)

`3 · O1`'in ve sonraki aşamaların girdisi: dört salt-okur scout (S1 ClaudeQB ve doğrulayıcı; S2 Step 1 yüzeyleri; S3 ledger ve Index; S4 aday alt planlar için depo kanıtı; §7'deki S3 bağlam güvenliği için ikiye bölündü). Satır numaraları `6632a18` ağacına aittir ve kayabilir; yerler alıntıyla doğrulanır. V = `validate_planner_docs.py`; skill dosyaları `…/claudeqb/0.2.1/skills/claudeqb/` altında; ledger, Index, Audit, Comprehension ve Ontology `Planner-docs/` altında. Kimlikler bu plana aittir (§3, Adlandırma).

| Kimlik | Konu | Olgu | Kaynak ve tarih |
|---|---|---|---|
| W3OPN | `3 · O0` açılışı | Dal `integrate/impl-96`, ağaç temiz, 76 commit, uç takip commit'i (`Window 2 follow-up: context budget and stage sizing`); `main` = `origin/main` = uç; `origin/main..HEAD` = 0; etiket yok; 350 izlenen dosya. `ls-remote`: `HEAD`, `main`, `integrate/impl-96` = takip commit'i (tam hash'ler eşleşti). Durum (b): reflog'da FF 08:58:01Z, push 08:58:04Z. `gh api`: `ishtar`, `android_local_manifests`, `android_device_xiaomi_ishtar`, `ishtar_cam_modes` 200 | git, `gh api`; 2026-11-15T11:57:29Z–11:57:56Z |
| W3F01 | Step 1 sınırı | Step 1 yalnız `Main-Planing.md` yazar (First-Planner.md:10-13, :363-364; SKILL.md:77). Ledger'ı (koşu satırı, snapshot) yalnız kullanıcı açıkça isterse günceller (First-Planner.md:78; Second-Planner.md:45); koşu 16 ve 17 böyle yaptı (ledger :37-38). Step 2'ye talimat `Main-Planing.md` §9'a yazılır (First-Planner.md:294-295); devir komutu SKILL.md:102 | S1, 2026-11-15 |
| W3F02 | `Main-Planing.md` biçimi | 11 sabit başlık, sırayla (V:28-40; yinelenen ya da sırasız başlık hata, V:371-389). §6'nın tamamında ilk hücresi sayı olan her tablo satırı faz sayılır (V:163, V:391-401, V:536-549): 7 ve 8 satırlarının ilk hücresi korunur, emeklilik notu öteki hücrelere yazılır, yeni 10 satırı eklenir; §6'ya başka sayılı tablo girmez | S1, 2026-11-15 |
| W3F03 | Doğrulayıcı kipleri | Kipler step1, autopsy, step2, step3-preflight, step3, step4, all (V:1317). Step 1'den sonra yalnız `--mode step1 --strict`; Step 2'den önce `--mode step2` `missing_phase_folder=Faz-10-Plans` verir (V:1010). Faz numaraları ardışık olmak zorunda değil (V:1008-1013), klasör içi alt plan numaraları ardışık (V:1040-1043). `subplan_count` geçerli adlı her alt plan dosyasını sayar (V:1005) | S1, 2026-11-15 |
| W3F04 | §7 tuzaklarının denetimi | "Doğrulayıcı tuzakları"ndaki 14 iddianın 14'ü doğru. Ek ya da düzeltilmiş numaralar: denetim durumu ayrıştırması V:1070-1084; superseded başlık eşleşmesi V:810; `--strict`'in eski ledger uyarısı istisnası V:1288; §6 taraması V:391-401 ve V:536-549 (`###` alt bölümleri dahil) | S1, 2026-11-15 |
| W3F05 | Step 1.5'in atlanması | SKILL.md:79 var olan projede Step 1.5'i bekler; tanımlı tek atlama boş depo (:80). Kullanıcının açık "farklı akış" kararı geçerli (SKILL.md:11); doğrulayıcı `Autopsy.md`'yi yalnız `--mode autopsy`'de ister (V:642-664). Ledger'da atlama kalıbı yok (yalnız koşu 2, :18); öneri: koşu 21 satırında ve `Main-Planing.md` §10'da bir cümle (`Autopsy.md` bayat kalır) | S1, S3; 2026-11-15 |
| W3F06 | Sınırlı Step 2 | Sınır meşru: fazlar 1–9 için durma kuralı karşılanmış (Second-Planner.md:602-612), var olan alt plan yinelenmez (run-step2.md:24; Second-Planner.md:115), emsal ledger :22, :28, :34-41. Yine de bütün fazların ve destek belgelerinin tam okuması gerekir (run-step2.md:16, :27); Step 2 `Main-Planing.md`'yi ve faz sırasını değiştiremez (Second-Planner.md:61-62). Index güncellenmezse `unindexed_subplan` hatası (V:1017): sınır Index'i de kapsar | S1, 2026-11-15 |
| W3F07 | Alt plan biçimi | Dosya `Faz10.M-kebab-case.md` (V:157); H1 `# Faz 10.M — Başlık`, yalnız em dash ya da tire (V:165, V:926); 13 sabit başlık (V:121-135); §9 tablosu Path, State, Purpose, Validation Command IDs, en az bir satır, State ∈ existing, modified, proposed, generated, external, deferred (V:965-993); `--strict`'te TODO, TBD, FIXME yasak (V:191-199) | S1, 2026-11-15 |
| W3F08 | Emeklilik ve oturum | Skill'de yalnız `superseded` var; kanıtlı `Superseded By` ister, örneğin `DEC-28` (V:848-849, V:284). "Do not revive" proje geleneği (Index :121, :124; Audit :310-311). workflow-quality.md:120: "Step 1 must hand off Step 2 as text for fresh Claude Code session"; skill'i yalnız kullanıcı çağırır (SKILL.md:4, :102); taze oturumda `--strict` (SKILL.md:161); Second-Planner.md:681-686'daki Step 3 metni SKILL.md:124'tekinden farklı | S1, 2026-11-15 |
| W3F09 | `Main-Planing.md` haritası | `##` başlıkları: §1 :6, §2 :26, §3 :43, §4 :77, §5 :91, §6 :113, §7 :245, §8 :271, §9 :284, §10 :302. Yol haritası başlığı :117, faz N satırı :118+N (1–9). Faz 9 var ("Release engineering", :233); "Phase 10" hiçbir yerde yok. Faz 7 bölümü :207–:219 ("Android 16 build environment", satır :125); Faz 8 bölümü :221–:231 ("Camera work on Android 16 and kernel LTS merge", satır :126); §4 hedefi :79 | S2, 2026-11-15 |
| W3F10 | Riskler ve denetim hedefleri | Risk kaydı tablo değil, kalın paragraflar (R12 :255, R4 ile R5 arasında); R8 :263, R9 :265, R10 :267. Hetzner üç yerde ("a rented Hetzner VDS"): :75 (§3), :211 (Faz 7), :265 (R9). `AUDIT-FIX-41` hedefi :277 (`4096x3072` pini; :24 aynı kilometre taşı); `AUDIT-FIX-42` hedefleri :22, :61, :288 ("Do not expand yet. Phases 7, 8, and 9…") | S2, 2026-11-15 |
| W3F11 | Kararlarla yanlışlaşan satırlar | `Main-Planing.md`'de 25 satır: :8, :10, :22, :24, :28, :30, :34, :51, :61, :73, :75, :79, :81, :83, :125, :126, :199, :201, :203, :205 (Faz 6, ROM derlemesini varsayıyor), :263, :265, :288, :298, :300. Scaleway, ksunext, SukiSU, HyperOS ve `DEC-28` dosyada geçmiyor | S2, 2026-11-15 |
| W3F12 | Audit | Durum satırı :18 `**Overall audit status: PASS_WITH_WARNINGS.**`; `AUDIT-FIX-57` :380, `-41` :383, `-42` :384; kuyruk metni :57, :156, :350. `-57`'nin (Scaleway) ve `-42`'nin (`DEC-24`/`DEC-26`) çözümleri `DEC-28` ile geçersiz: koşu 21 yeni ifadeyi seçer. `AUDIT-FIX-22` (:377) yazarını (`F8.1-10`, Faz 8) kaybeder | S2, 2026-11-15 |
| W3F13 | Comprehension | `CQ-13` :25 ("Ubuntu 22.04 LTS, Hetzner CCX53"), `EV-20` :51. Sıcak nokta listesi §3'te değil §6'da (başlık :136, maddeler :138–:141; :141 "50 MP … The active frontier"). Öteki bayat satırlar :9, :42, :45 (KernelSU-Next), :53, :95, :101, :120, :149, :167. :145'teki "Faz 10" yeni fazla karışabilir: metin "ClaudeQB Phase 10" der | S2, 2026-11-15 |
| W3F14 | Ontology ve toolchain | Ontology değişmez 10 :428 ("Blob binding"), 11 :429 (Hetzner CCX53); öteki yerler :8, :19 (`beryl`, Faz 7), :117, :118, :391, :393, :394, :447 (OQ-11). NUL baytlar :313 ve :316 (ikinci yama tablosu, başlık :311). `docs/reverse-engineering-toolchain.md:220` Hetzner satırı; başlık :213 "Boundary against the Phase 7 build toolchain": §7'nin tamamı (:213–:229) Faz 7'yi varsayar | S2, 2026-11-15 |
| W3F15 | Ledger geometrisi | Bölümler §1 :5, §2 :13, §3 :45, §4 :62, §5 :109, §6 :526, §7 :548, §8 :572. Tablo başlığı, satır başına boru, ilk–son satır: §2 :15, 6, :17–:41; §3 :47, 7, :49–:58; §4 :64, 10, :66–:107; §8 :574, 7, :576–:610. Tablo içinde eski boş satırlar: §2 :24, :27, :31, :33, :35; §3 :55; §8 :588, :590, :592 (tabloyu böler, V:404-429). Yeni satır son satırın hemen altına | S3, 2026-11-15 |
| W3F16 | Ledger koşu ve snapshot | §2: koşu 17 :38 "Step 1 amendment — Phase 7 and Phase 8 re-scoped"; 18 :39 "Step 2 — Second-Planner (… re-plan …)"; 19 :40 ve 20 :41 "Step 2 — bounded amendment". Koşu 20 kalıbı: "bounded: no phase re-decomposed, no sub-plan created or deleted, the set stays at 42, and no snapshot is cut"; koşu 12 :30 "Step 2 + Step 1 amendment — bounded". §3: MAIN :49–:52, `SNAP-2026-09-10-SUBPLANS` :58 etkin; ID deseni `SNAP-YYYY-MM-DD-` + MAIN, SUBPLANS ya da AUTOPSY; faz sayısı her satırda 9 | S3, 2026-11-15 |
| W3F17 | Ledger §4 | `Faz4.1` :87 ve `Faz4.7` :93 superseded, Superseded By `SNAP-2026-09-03-MAIN`. `Faz6.1` :97 implemented ("planning run 21 decides the row"); `Faz6.2` :98 verified ("`VAL-BUILD` still deferred to Phase 7 by design"; sonraki eylem `docs/aon-verification.md` §8.2); `Faz7.2` :100, `Faz7.3` :101, `Faz8.3` :104 planned; `Faz8.1` :102 implemented; dördünde Superseded By `-`. `Faz7.1` :99 ve `Faz8.2` :103 verified, 2026-11-13 notu yok | S3, 2026-11-15 |
| W3F18 | Ledger §8 | `DEC-27`…`DEC-32` :605–:610. `DEC-30` :608 "Execution pending … confirmed with `gh api` (404 = deleted)"; `DEC-32` :610 kapsamı koşu 21'e bırakır. Not kalıbı Status hücresine tarihli ek: `**UPDATED 2026-11-13 (…):**` (:602), `**Update 2026-09-10:**` (:601); `DEC-31` :609 "ANSWERED … and executed". §8 karar sırasıyla dizili, kimliğe göre değil | S3, 2026-11-15 |
| W3F19 | Index | §1 :12, §2 :20, §3 :72, §4 :162 (4a :182, 4b :207, 4c :232, 4d :256), §5 :273, §6 :290, §7 :305–:415. Emekli giriş biçimi :121 (üstü çizili ad, "superseded … Do not revive it to unblock anything."). Faz 7/8 yerleri :36–:37, :144, :146–:148, :150, :152–:154, :179–:180, :262–:267, :275–:279, :293. :177 "whose verification is registered against Phase 7" (`VAL-BUILD` dizesi yok). Phase 10 yerleri: tablo :38'den, blok :160'tan, öncelik 16 :180'den, "4e" :271'den, koşu notu :415'ten sonra; sayılar :292–:293 | S3, 2026-11-15 |
| W3F20 | Aday 1: kamera yığını | `setmode.sh` `cameraserver`, `vendor.camera-provider`, `vendor.camera-provider-2-7-ext`'i durdurur ve başlatır (:52-58, :79-83); HyperOS probe'unda üçüncüsü `-2-7-ext-uvc` (Ek A.2). Her `chcon` `u:object_r:vendor_file:s0` (`post-fs-data.sh:70`, `setmode.sh:256`, `halpatch.sh:114`, `ishtar-aon-fix/post-fs-data.sh:32-33`). Allowlist yalnız `action.sh:56`; WebUI `ksu.exec`, `ksu.toast`, `ksu.enableEdgeToEdge` kullanır (`index.html:193-209`, `:337`) | S4, 2026-11-15 |
| W3F21 | Aday 1: depoda olmayanlar | SukiSU paketi ve WebUI etkinliği, allowlist yolu, HyperOS dosya etiketleri, tam kamera servis listesi, modül `system/` overlay'inin metamodülsüz bağlanıp bağlanmadığı depoda yok: salt-okur probe ister (zamanı `3 · O1`'de) | S4, 2026-11-15 |
| W3F22 | Aday 2: sensör katmanı | `customize.sh:14`, `:20-28` sensör md5 tutmazsa kurulumu durdurur; HyperOS sensörü tutar (PROJECT_LOG §2.3). HAL koruması kurulumda yalnız uyarır (:36-50); açılışta `post-fs-data.sh:101-107` sensör mount'undan (:72) sonra çıkar: yalnız 50MP katmanı atlanır. `action.sh:153` ve `index.html:187` 50MP'yi hâlâ sunar. Smoke işaretleri `smoke.sh:275-278`; sabitler kurulu modülden okunur (:52-65): kurulum öncesi anlık görüntünün sensör ve HAL alanları geçersiz | S4, 2026-11-15 |
| W3F23 | Aday 4: kutucuk ve WebUI | `com.rifsxd.ksunext` kodda yalnız `WebUiActivity.java:15` (ön-derlenmiş `tile-app.apk` içinde). Sürüm yalnız `AndroidManifest.xml:11-12` (versionCode 11, versionName 2.1); modül güncellemeyi md5 ile anlar (`action.sh:48-54`). Uzun basış `QS_TILE_PREFERENCES` (:42) → `WebUiActivity` → `su -c` (`Sh.java:16`). SukiSU izi yok | S4, 2026-11-15 |
| W3F24 | Aday 4: sistem uygulaması fikri | Proje modüllerinde emsal yok; modüller mount'u kendileri yapar (`ishtar-aon-fix/module.prop:6`); tek not üçüncü taraf (`docs/rom-build-device-notes.md:129`). `scripts/build-release.py`'de `system/**` kuralı yok (:63-66): böyle bir dosya sürüm derlemesini bozar | S4, 2026-11-15 |
| W3F25 | Aday 5: v2.3 | Sürüm yerleri `module.prop:3-4`, `customize.sh:2`, `Kullanim.txt:1` (v1.9), tile manifest, `CHANGELOG.md:22`, üretilen manifest, `README.md:20`, `:94`. `Kullanim.txt`'nin 13 bayat ifadesi PROJECT_LOG :852–:866'da, S4 üç tane daha buldu; modülde 15 bayat yorum. `ishtar-aon-fix` HyperOS'ta etkisiz: dosya varsa çıkar (`post-fs-data.sh:12-15`), ROM dosyayı taşıyor (`README.md:21`) | S4, 2026-11-15 |
| W3F26 | Aday 6: AGC tuzakları | `docs/phase3-preconditions.md:71-119` yedeksiz; `:99` yönlendirmesi canlı dosyayı yazmadan önce boşaltır; sahip ve etiket AOSPA'ya sabit (:83-85). Yedek-önce, üç korumalı, sınanmış şablon `docs/agc-12mp-configuration.md:100-143`. Önerilen yeni yollar: `docs/hyperos4-adaptation-notes.md`, `scripts/agc-trap-clean.sh` | S4, 2026-11-15 |
| W3F27 | Kapsam dışı kaymalar | `docs/recovery-runbook.md:113` `setmode.sh:253-255`'i anıyor, bugün `:254-256`; `docs/agc-12mp-configuration.md:381` smoke'un yalnız tuzak anahtarının varlığını raporladığını söylüyor (IMPL-80'den beri bayat). §10 adayı | S4, 2026-11-15 |
| W3F28 | `3 · O1` için açık konular | (1) `Faz7.2`, `7.3`, `8.1`, `8.3` satırlarını kim superseded yapar: açık kullanıcı isteğiyle Step 1 ya da `3 · O4`'te orkestratör. (2) Soru 7 Step 1 sınırı dışında: kullanıcı onaylı sapma olarak ledger notu. (3) Faz 9'un emekli ROM derlemesine bağı denetlenmedi. (4) Aday 1 probe'unun zamanı. (5) `AUDIT-FIX-42`/`-57`'nin yeni ifadesi ve `AUDIT-FIX-22`'nin yazarı. (6) Step 1.5 atlama cümlesi | S1–S4, 2026-11-15 |
| W3P01 | Yönetici ve WebUI (`PRB1`–`PRB3`) | `com.sukisu.ultra` versionCode 41140, versionName `v4.3.0-r1`: kullanıcı beyanı doğrulandı; `com.rifsxd.ksunext` ve başka kök yöneticisi yok. `ksu://webui` işleyicisi `com.sukisu.ultra/.ui.hdhrsdynpwdActivity` (rastgele etkinlik adı). `.ui.webui.WebUIActivity` için `resolve-activity --brief` "No activity found": dışa kapalı ya da adı farklı; kutucuğun kökle `am start` denemesi `Faz10.4`'te | PRB, 2026-11-15T13:01:41Z–13:01:43Z |
| W3P02 | Kök, allowlist, mount (`PRB4`–`PRB6`) | `4.3.0-r1:KernelSU`, `41140`, `ksud 4.3.0-r1 (uapi: 6)`; adb kabuğunda `su` diyalogsuz çalıştı (`u:r:ksu:s0`). `/data/adb/ksu/.allowlist` var; `com.ishtar.cammodes` sayısı 0. `/data/adb/metamodule` yok, `metamodule=` taşıyan modül yok. init ad alanında `/adb/modules/` kökenli 6 bind mount (4 `data/app`, 1 `system/lib64`, 1 `system/priv-app`), KSU kaynaklı mount 0: başka bir modül uygulamayı kendi bind mount'uyla `priv-app`'e koyuyor | PRB, aynı |
| W3P03 | Kamera servisleri ve etiketler (`PRB7`, `PRB8`) | Çalışan: `cameraserver`, `vendor.camera-provider` (`/odm/bin/hw/vendor.qti.camera.provider-service_64`), `vendor.camera-provider-2-7-ext-uvc`. `vendor.camera-provider-2-7-ext` (virtual camera) ve `virtual_camera` rc'de tanımlı, çalışmıyor: `setmode.sh`'in yeniden başlatması onu başlatır [ÇIKARIM]. HAL ve sensör dosyası `u:object_r:vendor_file:s0` (modüldeki `chcon` ile aynı); `/odm/lib64/hw` dizini `vendor_hal_file` | PRB, aynı |
| W3P04 | AGC ve kutucuk (`PRB9`, `PRB10`) | AGC tercihleri `u0_a478`, `app_data_file:s0:c222,c257,c512,c768`; AOSPA'da `u0_a450`, `c194,c257` (`docs/phase3-preconditions.md:83-85` sabitleri tutmaz). Tuzak anahtarları `org.codeaurora.snapcam_preferences.xml`'de. HyperOS kutucuk kaydında `com.ishtar.cammodes` yok | PRB, aynı |

### 7.2 Aşama ve görev planı (`3 · O1`, 2026-11-15)

**Onay:** kullanıcı, 2026-11-15 (form: "onay"; dört soruda öneriler). `PRB` aynı gün yürütüldü; `3 · O2a` ve sonrası ayrı oturumlardır (§0, "Döngü").

**`W3O1OPN` (açılış, 2026-11-15T12:36Z):** dal `integrate/impl-96`, ağaç temiz, 78 commit, uç `Window 3 O0 follow-up: hand-off for stage 3 O1`; `origin/main..HEAD` = 2; `main` = `origin/main` = `Window 2 follow-up: context budget and stage sizing`; etiket yok; 350 izlenen dosya. `ls-remote`: `HEAD`, `main`, `integrate/impl-96` = `main` (tam hash eşleşti). `gh api` (12:36:42Z–12:36:44Z): `ishtar`, `android_local_manifests`, `android_device_xiaomi_ishtar`, `ishtar_cam_modes` 200. Bağlamın ilk ölçümü 65k (Ek A.7).

**Dört soru** (yanıtlar tarihle yazılır):
1. **Dal:** `integrate/impl-96` sürer mi? Öneri: sürer (Pencere 2 kalıbı). Push kuralı (`git push origin main integrate/impl-96`; §3, Ek A.5, `NEXT_PROMPT.md` §6 madde 17) ve FF komutu değişmez; FF yalnız `3 · O5`'te. Yeni dal bu üç yeri ve devir metinlerini değiştirir, kazancı yalnız addır.
   - **Yanıt (2026-11-15):** Sürer; FF yalnız `3 · O5`'te.
2. **Salt-okur cihaz ölçümü (`PRB`):** Öneri: bu oturumda, onaydan sonra ve kapanıştan önce; yalnız aşağıdaki PRB1–PRB10 komutları. Sonuç §7.1'e `W3P` satırları olarak yazılır ve `Faz10.1`–`Faz10.4`'ün kanıtıdır (`W3F21`, `W3F31`). Ertelenirse aynı komutlar `3 · O2b` açılışında çalışır.
   - **Yanıt (2026-11-15):** Bu oturumda; kullanıcı telefonun bağlı ve hazır olduğunu bildirdi. `PRB` 13:01:41Z–13:01:43Z'de `dc27e5d0`'da yürütüldü; çıktının kimlik taraması temiz (LUHN15 0, anahtar sözcük 0); `PRB3` paketi `com.sukisu.ultra` kaldı; sonuç §7.1 `W3P01`–`W3P04`.
3. **Alt plan kimlikleri:** aşağıdaki tablo (`Faz10.1`–`Faz10.5`, klasör `Planner-docs/Faz-10-Plans`, "ClaudeQB Phase 10"). Dosya adlarının son eki `3 · O2b` kontratında kesinleşir.
   - **Yanıt (2026-11-15):** Öneri kabul: `Faz10.1`–`Faz10.5` aşağıdaki tablodaki gibi.
4. **Hetzner satırlarının aşaması (soru 7):** Öneri: `3 · O4`, orkestratör: Comprehension `CQ-13` ve `EV-20`, `docs/reverse-engineering-toolchain.md:220`, Ontology değişmez 11. `AUDIT-FIX-57` ailesi tek commit'te kapanır; 12. denetim doğrular, §10 yolu gerekmez.
   - **Yanıt (2026-11-15):** `3 · O4`.

**Alt planlar (ClaudeQB Phase 10):**

| Kimlik | Aday | Konu | Oturum | Kanıt | Bağımlılık |
|---|---|---|---|---|---|
| `Faz10.1` | 1 | HyperOS 4 kamera yığınının salt-okur ölçümü ve kaydı: servis adları (değişmez 3), `chcon` etiketleri, allowlist, yönetici ve WebUI | `3 · O3a` | `W3F20`, `W3F21`, `PRB`; Ek A.2 `D1`–`D11`, `M1` | — |
| `Faz10.2` | 2 | Sensör katmanı: v2.2 değişmeden HyperOS 4'te, smoke bracket ile (kurulum kullanıcıda); 50MP seçeneği HyperOS 4'te kapalı (K9 = hayır); `setmode.sh` servis adları | `3 · O3a` | `W3F22`, `M1`, `PRB`; PROJECT_LOG §2.3 | `Faz10.1` |
| `Faz10.3` | 6 | AGC tuzak denetimi ve yedekli, korumalı temizleme (HyperOS 4) | `3 · O3a` | `W3F26`; Ek A.2 `TRAP`; `PRB` | `Faz10.1` |
| `Faz10.4` | 4 | Kutucuk ve WebUI zinciri: SukiSU'ya uyarlama; aynı arayüzlü sistem uygulaması fikri değerlendirilir | `3 · O3b` | `W3F23`, `W3F24`, `PRB` | `Faz10.1` |
| `Faz10.5` | 5 | v2.3 sürümü: `Kullanim.txt` (`DEC-29`), sürüm yerleri, CHANGELOG, manifest, modül yorumları, tile-app `versionName`; `ishtar-aon-fix`'in HyperOS 4'teki yeri | `3 · O3b` | `W3F25`; §10 (modül yorumları) | `Faz10.2`–`Faz10.4` |

Aday 3 (50MP HAL) düştü (K9 = hayır, `DEC-33`). Numara sırası uygulama sırasıdır; `3 · O3a` yalnız 10.1–10.3'ü yazar, böylece klasörde numara boşluğu oluşmaz (V:1040-1043).

**Oturumlar** (tahmin §0 adım 9: açılış ≈ 35k, 20 KB'lık devirle; tur başına ≈ 6k yürütme, ≈ 12k kontrat ve uzun metin):

| Aşama | Kapsam | Görevler | Kapı ve geçit | Tahmin | Önkoşul |
|---|---|---|---|---|---|
| `3 · O1` | Plan ve onay; `PRB`; kapanış | `PRB` | plan onayı (`PRB` dahil); onayda bağlam ölçümü; kimlik taraması | 35k + 15 × 10k ≈ 185k; ölçülen 206k (plan sunumu, ≈ 24 tur) | `3 · O0` |
| `3 · O2a` | Step 1: `Main-Planing.md` (aşağıdaki Step 1 listesi) | `ST1-R` → `ST1-D` → `ST1-A` → `ST1-W` | metin onayı (kullanıcı); `--mode step1 --strict` | 35k + 10k okuma + 15 × 12k ≈ 225k | `3 · O1` |
| `3 · O2b` | Step 2 kontratı (§7.3): alt plan sözleşmesi, ortak bağlam, `3 · O4` hedef tablosu | `ST2-R` → `ST2-K` | bayt, boru, kimlik | 35k + 10k okuma + 15 × 12k ≈ 225k | `3 · O2a` |
| `3 · O3a` | Step 2 taslakları `Faz10.1`–`Faz10.3` | `SP1` ∥ `SP2` ∥ `SP3` → `CPa` | taslak betiği; ara durum (aşağıda) | 35k + 25 × 6k ≈ 185k | `3 · O2b` |
| `3 · O3b` | Step 2 taslakları `Faz10.4`, `Faz10.5` | `SP4` ∥ `SP5` → `CPb` | taslak betiği; ara durum | 35k + 20 × 6k ≈ 155k | `3 · O3a` |
| `3 · O4` | Ledger, Index, Ontology, Hetzner satırları; geçitler | `I3a` ∥ `I3b` → `GATE3` | `step2` ve `step3-preflight` `--strict`; V1–V3 yeni taban; bayt, boru, kimlik | 35k + 33 × 6k ≈ 233k | `3 · O3b` |
| `3 · O5` | İncelemeler, düzeltme, kapanış, FF, push | `REV-4` ∥ `SEC-C` → `FIX3` → `C3` → `FF` → `RID` → `PUSH` → `LSR`, `DEL3` | FF ve push onayı | 35k + 30 × 6k ≈ 215k | `3 · O4` |

Hiçbir aşama 240k'yı aşmıyor; birleşim yok (`3 · O3b` + `3 · O4` ≈ 388k). Kalibrasyon: `3 · O1` plan sunumunda ≈ 24 turda 206k'daydı (tahmin 185k); fark zorunlu okuma (≈ 50 KB ≈ 28k) ve uzun düşünme, bu yüzden `3 · O2a` ve `3 · O2b`'ye 10k okuma eklendi. Orkestratör uzun metni okumaz ve yazmaz: taslak `local://`'da, uygulama `py -3` betiğiyle (edit yankısı yok). `3 · O4` sınıra en yakın; 300k'da §0 adım 7.

**Görevler** (alt ajanlar doğrulayıcı, test ve format çalıştırmaz; dönüş bloğu §3; sıcak noktalara yalnız taslak). Uzun taslaklar (`ST1-D`, `SP1`–`SP5`, `I3a`) geniş bağlamlı salt-okur scout'a verilir, `local://`'a yazar: 100K bağlamlı `task` ajanı ≈ 67 KB girdide taştı (§10, `O5` W6 maddesi). `task` yalnız küçük düzeltmelerde (`FIX3`):

| Kimlik | Aşama | Ajan | İş | Yazar | Yasak | Kabul | Doğrulama | Bağımlı |
|---|---|---|---|---|---|---|---|---|
| `PRB` | `3 · O1` | orkestratör (adb) | `W3F21` olgularının salt-okur ölçümü | plan §7.1 (`W3P` satırları) | cihaz durumu, AGC tercihleri, cihaza yazma | her komutun sonucu kayıtlı; kimlik değeri yok | yalnız `PRB` tablosu; kimlik taraması | plan onayı |
| `ST1-R` | `3 · O2a` | scout ×2 | `Main-Planing.md` tam okuma ve çapalar; First-Planner kuralları | `local://` | depo | ≤ 4 KB; yerler içerikle doğrulanmış | — | `3 · O1` |
| `ST1-D` | `3 · O2a` | scout (taslak, geniş bağlam) | Step 1 değişikliklerinin satır satır taslağı | `local://` | depo | Step 1 listesinin her maddesi; 11 başlık sırayla | taslak betiği | `ST1-R` |
| `ST1-A` | `3 · O2a` | kullanıcı | Step 1 metninin onayı | — | — | "onay" | — | `ST1-D` |
| `ST1-W` | `3 · O2a` | orkestratör | taslağı `py -3` betiğiyle uygular | `Planner-docs/Main-Planing.md` | öteki dosyalar | CRLF korunur, NUL 0 | bayt sayımı; `--mode step1 --strict` | `ST1-A` |
| `ST2-R` | `3 · O2b` | scout ×3 | Step 2'nin tam okuması (fazlar, destek belgeleri, 42 alt plan); ledger, Index, Ontology çapaları | `local://` | depo | ≤ 4 KB | — | `3 · O2a` |
| `ST2-K` | `3 · O2b` | orkestratör | §7.3: alt plan başına kapsam, kanıt, §9 yolları ve tek sahip; ortak bağlam; `3 · O4` hedef tablosu | plan §7.3 | `Planner-docs/` | her alt plan ve hedef satır tanımlı | bayt, boru, kimlik | `ST2-R` |
| `SP1`–`SP3` | `3 · O3a` | scout ×3 (taslak, geniş bağlam) | `Faz10.1`–`Faz10.3` taslakları | `local://` | depo | `W3F07` biçimi, §7.3 kapsamı, tekrar kuralı | taslak betiği | `ST2-K` |
| `CPa` | `3 · O3a` | orkestratör | taslakları `cp` ile yerine koyar; Index'e yalnız yazılan dosyaların Phase 10 girdileri | `Planner-docs/Faz-10-Plans/`, `Sub-Planing-Index.md` | öteki dosyalar | betik geçti; ara durum tablosu | `--mode step2 --strict`, `--mode all` | `SP1`–`SP3` |
| `SP4`, `SP5`, `CPb` | `3 · O3b` | scout ×2 (taslak); orkestratör | `Faz10.4`, `Faz10.5` | `3 · O3a` gibi | `3 · O3a` gibi | `3 · O3a` gibi | `3 · O3a` gibi | `CPa` |
| `I3a` | `3 · O4` | scout (taslak); orkestratör | ledger: §2 koşu 21; §3 snapshot; §4 dört superseded, `Faz6.1`/`Faz6.2` notları, beş yeni `planned`; §8 `DEC-33`, `DEC-32` atfı, silme ölçülürse `DEC-30` notu | ledger (orkestratör) | — | yalnız ekleme; kontrattaki hücre değişiklikleri | difflib, bayt | `CPb` |
| `I3b` | `3 · O4` | orkestratör | Index'te emekli girdiler (Faz 7/8, `Faz6.1`; `:258`, `:279`); Ontology değişmez 10 ve 11; Comprehension `CQ-13`, `EV-20`; toolchain `:220` | bu dört dosya | — | NUL ve satır sonları korunur | bayt | `CPb` |
| `GATE3` | `3 · O4` | orkestratör | geçitler | — | — | aşağıdaki son durum | V1–V3; `step2`, `step3-preflight` `--strict`; kimlik taraması | `I3a`, `I3b` |
| `REV-4` | `3 · O5` | reviewer (parçalı) | Pencere 3 diff'i: doğruluk, kontrat, doğrulayıcı tuzakları, eksik kanıt | `local://` | depo | P0/P1 yok ya da düzeltildi | — | `GATE3` |
| `SEC-C` | `3 · O5` | security-reviewer | push öncesi sır ve kimlik incelemesi (`W3P` satırları dahil) | `local://` | depo | P0/P1 yok | — | `GATE3` |
| `FIX3` | `3 · O5` | task | sıcak nokta dışı düzeltmeler (sıcak noktalar orkestratörde) | bulgunun dosyası | sıcak noktalar | bulgu kapandı | `GATE3` yeniden | `REV-4`, `SEC-C` |
| `C3`, `FF`, `RID`, `PUSH`, `LSR`, `DEL3` | `3 · O5` | orkestratör | kapanış commit'i; FF (onay); Ek A.5 kimlik kontrolü (FF'den sonra, push'tan hemen önce); push (onay); `ls-remote` karşılaştırması; silinecek depoların ölçümü | git | — | onaylar alındı; hash'ler eşleşti | `ls-remote` | `FIX3` |

**Step 1 listesi** (`3 · O2a`, yalnız `Main-Planing.md`; Step 1 ledger'a yazmaz; metni kullanıcı onaylar):
1. Faz 7 ve 8: yol haritası satırları ve bölümleri yerinde, ilk hücre `7`/`8` kalır, tarihli emeklilik notu (`DEC-28`); yeni satır tam `| 10 |` ile başlar, `### Phase 10` bölümü "ClaudeQB Phase 10" adıyla beş alt plan temasını sırasıyla anar (V:163, V:539-541).
2. §4 hedef son durumu (`:79`) K7 = (a)'ya göre; `W3F11`'in 25 satırı; Faz 6 bölümü (`:195`–`:205`, `:61`, `:276`; `Faz6.1` aşağıda); Faz 9 yalnız `:288` ve `:300`.
3. `AUDIT-FIX-57` (`:75`, `:211`, `:265`), `AUDIT-FIX-41` (`:277`), `AUDIT-FIX-42` (`:22`, `:61`, `:288`) için yeni ifade; R8 gerçekleşti, R9 konusuz.
4. §9 Step 2 devri yeniden yazılır: sınırlı Step 2, yalnız Phase 10 alt planları; tarihli not biçimi (`:300` emsali).
5. §10'a Step 1.5 atlama cümlesi: `Autopsy.md` bayat kalır; Comprehension ve Ontology'nin öteki bayat satırları (`W3F13`, `W3F14`) 12. denetime kalır.

**`W3F28` açık konuları ve kararlar:**
- (1) `Faz7.2`, `7.3`, `8.1`, `8.3` → `superseded`, `3 · O4`'te orkestratör. Superseded By = koşu 21'in MAIN snapshot kimliği (emsal `Faz4.1`, `Faz4.7`), gerekçe `DEC-28`; doğrulayıcı boş olmayan her değeri kabul eder (V:848, V:284). `Faz6.1` (`implemented`; ledger `:97` "planning run 21 decides the row") aynı biçimde `superseded`: yapı yok, Audit `:314` "`Faz7.3` adım 3'ten önce verified deme" der. `Faz6.2` `verified` kalır, tarihli `DEC-28` notu alır (soru 6).
- (2) Soru 7'nin Hetzner düzeltmeleri Step 1 ve Step 2 sınırı dışındadır: koşu 21 ledger satırında kullanıcı onaylı sapma notu (`3 · O4`).
- (3) Faz 9 ROM derlemesine bağlı değil (`Faz9.1`–`9.3` `verified`; S5). `Main-Planing.md` `:288`, `:300` Step 1'de; Index `:258`, `:279` `3 · O4`'te; `Faz9.2`:54'teki Android 16 cümlesi sınırlı Step 2 dışında: §10, 12. denetim.
- (4) `PRB` zamanı: soru 2.
- (5) `AUDIT-FIX-41`, `-42`, `-57`'nin yeni ifadesi Step 1 metninde (kullanıcı onaylar). Yazarını kaybeden `AUDIT-FIX-22` (`F8.1-10`), `-37` (`F7.3-08`) ve `-50` (`F8.3-08`) 12. denetimin yeni kuyruğunda atanır; koşu 21 satırı bunu anar.
- (6) Step 1.5 atlama cümlesi `Main-Planing.md` §10'da (`3 · O2a`) ve koşu 21 ledger satırında (`3 · O4`).

**Ara durumlar ve geçitler** (S5 ve S7 okumasıyla öngörü; aşama açılışında ölçülür):

| Aşamadan sonra | Kip | Beklenen | Çıkış |
|---|---|---|---|
| `3 · O2a`, `3 · O2b` | `step1 --strict` | bulgu yok | 0 |
| `3 · O2a`, `3 · O2b` | `all` | `missing_phase_folder=…Faz-10-Plans` (V:1010) ve denetim uyarısı; beklenen ara durum | 1 |
| `3 · O3a`, `3 · O3b` | `step2 --strict` | bulgu yok (`CPa`/`CPb` Index girdileriyle; girdisiz dosya `unindexed_subplan`, dosyasız girdi `missing_index_target`) | 0 |
| `3 · O3a`, `3 · O3b` | `all` | yalnız denetim uyarısı; `subplan_count` 45, sonra 47 | 0 |
| `3 · O4` | `step2`, `step3-preflight` `--strict` | bulgu yok | 0 |
| `3 · O4` | V1 `all` | yeni taban: `subplan_count=47`, `warning_count=1` | 0 |
| `3 · O4` | V2 `step4 --strict` | taban (`strict_warning` yalnız) | 1 |

Kırmızıya dönüş yolları: alt planda TODO/TBD/FIXME (V:947); ≥ 160 karakterlik aynı §3 ya da §7 gövdesi üç dosyada (V:1049); §3, §6, §8, §11'de ≥ 80 karakterlik aynı cümle 5 kez (V:624, V:1055); ledger §4'te ters tırnaklı yol (V:828) ya da tablodan boş satırla ayrılmış satır (V:420). Ledger §2 ve §3 satırlarını V okumaz (V:93-103); Audit'in hazırlık satırları 12. denetimde düzelir.

**Sıcak noktalar** (yalnız orkestratör): `Main-Planing.md` (`3 · O2a`); `Sub-Planing-Index.md` (`3 · O3a`, `3 · O3b`, `3 · O4`); ledger, Ontology, Comprehension, toolchain belgesi (`3 · O4`); `Faz-10-Plans/` (`3 · O3a`, `3 · O3b`); bu dosya, PROJECT_LOG §2.6/§11 ve `NEXT_PROMPT.md` (her kapanış); git. `Sub-Planing-Audit.md` Pencere 3'te yazılmaz.

**`PRB` komutları** (salt-okur; S6 tasarımı). `%TEMP%`'teki `py -3` betiği sabit PRB1–PRB10 listesini `subprocess.run(["platform-tools/adb.exe", "-s", "dc27e5d0", "shell", yük])` ile çalıştırır (kabuk tırnağı ve MSYS dönüşümü yok); çıktı geçici dosyaya yazılır, okunmadan önce kimlik taraması yapılır. PRB3'teki `com.sukisu.ultra`, PRB1/PRB2 başka bir yönetici paketi bulursa o paketle değişir. Başka komut çalışmaz; `am start` yok (arayüz açar):

```text
PRB1  pm list packages --show-versioncode | grep -iE 'sukisu|ksu|kernelsu|rifsxd|weishu|apatch|magisk|ishtar'
PRB2  cmd package query-activities --brief -a android.intent.action.VIEW -d ksu://webui
PRB3  dumpsys package com.sukisu.ultra | grep -m3 -E 'versionName=|versionCode=|lastUpdateTime='; cmd package resolve-activity --brief -n com.sukisu.ultra/.ui.webui.WebUIActivity
PRB4  su -v; su -V; timeout 20 su -c '/data/adb/ksud -V; id -Z'
PRB5  timeout 20 su -c 'ls -la /data/adb/ksu; ls -ld /data/adb/metamodule; grep -il metamodule= /data/adb/modules/*/module.prop; grep -ac com.ishtar.cammodes /data/adb/ksu/.allowlist'
PRB6  su -c 'cat /proc/1/mountinfo' | grep -E '^[0-9]+ [0-9]+ [0-9]+:[0-9]+ /adb/modules/' | cut -d' ' -f5 | cut -d/ -f2-3 | sort | uniq -c; su -c 'cat /proc/1/mountinfo' | grep -cE ' - [^ ]+ KSU '
PRB7  getprop | grep -E '^\[init\.svc\.[^]]*camera'; grep -rhoE '^service [^ ]*camera[^ ]* [^ ]+' /system/etc/init /vendor/etc/init /odm/etc/init 2>/dev/null | sort -u; ps -A -o LABEL,NAME | grep -i camera
PRB8  ls -lZ /odm/lib64/hw/camera.qcom.so /odm/lib64/camera/com.qti.sensormodule.ishtar_semco_imx989_wide.bin; ls -ldZ /odm/lib64/hw /odm/lib64/camera
PRB9  timeout 20 su -c 'ls -ldZ /data/data/org.codeaurora.snapcam/shared_prefs; ls -lZ /data/data/org.codeaurora.snapcam/shared_prefs/org.codeaurora.snapcam_preferences.xml; grep -l -e pref_raw_key -e pref_fix_resolution_key /data/data/org.codeaurora.snapcam/shared_prefs/*.xml'
PRB10 settings get secure sysui_qs_tiles
```

| Kimlik | Ölçülen | Kök | Alt plan |
|---|---|---|---|
| PRB1, PRB2, PRB3 | Yönetici paketi ve sürümü; `ksu://webui` işleyicisi; WebUI etkinliğinin varlığı | hayır | 10.1, 10.4 |
| PRB4, PRB5 | `su` ve `ksud` sürümü, `su` alanı; allowlist (yalnız sayım); metamodül | evet | 10.1, 10.2, 10.4 |
| PRB6 | init ad alanındaki modül bind mount'ları (iki yol bileşeni) ve KSU kaynaklı mount sayısı | evet | 10.2 |
| PRB7, PRB8 | Kamera servis adları, rc tanımları, HAL alanları; HAL ve sensör dosyalarının SELinux etiketleri | hayır | 10.1, 10.2 |
| PRB9 | AGC tercih dizininin ve dosyasının sahibi ve etiketi; tuzak anahtarlı dosyanın adı (değer basılmaz) | evet | 10.3 |
| PRB10 | HyperOS kutucuk kaydı | hayır | 10.4 |

Hiçbir komut yazmaz, mount etmez, özellik ayarlamaz, servis başlatıp durdurmaz, kurulum yapmaz; SukiSU `su` kullanımını günlüğüne yazabilir [ÇIKARIM]. Geniş `getprop` dökümü yok; allowlist yalnız sayılır. Çıktı §7.1'e `W3P` satırları olarak, kimlik değeri olmadan yazılır. Onayda bağlam ölçülür: `PRB` ve kapanış 280k'yı aşacaksa, telefon bağlı değilse ya da bir izin diyaloğu çıkarsa `PRB` aynı komutlarla `3 · O2b` açılışına kayar (diyalog fiziksel eylemdir, kullanıcıya sorulur).

**Yeni olgular (`3 · O1`, 2026-11-15; salt-okur scout'lar, cihaza komut yok):**

| Kimlik | Konu | Olgu | Kaynak |
|---|---|---|---|
| W3F29 | Faz 6 ve 9 | Faz 6 "AON fix upstreaming" (`Main-Planing.md:124`, `:195`–`:205`); `Faz6.1` `implemented` (IMPL-03), `Faz6.2` `verified` (IMPL-75), ikisinde de `DEC-28` notu yok. Faz 9: `Faz9.1`–`9.3` `verified` (ledger `:105`–`:107`); ROM'a bağ yalnız `Faz9.2`:54, Index `:258`, `:279`. Audit `:345` `AUDIT-FIX-50`'nin, `:377` `-22`'nin, `:382` `-37`'nin yazarı emekli alt planlarda. Alt plan boyları 15–20 KB; H1 kalıbı `# Faz 9.1 — Reproducible Release Build` | S5 |
| W3F30 | Doğrulayıcı kipleri | `step1` yalnız `Main-Planing.md`'yi denetler (V:1328, :627-638); denetim kapıları yalnız `step3`, `all`, `step4`'te (V:1218-1254). Index'te her `Faz-N-Plans/FazN.M-…md` yolu toplanır (V:158, :901-907): girdisiz dosya `unindexed_subplan` (V:1017), dosyasız girdi `missing_index_target` (V:1019). Dosyasız ledger satırı `missing_ledger_subplan` (V:830); satırsız dosya bulgu vermez; ledger yolu tırnaksız (V:484, :828). Emekli dosyalar H1'i ve 13 başlığı korur (V:924-944) | S7 |
| W3F31 | SukiSU ve WebUI | SukiSU-Ultra v4.3.0-r1 sürüm kodu 41140 (probe `:358` ile aynı); yönetici paketi varsayılan `com.sukisu.ultra`; WebUI etkinliği `.ui.webui.WebUIActivity`, `exported="false"`: kökle başlatılır. r1 modül kimliğini yalnız URI sorgusundan okur: kutucuğun `--es id` çağrısı etkinliği kapatır; çalışan biçim `-d 'ksu://webui?id=<modül>'`. `index.html:337` `enableEdgeToEdge`'i argümansız çağırır | S6, cihazda ölçülmedi; github.com/SukiSU-Ultra/SukiSU-Ultra (v4.3.0-r1) |
| W3F32 | Mount, allowlist, 2026-11-13 kökü | KernelSU v3 ve sonrası modülün `system/` ağacını yalnız metamodülle bağlar (kernelsu.org/guide/metamodule.html); probe'da `/data/adb/metamodule` yok; bizim modül `system/` taşımaz, kendi bind mount'unu yapar (`post-fs-data.sh:72`, `:127`): sistem uygulaması fikri metamodül ister. Allowlist yolu `/data/adb/ksu/.allowlist` (`action.sh:56` ile aynı; `main` dalında doğrulandı). 2026-11-13'te `su -c id` adb kabuğundan çalıştı (`u:r:ksu:s0`, probe `:272-274`) | S6 |

**`3 · O2a` notu (2026-11-15):** DEC metinleri ledger'dan doğrulandı: `DEC-28` (`:606`) yalnız Faz 7 ve 8'i, `DEC-32` (`:610`) yalnız modülün HyperOS 4'e uyarlanmasını anar; Phase 10, Faz 7/8'in emekliliği ve Faz 6'nın ROM hedefinin emekliliği `Main-Planing.md`'de koşu 21'in seçimi olarak yazıldı. `3 · O2b` için açık konu: `run-step2.md`'nin 6. adımı plan snapshot'ı değiştiyse Step 2'yi durdurur; yeni §9 koşu 21'in MAIN snapshot'ını kimin kaydedeceğini söylemez (ledger §3, `I3a`). Karar §7.3 kontratında verilir.

### 7.3 Step 2 kontratı (`3 · O2b`, 2026-11-15)

**Onay ve kaynak:** plan tablosu kullanıcıya sunuldu, onay 2026-11-15 (form "onay"; dal `integrate/impl-96` sürer). Girdi: `ST2-R` üç salt-okur scout (ClaudeQB Step 2 belgeleri ve `Main-Planing.md`; 42 alt plan; ledger, Index, Ontology, Comprehension, toolchain) ve orkestratörün doğrulayıcı fonksiyonlarıyla yaptığı tarama. Okurlar: `SP1`–`SP5`, `CPa`, `CPb`, `I3a`, `I3b`. Numaralar `Window 3 O2a` kapanışındaki ağaca aittir; içerikle doğrulanır.

**Snapshot kararı (`3 · O2a` notundaki açık soru):**
- `run-step2.md:25`: "If the active plan snapshot changed, stop and request or perform replanning." ClaudeQB snapshot'ı tanımlamaz ve yazarını söylemez (`planning-ledger.md:33`, `:57`); Step 2 ledger'ı yazmak zorunda değildir (`Second-Planner.md:42-45`). Depo kuralı ledger §3'tür: `SNAP-YYYY-MM-DD-MAIN`/`-SUBPLANS`, kaynak, tarih, faz ve alt plan sayısı (hash yok); etkinler `SNAP-2026-09-10-MAIN` (`:52`) ve `SNAP-2026-09-10-SUBPLANS` (`:58`).
- Emsal: `Main-Planing.md`'yi değiştiren koşu MAIN snapshot'ını keser (koşu 17 `:38`, koşu 12 `:51`); alt plan ekleyen Step 2 SUBPLANS'ı keser (`:56`–`:58`); sınırlı ekler kesmez (`:40`, `:41`).
- **Karar:** koşu 21'in Step 2'si durmaz. Değişiklik aynı koşunun onaylı Step 1'idir: yeniden planlama yapılmıştır. Etkin plan bugünkü `Main-Planing.md`'dir: sha256 `6790b6aed65fe6ae69eb6920e9187b4cc8484a0408838207c6c058f2117b7cc2`, 77.019 B, 406 satır, CRLF, NUL 0, 10 faz (`3 · O2a`, 14:10:06Z).
- `3 · O3a` ve `3 · O3b` açılışta bu değerleri ölçer; tutmazsa beklenmedik durumdur (§0 adım 6). Taslaklar §1'de kaynak snapshot olarak `SNAP-2026-11-15-MAIN`'i anar (emsal `Faz8.3:5`). Yeni snapshot satırlarını ve eski satırların "active" işaretlerini `3 · O4`'te `I3a` yazar (hedef tablosu); `Main-Planing.md:359`'un "It writes no other file" sınırı böylece korunur.

**Alt plan sözleşmesi** (klasör `Planner-docs/Faz-10-Plans/`; konu metni `Main-Planing.md:284`–`:288`, kabul sinyalleri `:302`–`:306`; ad emsali `Faz2.2-flash-v21-…`):

| Kimlik | Dosya | H1 | Bağımlılık | Taslak | Oturum |
|---|---|---|---|---|---|
| `Faz10.1` | `Faz10.1-hyperos4-camera-stack-survey.md` | `# Faz 10.1 — HyperOS 4 Camera Stack Survey` | — | `SP1` | `3 · O3a` |
| `Faz10.2` | `Faz10.2-hyperos4-sensor-layer.md` | `# Faz 10.2 — HyperOS 4 Sensor Layer` | `Faz10.1` | `SP2` | `3 · O3a` |
| `Faz10.3` | `Faz10.3-agc-trap-audit-and-guarded-cleanup.md` | `# Faz 10.3 — AGC Trap Audit and Guarded Cleanup` | `Faz10.1` | `SP3` | `3 · O3a` |
| `Faz10.4` | `Faz10.4-sukisu-tile-and-webui-chain.md` | `# Faz 10.4 — SukiSU-Ultra Tile and WebUI Chain` | `Faz10.1` | `SP4` | `3 · O3b` |
| `Faz10.5` | `Faz10.5-v23-release.md` | `# Faz 10.5 — v2.3 Release` | `Faz10.2`–`Faz10.4` | `SP5` | `3 · O3b` |

| Kimlik | Kapsam | Kanıt |
|---|---|---|
| `Faz10.1` | Salt-okur ölçüm ve kayıt, her olgu ölçüm tarihiyle: kamera servis adları ve yeniden başlatma sırası (Ontology değişmez 3), HAL ve sensör dosyalarının SELinux etiketleri, allowlist (yalnız sayım), SukiSU-Ultra yöneticisi ve WebUI giriş noktası, modül mount'ları ve metamodül. Cihaza yazma yok; komutlar `PRB1`–`PRB10` sınıfında; kayıt öteki dört alt plandan önce yazılır (`:386`) | `W3F20`, `W3F21`, `W3F31`, `W3F32`, `W3P01`–`W3P03`; Ek A.2 `D1`–`D11`, `M1` |
| `Faz10.2` | v2.2 değişmeden HyperOS 4'te, smoke bracket içinde (kurulum kullanıcıda): sensör koruması geçer, HAL koruması kapalı başarısız olur (`post-fs-data.sh:101-107`); `setmode.sh` servis kümesi HyperOS 4'e göre (`-2-7-ext-uvc` çalışır, `-2-7-ext` çalışmaz); durdurmada istemci HAL'den önce, başlatmada HAL istemciden önce (Ontology değişmez 3); `50mp` HyperOS 4'te motor düzeyinde reddedilir (`DEC-33`); `50mp` dışındaki modlar geçer, yeniden başlatmada kalır, 1080p60/4K60 etkilenmez (`:303`) | `W3F20`, `W3F22`, `W3P02`, `W3P03`; Ek A.2 `D4`, `D5`, `M1` |
| `Faz10.3` | AGC tuzak denetimi ve yedek-önce, korumalı temizleme betiği (`docs/agc-12mp-configuration.md:100-143` şablonu): sahip ve etiket HyperOS'tan okunur (`u0_a478`; `docs/phase3-preconditions.md:83-85` sabitleri tutmaz), yedek alınıp denetlenmeden yazma yok; `pref_camera_picturesize_back_key` yazılmaz, `sed -i` ve `.agc` içe aktarma yok; her AGC yazımı kullanıcı onaylı ve smoke bracket'lı (`:304`) | `W3F26`, `W3P04`; Ek A.2 `D9`, `TRAP` |
| `Faz10.4` | Kutucuk ve WebUI zinciri SukiSU-Ultra'ya: `WebUiActivity.java:15` paketi, kökle `-d 'ksu://webui?id=<modül>'` çağrısı (işleyici adı rastgele, çalışırken çözülür), `index.html:337` `enableEdgeToEdge`, allowlist ve kutucuk kaydı; `50mp` arayüzden kalkar (`action.sh:30`, `:153`, `index.html:187`, manifest'teki `.FullResTile`, `strings.xml`, `service.sh` günlük metni; `DEC-33`); sistem uygulaması fikri metamodül ve `build-release.py:63-66` ile değerlendirilip kaydedilir, kurulmaz (`:305`) | `W3F23`, `W3F24`, `W3F31`, `W3F32`, `W3P01`, `W3P02`, `W3P04` |
| `Faz10.5` | v2.3: `Kullanim.txt` (`DEC-29`; PROJECT_LOG `:852`–`:866` ve S4'ün üç ifadesi), sürüm yerleri (`module.prop:3-4`, `customize.sh:2`, tile manifest `:11-12`, `CHANGELOG.md:22`, `README.md:20`, `:94`, üretilen manifest), bayat modül yorumları (§10 listesi), tile-app `versionName` 2.1 → 2.3; `ishtar-aon-fix` HyperOS 4'te etkisiz, yeri kararla kaydedilir; sürüm `docs/release-checklist.md` ve `scripts/build-release.py` ile (`Faz9.1:128`'deki `.sh` adı kaymadır) (`:306`) | `W3F25`; Ek A.2 `E3`, `D6`, `REL`, `T3` |

**§9 yolları ve tek sahip.** Değiştirilen ya da yeni her yolun (`proposed`, `modified`, `generated`) tek sahibi vardır; sahipler `Faz10.1`–`Faz10.4` arasında ayrıktır, çünkü 10.2–10.4 paralel yürüyebilir. Öteki alt planlar o yolu `existing` yazar (emsal `Faz3.7:143`). Tek istisna sıralı son alt plandır: `Faz10.5`, 10.2–10.4'ün dosyalarına yalnız sürüm dizesi ve bayat yorum için `modified` satırı ekler ve eklediğini adlandırır (`Faz3.8:120` kalıbı).

| Sahip | Yazılan yollar (State) |
|---|---|
| `Faz10.1` | `docs/hyperos4-adaptation-notes.md` (proposed); `scripts/hyperos4-probe.py` (proposed); `Planner-docs/Project-Ontology.md` (modified, değişmez 3); `Planner-docs/Project-Comprehension.md` (modified, HyperOS 4 olguları) |
| `Faz10.2` | `ishtar-cam-modes/setmode.sh` (modified); `ishtar-cam-modes/halpatch.sh`, `ishtar-cam-modes/post-fs-data.sh`, `scripts/smoke.sh` (bracket gerektirirse modified, yoksa existing) |
| `Faz10.3` | `scripts/agc-trap-clean.sh` (proposed); `docs/agc-12mp-configuration.md`, `docs/phase3-preconditions.md` (modified) |
| `Faz10.4` | `ishtar-cam-modes/action.sh`, `ishtar-cam-modes/service.sh`, `ishtar-cam-modes/webroot/index.html`, `ishtar-cam-modes/tile-app/AndroidManifest.xml`, `ishtar-cam-modes/tile-app/res/values/strings.xml` (modified); `ishtar-cam-modes/tile-app.apk` (generated, izlenmez); `docs/hyperos4-tile-webui-notes.md` (proposed) |
| `Faz10.4` | `ishtar-cam-modes/tile-app/java/com/ishtar/cammodes/WebUiActivity.java`, `ishtar-cam-modes/tile-app/java/com/ishtar/cammodes/FullResTile.java`, `ishtar-cam-modes/tile-app/java/com/ishtar/cammodes/BaseTile.java` (modified) |
| `Faz10.5` | `ishtar-cam-modes/Kullanim.txt`, `ishtar-cam-modes/module.prop`, `ishtar-cam-modes/customize.sh`, `CHANGELOG.md`, `README.md`, `docs/aon-verification.md` (modified); `docs/release-manifest.md`, `dist/ishtar-cam-modes-v2.3.zip` (generated, zip izlenmez); `docs/release-checklist.md`, `scripts/build-release.py`, `ishtar-aon-fix/module.prop` (gerekirse modified); sürüm eki (modified): `action.sh:7`, `:17`; `service.sh:8-12`; `AndroidManifest.xml:5`, `:11-12`, `:52-54`; `BaseTile.java:17` |

- `snapshots/` ortak ve yalnız eklemelidir: her alt plan `generated` yazar, her yeni dosyanın adı kendi `Faz10.M` etiketini taşır (`<tarih-saat>__Faz10.M__<ad>`; `Faz3.7:71`), var olan dosya değişmez.
- Bayat modül yorumlarının hepsi `Faz10.5`'tedir (`Main-Planing.md:288`, plan §10): `customize.sh:62` kendi dosyasında, öteki altısı sürüm ekiyle; `Faz10.4` bu satırlara dokunmaz. Derlenen APK ve zip depoya girmez (değişmez 9).
- Phase 10 yazma yolu olmayanlar: ledger, Index, Audit, `Main-Planing.md` (süreç dosyaları), `docs/reverse-engineering-toolchain.md` (`I3b`), `docs/recovery-runbook.md` (§10), `ishtar-cam-modes/blobs/`, `agc-50mp-yama/` (HAL katmanı kapalı, `DEC-33`).
- Yollar klasörle değil dosya adıyla yazılır (`Second-Planner.md:402`). Tabloda olmayan bir yazma yolu gereken taslak onu eklemez, `open_issues`'ta bildirir; orkestratör `CPa`/`CPb`'de karar verir.

**Ortak bağlam** (`SP1`–`SP5` görev metnine girer; scout'lar salt-okurdur, taslağı `local://`'a yazar, dönüş bloğu §3):
- Biçim (`W3F07`): İngilizce; LF; H1 em dash ile; H1'den sonra boş satır ve hemen `## 1. Context` (42 dosyanın hepsi böyle); 13 başlık aynen ve sırayla (V:121-135), `###` yok; her bölüm en az 20 karakter.
- §9: başlık `| Path | State | Purpose | Validation Command IDs |`; kimlikler tablonun üstündeki madde listesinde tanımlanır (yeni: `VAL-…` (proposed) —, ödünç: `(from Faz N.M)`; `Faz9.1:118`, `Faz3.1:106`). Yeni kimlikler `VAL-10M-AD` biçimindedir (örnek `VAL-101-PROBE`): beş taslak paralel yazılsa da çakışmaz. İş kalemleri `F10.M-NN` (`Second-Planner.md:333`).
- §10 sırası: Depends on, Blocks, Required decisions, infrastructure, human approvals, session risk, subagents (`Faz9.1:136`); kullanıcı eylemi `Required human approvals:` satırında ve `VAL-MANUAL` benzeri kimlikte. §13 denetlenebilir maddelerdir.
- Tekrar kuralı: 2026-11-15 taramasında 42 dosyanın §3, §6, §8, §11'indeki 2.030 aday cümlenin hiçbiri iki kez geçmiyor; ≥ 160 karakterlik §3/§7 gövde tekrarı da yok. Taslak bu kontratın, `Main-Planing.md`'nin ya da başka bir alt planın 80+ karakterlik cümlesini kopyalamaz; her cümle kendi alt planı için yazılır (V:201-202, :1045-1055).
- TODO, TBD, FIXME ve yer tutucu yok (V:191-199); Purpose ve kimlik hücresi boş, `-` ya da `none` olmaz (V:990-993); yol depoya göreli, `..` yok.
- Kimlik değeri yok: IMEI, seri numarası (proje cihazı `dc27e5d0` dışında), `persist.sys.miui.sno` ve tercih değerleri yazılmaz; allowlist yalnız sayılır.
- `DEC-33` (K9 = hayır: 50MP HAL katmanı HyperOS 4'te kapalı, sensör katmanı sürer) ledger'a `3 · O4`'te girer; taslaklar kimliği şimdiden anar (`Main-Planing.md:119`, `:280` gibi).
- Değişmezler (PROJECT_LOG §5) §5 ve §11'e alt plana uyan biçimde girer: 50MP yeni kanıtsız açılmaz (`DEC-14`); geniş RAW tablosu daralmaz; tercih dosyasına doğrudan yazım, `sed -i` ve `.agc` içe aktarma yok; `50mp` ile DCG/LN birbirini dışlar; AOSPA kanıtı HyperOS 4'e ölçülmeden taşınmaz; cihaz eylemi kullanıcıda, onaylı ve bracket'lı; adb yalnız `-s dc27e5d0`; depoya `*.apk`, `*.zip`, `*.keystore`, `camera.qcom.so` girmez.
- **Not (`3 · O3a`, 2026-11-16, `SEC` P2):** kimlik değeri kuralı plan, alt plan ve belge metnini bağlar. Değiştirilmemiş `scripts/smoke.sh` çıktısı (`snapshots/`) muaftır: AGC ayar değerlerini (`prefs.trap.*`, pin) taşır, bunlar kimlik değildir; yine de kimlik taramasından geçer ve seri başlığı `dc27e5d0` olur. `SP4` ve `SP5` aynı kurala uyar; `3 · O4` notu PROJECT_LOG §5'e taşır.
- **Not (`3 · O3b`, 2026-11-16, `CPb` kararı, `:707`):** haritaya iki ek. `ishtar-cam-modes/tile-app/build.sh` `Faz10.4`'ün (modified: `:81`'deki `python` çağrısı bu makinede yalnız `py -3` ile çalışır). `ishtar-cam-modes/tile-app.apk` `Faz10.5`'in sürüm eki istisnasında (generated: yalnız v2.3 sürüm artışından sonraki yeniden derleme). `res/drawable/ic_camera.xml`, `W3F27` yolları ve `.gitignore` haritaya girmedi (§10).
- **Not (`3 · O3b`, devam):** `Faz10.4` `FullResTile.java`'yı siler; State sözlüğünde silme yok, satır `modified` kalır ve Purpose silmeyi söyler. `Faz10.2`'nin servis listesi ağaçta değilse `Faz10.4` `VAL-104-SWITCH`'i erteler; `Faz10.5` onu ödünç alır ve kurulum sonrası bracket'ta yürütür.

**Step 2 yazımı (`CPa`, `CPb`):** yalnız beş dosya ve Index (`Main-Planing.md:359`). `CPa`: üç dosya; Index'te faz tablosu satırı (`:38`'den sonra), "Detected phase count" (`:24`) 10, Phase 10 bloğu (`:160`'tan sonra, kalın paragraf ve maddeler) ve 10.1–10.3 girdileri, §4 öncelik listesinde Phase 10 (`:180`'den sonra), sayılar (`:292`–`:293`) 45. `CPb`: iki dosya, 10.4–10.5 girdileri, sayılar 47. Geçit §7.2 ara durum tablosundadır.

**`3 · O4` hedef tablosu** (ledger CRLF, yalnız ekleme ve aşağıdaki hücreler; boş satır eklenmez, V:404-429):

| Hedef | Yer | Değişiklik | Kaynak |
|---|---|---|---|
| `I3a`-1 | ledger §2, `:41`'den sonra (6 boru) | Koşu 21 satırı: Step 1 + sınırlı Step 2; iki snapshot; Hetzner düzeltmeleri kullanıcı onaylı sapma; Step 1.5 atlandı; `AUDIT-FIX-22`, `-37`, `-50` 12. denetime; `Main-Planing.md` sha256; `3 · O4`'ün Step 1 ve Step 2 dışındaki yazımları (Index, Ontology, Comprehension, toolchain) onaylı §7.2'ye dayanır ve tek tek anılır; doğrulayıcı sonuçları | `W3F28` (2), (5), (6); inceleme P2 |
| `I3a`-2 | ledger §3, `:58`'den sonra (7 boru); `:52` ve `:58` Notes; `:60` | `SNAP-2026-11-15-MAIN` (10 faz) ve `SNAP-<3 · O3b tarihi>-SUBPLANS` (10 faz, 47 alt plan); `:52` ve `:58`'e tarihli "SUPERSEDED … by …" notu (`:51`, `:57` emsali); `:60`'taki etkin snapshot cümlesine tarihli not | Snapshot kararı; inceleme P1 |
| `I3a`-3 | ledger §4 `:97`, `:100`, `:101`, `:102`, `:104` | `Faz6.1`, `7.2`, `7.3`, `8.1`, `8.3` → `superseded`; Superseded By `SNAP-2026-11-15-MAIN`; değişen hücreler Status, Superseded By, Updated At ve Validation Evidence'ın başına eklenen tarihli kalın not (`:87` emsali, gerekçe `DEC-28`); hücrelerin geri kalanı aynen kalır | `W3F28` (1), `Main-Planing.md:364` |
| `I3a`-4 | ledger §4 `:98` | `Faz6.2` `verified` kalır; Validation Evidence'ın başına tarihli `DEC-28` notu | `Main-Planing.md:364` |
| `I3a`-5 | ledger §4, `:107`'den sonra (10 boru) | Beş `planned` satır `Faz10.1`–`10.5`; Snapshot ID `SNAP-<3 · O3b tarihi>-SUBPLANS` (`:105`–`:107` emsali); yol tırnaksız (V:828); dosyalar var olduktan sonra (V:830) | `CPa`, `CPb` |
| `I3a`-6 | ledger §8, `:610`'dan sonra (7 boru) | `DEC-33` | §2 K9 |
| `I3a`-7 | ledger §8 `:610` ve `:608` | Status hücresine tarihli ek (`:602` kalıbı): `DEC-32`'ye atıf notu (Phase 10 koşu 21'in seçimi); `DEC-30`'a not yalnız bir silme ölçülürse (404) | §7.2 `3 · O2a` notu |
| `I3a`-8 | ledger §7 `:550` | Tarihli "karşılandı" notu (`:554`, `:556`, `:558` emsali) | inceleme P3 |
| `I3b`-1 | Index Phase 7 (`:144`, `:147`–`:148`, `:179`, `:265`, `:266`), Phase 8 (`:150`, `:152`, `:154`, `:180`, `:263`, `:267`, `:269`), `Faz6.1` (`:141`, `:169`), ek yerler (`:36`–`:37`, `:177`, `:275`–`:278`, `:294`) | Beş superseded girdi `:121` biçiminde; fazlara tarihli `DEC-28` notu; `Faz7.1` (`:146`, `:262`) ve `Faz8.2` (`:153`, `:264`) `verified` kalır, üstü çizilmez | `W3F19`; inceleme P2 |
| `I3b`-2 | Index `:258`, `:279`; 4e bölümü (`:271`'den sonra); §7 notu (`:415`'ten sonra) | Faz 9'un ROM bağı; koşu 21 özeti | `W3F28` (3) |
| `I3b`-3 | Ontology `:428` (değişmez 10), `:429` (11) | 10 gerçekleşti, 11 emekli (Hetzner); NUL `:313`, `:316` bayt düzeyinde korunur | `W3F14`; §7 Ontology maddesi |
| `I3b`-4 | Comprehension `:25` (`CQ-13`), `:51` (`EV-20`) | Hetzner satırları tarihli notla düzeltilir | `W3F13`, soru 7 |
| `I3b`-5 | `docs/reverse-engineering-toolchain.md:220` (başlık `:213`) | Hetzner cümlesi tarihli notla | soru 7 |

Dokunulmayanlar: ledger §5 `:525`, §7 `:567`, §8 `:606` tarihseldir; koşu 21 satırı onları anar. Satırlar `3 · O4` açılışında içerikle yeniden bulunur (`CPa`/`CPb` Index'i kaydırır).

## 8. Pencere 4 — 12. denetim (Step 3)

- `run-step3.md`: yalnız `Planner-docs/Sub-Planing-Audit.md` yazılır (orkestratör). En fazla 3 salt-okur reviewer (kapsam, hazırlık, güvenlik; roller `run-step3.md:17`, sayı sınırı bu planın seçimi) paralel çalışır.
- **Oturum düzeni (2026-11-15, §0 adım 9):** Denetim 42 alt planın tamamını (≈ 0,93 MB, ortanca 19 KB) ve koşu 21'in yenilerini okur; denetim dosyası bugün ≈ 57 KB. Reviewer başına girdi ≤ 400 KB tutulur: roller klasör dilimleriyle bölünür (≈ 9 reviewer çalışması), oturum başına en çok üç reviewer. *(2026-11-17: 47 alt plan, 1.141.813 B (`W4F04`); 6 çalışma, 2 inceleme oturumu (§8.2 karar 3).)*
- **Varsayılan dağılım:** `4 · O0` keşif; `4 · O1+O2` plan ve denetim kontratı (birleşik, onayla); üç inceleme oturumu (`4 · O3a`–`4 · O3c`); `4 · O4` denetim dosyasının birleştirilmesi ve geçitler; `4 · O5` kapanış. Bulgular oturumlar arasında depodaki bir dosyada taşınır (§0 adım 8); dosya `Planner-docs/` dışındadır, yerini `4 · O1+O2` seçer. *(2026-11-17: `O1` ve `O2` ayrı oturum; inceleme `4 · O3a`, `4 · O3b`; dosya kökte `AUDIT12_FINDINGS.md`; §8.2.)*
- Tuzaklar: Doğrulayıcı denetim durumunu dosyadaki ilk `status:` eşleşmesinden okur; başlıkta eski denetimin durumu alıntılanmaz; değer ayıraçtan hemen sonra gelmeli (§7, doğrulayıcı tuzakları). H1 ve 15 `##` başlık birebir, tekil ve sıralı; her `##` gövdesi en az 20 karakter (`W4F10`, `W4F13`). Bulgu kimlikleri `AUDIT-FIX-58`'den devam eder.
- Beklenen (§8.2 karar 2): 7 SUPERSEDED (`Faz7.2`, `7.3`, `8.1`, `8.3`, `Faz4.1`, `Faz4.7`, `Faz6.1`); `Faz4.6` DEFERRED; yeni alt planlar READY, READY_WITH_WARNINGS ya da gerekçeli NEEDS_REPAIR.
- Geçit (§8.2 karar 1): `--mode all` çıkış 0; `--mode step3 --strict` yalnız `strict_warning=step4_has_nonblocking_warnings` (denetim `PASS_WITH_WARNINGS` kaldıkça çıkış 1; `W4F11`, `W4F13`). Step 4 önkoşulu `p0_findings=0`, `p1_findings=0`.

### 8.1 Keşif envanteri (`4 · O0`, 2026-11-16/17, ağaç `081790f`)

`4 · O1+O2`'nin girdisi: açılış ölçümleri ve üç salt-okur scout (S1 boyut ve dilim; S2 Audit, doğrulayıcı ve Step 3 rolleri; S3 12. denetime yönlendirilenler). Satır numaraları `081790f` ağacına aittir; yerler alıntıyla doğrulanır. V = `validate_planner_docs.py`; skill dosyaları `…/claudeqb/0.2.1/skills/claudeqb/` altında; ledger, Index, Audit, Comprehension ve Ontology `Planner-docs/` altında. Scout'ların `local://` ayrıntıları oturumla gider (§0 adım 8); gereken olgular bu tablodadır. Kimlikler bu plana aittir (§3, Adlandırma).

| Kimlik | Konu | Olgu | Kaynak ve tarih |
|---|---|---|---|
| W4OPN | `4 · O0` açılışı | Dal `integrate/impl-96`, ağaç temiz, 87 commit; uç C3 `081790f` (`--grep '^Window 3:'` tek commit); etiket yok; 355 izlenen dosya; §1'de ilk `pending` Pencere 4. Yayın: `main` = `origin/main` = uç, `origin/main..HEAD` = 0; `ls-remote`: `HEAD`, `main`, `integrate/impl-96` = uç (tam hash); reflog: `3 · O5`'te FF 22:05:00Z, push 22:05:35Z; soru gerekmedi | git; 2026-11-16T22:09:57Z |
| W4F01 | Snapshot ve depolar | `Main-Planing.md` sha256 `6790b6ae…`, 406 satır, 77.019 B, CRLF, NUL 0; ledger 662 satır, CRLF, NUL 0; Index 443, Ontology 453 (NUL 2: `:313`, `:316`), Comprehension 176, toolchain 246, hepsi LF. `gh api -i`: `ishtar_cam_modes`, `ishtar`, `android_local_manifests`, `android_device_xiaomi_ishtar` 200; silme yok, silme cümleleri değişmedi | betik, `gh api`; 2026-11-16T22:10:02Z–22:10:05Z |
| W4F02 | Taban geçitleri | `step2`, `step1`, `step3-preflight` `--strict`: bulgu yok, çıkış 0. V1 `all` çıkış 0, yalnız `step4_has_nonblocking_warnings=P2:1,P3:9`; `subplan_count=47`, `index_reference_count=47`, `phase_folder_count=10`. V2 `step4 --strict` yalnız `strict_warning`, çıkış 1. V3 `SELF-TEST: PASS`, sha256 `407fb9be…` aynı. Hepsi taban değerinde | V, `build-release.py`; 2026-11-16T22:11:08Z |
| W4F03 | Kimlik taraması, `step3` ölçümü | Ek A.5 (`%TEMP%/idscan.py` A.5 ile aynı): `value_lines=6`, `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=26` → PASS; 24'ten artış C3 yamasının iki bağlam satırı (PROJECT_LOG, ledger). `--mode step3` (11. denetimin dosyasıyla; taban değil): çıkış 0, `audit_status=PASS_WITH_WARNINGS`, P0 0, P1 0, P2 1, P3 9, tek uyarı `step4_has_nonblocking_warnings`; `--strict` çıkış 1 (`strict_warning`) | Ek A.5, V; 22:11Z–22:12:19Z |
| W4F04 | Alt plan boyutları | 47 dosya, 1.141.813 B, 8.865 satır; ortanca 19.674 B (`Faz3.2`); en büyük `Faz7.2` 50.793 B, `Faz10.4` 50.436 B. Klasörler (KB): F1 89,8; F2 67,3; F3 269,0; F4 211,0; F5 50,2; F6 31,2; F7 104,2; F8 70,0; F9 56,5; F10 192,8. §8 `:747`'deki "42 alt plan, ≈ 0,93 MB" eski. Alt planlar İngilizce (≈ 0,25–0,30 token/B) | betik, S1; 2026-11-17 |
| W4F05 | Ortak girdiler ve rol paketleri | Bayt: `Main-Planing.md` 77.019, Index 99.233, ledger 657.403 (bütün verilmez), Ontology 87.114, Comprehension 57.030, Audit 57.836, `Autopsy.md` 40.567. Alt planlar dışındaki paket: coverage Faz10 123.551 B; coverage Faz1–9 hafif 56.980 B (+ dilimin Main faz bölümleri, ledger §4 satırları); readiness 175.403 B; security 83.778 B. Ledger dilim baytları tahmindir [ÇIKARIM]; `4 · O1+O2` ölçer | betik, S1 |
| W4F06 | Dilim önerisi (S1) | 7 çalışma, hepsi ≤ 400 KB: `cov-a` Faz10 334,5 KB; `cov-b` Faz3 360,2; `cov-c` F1, F2, F5, F6 322,9; `cov-d` F4, F7, F8, F9 (8 emekli ya da ertelenmiş dosya hafif) 341,6; `rdy-a` 10.1–10.3 283,5; `rdy-b` 10.4–10.5 288,3; `sec-a` Faz10 296,8. Readiness ve security yalnız Faz10; Faz1–9 için orkestratörün sayı veren desen taraması. Oturumlar: O3a `cov-a`, `rdy-a`, `sec-a`; O3b `rdy-b`, `cov-b`; O3c `cov-c`, `cov-d` | S1 |
| W4F07 | Varsayılanla karşılaştırma | §8'in ≈ 9 çalışması tam okumayla 400 KB'a sığmaz (klasör dilimi ≈ 381 KB + ≥ 57 KB paket); bütün roller tam okursa 12 çalışma, 4 oturum. Alternatif: 6 çalışma, 2 oturum (`rdy-a`+`rdy-b` 386,4 KB, 97–116k token). Risk: `cov-b` 90–108k token; `cov-a`, `cov-d` sınırda. Azaltma: İngilizce görev metni; verified planların yapısal okunması [ÇIKARIM: ≈ %40–50]; `cov-b`'den 11. denetim §12'yi çıkarmak (347,8 KB) ya da `cov-b`'yi 3.1–3.6 (111,7 KB) ve 3.7–3.11 (157,3 KB) diye bölmek | S1 |
| W4F08 | Durumlar, SUPERSEDED sayısı | Ledger §4: 34 verified (710,9 KB), 7 superseded, 1 implemented (bu 8 dosya 238,1 KB), 5 planned. §8 `:750` dört SUPERSEDED bekler; ledger'da ayrıca `Faz4.1` (`:90`), `Faz4.7` (`:96`, `DEC-14`), `Faz6.1` (`:100`, `DEC-28`): denetim 7 SUPERSEDED listeler. `Faz4.6` ledger'da `implemented` (`:95`), Index `:124` "implemented, host-side half complete"; DEFERRED denetimin etiketidir. Emekli dosyaların içinde supersession notu yok | S1 |
| W4F09 | Audit dosyası | 437 satır, 57.836 B, LF. Durum: ilk eşleşme `:18` `**Overall audit status: PASS_WITH_WARNINGS.**`, ikinci `:429` (`Final status`). Son kimlik `AUDIT-FIX-57` (`:380`; 57 bulgu, `:363`); yeniler `AUDIT-FIX-58`'den. Kuyruk §12'de (başlık `:303`, 42 satır `:305`–`:346`; `Faz10.x` yok, emekli dördü READY_WITH_WARNINGS); bulgu tablosu §13'te (başlık `:375`) | S2, betik; 2026-11-17 |
| W4F10 | V'nin denetim kuralları | `all` ve `step3` aynı işlevi çağırır (V:1338-1341). H1 + 15 `##` başlık birebir, tekil, sıralı (V:137-154, :371-388); her `##` gövdesi ≥ 20 karakter (V:1146-1152). Durum regex'i V:1071-1078 (ayraç `:`, `-` ya da `：`, değer hemen sonra), eşleşme yoksa tam satır yedeği V:1080-1084. P0–P3 yalnız §13 bulgu tablosunun `open` ve `accepted` satırlarından (V:1095-1134); severity ve status izinli listede (V:1228-1242) | S2 |
| W4F11 | `--strict`, kuyruk, dış dosya | `--strict` yalnız `PASS` ve açık ya da kabul edilmiş bulgu 0 ise geçer: `PASS_WITH_WARNINGS` her zaman uyarı (V:1245-1250), `--strict` onu hataya çevirir (V:1290); `PASS` ile açık P2/P3 hata (V:1243-1244). Hazırlık tablosu ve `execution_queue_state` yalnız `step4`'te (V:1252-1264); V kuyruğu alt plan, Index ve ledger ile karşılaştırmaz (eski kuyruk bugün geçer): tutarlılık denetimin işidir. V `Planner-docs/` dışını okumaz (V:305-307, :484, :1269) | S2 |
| W4F12 | Step 3 rolleri | `run-step3.md:17`, `subagent-playbook.md:19-25`: coverage → denetim §3–§7 (faz ve klasör kapsaması, adlandırma, Index, 13 bölüm); readiness → §8, §10, §12 (belgelenen ve uygulanan, yerel ve canlı, smoke ve üretim, operasyon boşlukları); security → §11 (sırlar, komut yürütme, onay kapıları, güvensiz varsayılanlar, bağımlılıklar, dışa dönük değişiklik). Üçü salt-okur; denetimi ebeveyn yazar. Şablon `Third-Planner.md:295`'ten (§15 `:545`) | S2 |
| W4F13 | Plan iddialarının denetimi | 21 iddia: 19 doğru, 1 kısmen, 1 düzeltilmeli. Kısmen: §8 `:749` "15 başlık, en az 20 karakter" → H1 dahil 16 başlık tekil ve sıralı; 20 karakter gövdeye uygulanır. Düzeltilmeli: §8 `:751` "Geçit `--mode step3 --strict`" → `PASS_WITH_WARNINGS` ile çıkış her zaman 1; kabul "yalnız `strict_warning=step4_has_nonblocking_warnings`" olmalı (V2 gibi, §3 `:103`). Küçük: `:482` `legacy_ledger_schema` `step4` dışında hataya dönmez (V:1288-1289); `:484` tam satır yedeği ve `-`, `：` ayraçları anılmıyor | S2 |
| W4F14 | Denetim şablonu ve izinli değerler | §12: Sub-Plan Path/Status/Finding IDs/Dependency State/Reason/Required Repair (V :260-267); READY/READY_WITH_WARNINGS/NEEDS_REPAIR/BLOCKED/COMPLETE/SUPERSEDED/DEFERRED (:248-256); satisfied/independent/blocked/unknown (:259). §13: Finding ID/Severity/Status/Affected Files/Issue/Required Action (:269); P0-P3; open/accepted/resolved/not_applicable (:246). Kuyruk yürütme sırasıyla. Stop: Main-Planing/Index/alt plan yoksa (run-step3.md:15). | S2, 2026-11-17 |
| W4F15 | coverage / Main-Planing | S3-09 `Main-Planing.md:21`, `:25`, `:63`, `:81`, `:87`, `:398` Step 1 dışı eski ifadeler; `:316` R1 [ÇIKARIM: eşleme]. S3-18 `Main-Planing.md:282` SukiSU-Ultra 2026-11-13'e bağlanmış. S3-19 `Main-Planing.md:367` kendini 2026-11-15 kontrollerinin tek kaydı sayar. S3-20 `Main-Planing.md:15` "functionally proven" şimdiki zamanda. | S3, 2026-11-17 |
| W4F16 | coverage / Comprehension, Ontology | S3-06 `Project-Comprehension.md:9`, `:42`, `:45`, `:53`, `:95`, `:101`, `:120`, `:141`, `:145`, `:149`, `:167` DEC-28 notu olmayan bayat satırlar. S3-15 `Project-Comprehension.md:51` EV-20 Confidence hâlâ `confirmed`. S3-07 `Project-Ontology.md:8`, `:19`, `:117`, `:118`, `:391`, `:393`, `:394`, `:447` Faz 7 ve AOSPA varsayan yerler; NUL `:313`, `:316`. | S3, 2026-11-17 |
| W4F17 | coverage / ledger, Index | S3-01 `Planing-Ledger.md:19`, `:52`, `:651` notsuz IMPL-96 dışı kaymalar; §5 biçim satırları `:366-367`, `:501`, `:503`, `:511-512`, `:524-525` [ÇIKARIM]. S3-14 `Planing-Ledger.md:101` Next Action Faz 7 `VAL-BUILD`'ini anar. S3-12 `Sub-Planing-Index.md:43` `SNAP-2026-09-10-MAIN` cümlesi bayat. S3-13 `Sub-Planing-Index.md:66` EV-20 emekli sunucu kayıtları paragrafı. | S3, 2026-11-17 |
| W4F18 | coverage / toolchain, Faz-3-Plans, Faz-9-Plans | S3-08 `docs/reverse-engineering-toolchain.md:213` §7 tamamı Faz 7'yi varsayar; yalnız `:227-230` notlu. S3-02 `Planner-docs/Faz-3-Plans/Faz3.7-agc-photo-size-pin.md:71` `<UTC>` ad iddiası güvenilmez. S3-05 `Planner-docs/Faz-9-Plans/Faz9.2-release-verification-checklist.md:54` Android 16 cümlesi Faz 7.2'ye bağlı. | S3, 2026-11-17 |
| W4F19 | readiness / Faz-10-Plans, Index | S3-04 `docs/agc-12mp-configuration.md:381` varlık-yalnız cümlesi IMPL-80'den beri bayat. S3-25 `Faz10.3-agc-trap-audit-and-guarded-cleanup.md:91` aynı cümleyi düzeltir, `Faz10.5-v23-release.md:54` haritasız der. S3-26 `Faz10.1-hyperos4-camera-stack-survey.md:76` PRB3'ten önce durur, §7.2 paket değişimi der. S3-16 `Sub-Planing-Index.md:165`, `:192` tek cihaz penceresiyle çelişen sıra. | S3, 2026-11-17 |
| W4F20 | readiness / modül kodu, Faz-10-Plans | S3-11 `ishtar-cam-modes/tile-app/res/drawable/ic_camera.xml:4` FullResTile silinince yetim, `Faz10.4` dışlar. S3-22 `ishtar-cam-modes/setmode.sh:218`, `:226` video için stok önerir, `Main-Planing.md:91` ile çelişir. S3-24 `ishtar-cam-modes/action.sh:8`, `:70`, `:148`, `tile-app/AndroidManifest.xml:7`, `:48`, `webroot/index.html:196` KernelSU adı; sahibi yok [ÇIKARIM]. | S3, 2026-11-17 |
| W4F21 | readiness / belgeler, smoke, Audit, süreç | S3-03 `docs/recovery-runbook.md:113` `setmode.sh:253-255` atfı, bugün `:254-256`. S3-23 `scripts/smoke.sh:281`, `:284` iki `emit`, iki `date -u`. S3-17 `Main-Planing.md:178`, `:349` AGC ölçümü `Faz10.2`'ye de verilmiş. S3-31 `Sub-Planing-Audit.md:18`, `:57`, `:156`, `:350`, `:305`–`:308`, `:314` eski durum, kuyruk ve hazırlık satırları. S3-32 `ORCHESTRATION_PLAN.md:102` doğrulayıcı tabanı denetimde yeniden yazılır. | S3, 2026-11-17 |
| W4F22 | security / ortak girdi | S3-10 `.gitignore` (0 eşleşme) `camera.qcom.so` ya da `*.so` kuralı yok; değişmez 9 yalnız disiplinle korunur. S3-21 `PROJECT_LOG.md:714` "tercih değerleri yazılmaz" kuralı `Main-Planing.md:293`, `:348` ayar değerleriyle çatışır. | S3, 2026-11-17 |
| W4F23 | yazarsız bulgular | S3-27, S3-28, S3-29; `Planing-Ledger.md:42` "lost their author sub-plans; the twelfth Step 3 audit assigns them". `-22` (P2, `Sub-Planing-Audit.md:377`) konusuz değil: NUL `Project-Ontology.md:313`, `:316`; sahip: Ontology düzenlemesi (S3-07 ile). `-37` (`:382`) konusuz değil, Comprehension `IMPL-52`'yi anmıyor; sahip: S3-06 düzenlemesi. `-50` (`:381`) kısmen: `beryl` koşulu konusuz, belge yarısı geçerli; öneri `Faz10.5`. | S3, 2026-11-17 |
| W4F24 | `AUDIT-FIX-41`, `-42`, `-57` doğrulaması | S3-30. `-41` (`Sub-Planing-Audit.md:383`): `Main-Planing.md:348`, `:349` ölçülen yapılandırma, çözülmüş görünüyor. `-42` (`:384`): `Main-Planing.md:26`, `:71`, `:363`, `:365` yeniden ifade yerine emeklilik; denetim karar verir. `-57` (`:380`): yedi yere tarihli not, `Main-Planing.md:87`, `:234`, `:335`, `:406`; kalıntı: `Main-Planing.md:238` "rented Hetzner VDS" ve `Project-Comprehension.md:51` `confirmed`. | S3, 2026-11-17 |
| W4F25 | Bulgu dosyası | Bulgular oturumlar arasında depodaki bir dosyada taşınır (§0 adım 8, §8 `:748`); dosya `Planner-docs/` dışında olur, V oraya bakmaz (W4F11). Seçenekler: (a) kökte yeni İngilizce dosya (ör. `AUDIT12_FINDINGS.md`, LF; Pencere 4 boyunca yalnız orkestratör yazar); (b) bu planda alt bölüm (plan büyür, dil Türkçe); (c) `docs/` altında (proje belgeleriyle karışır). Öneri (a); seçim `4 · O1+O2`'nin | orkestratör; 2026-11-17 |
| W4F26 | Aşama tahminleri | Kalibrasyon (gerçekleşen/tahmin): `3 · O0` 233k/185k, `3 · O5` 267k/215k; `4 · O0` PROJECT_LOG §11'de. `4 · O1+O2`: formülle 35k + 6 × 10k (plan) + 8 × 12k (kontrat) ≈ 190k, kalibrasyonla ≈ 240–265k; kontrat taslakları task ajanında yazılırsa birleşim sığar, sığmazsa O1 onayından sonra bölünür (§0 adım 7). O3a–O3c her biri ≈ 35k + 20 × 6k ≈ 155k; O4 (denetimin yeniden yazımı) ≈ 235k, bölünebilir; O5 ≈ 215k [ÇIKARIM] | Ek A.7, PROJECT_LOG §11 |
| W4F27 | `4 · O1+O2` için açık konular | S3: 32 madde, hepsi açık (coverage 17, readiness 13, security 2). Kararlar: (1) §8 `:751` geçit lafzı (W4F13); (2) 7 SUPERSEDED ve `Faz4.6` DEFERRED (W4F08); (3) readiness ve security yalnız Faz10 mu (W4F06); (4) bulgu dosyası (W4F25); (5) kuyrukta `Faz10.1`–`10.5` ve emekli satırlar (W4F11); (6) `AUDIT-FIX-22`, `-37`, `-50` sahipleri (W4F23); (7) yalnız koşu 21'e yönlendirilip düzelmeyen REV-3 P3 (ledger `:615`–`:618` "Raised by"; S3); (8) `[ÇIKARIM]` satırları | S1–S3 |

### 8.2 Aşama ve görev planı (`4 · O1`, 2026-11-17)

**Onay:** kullanıcı, 2026-11-17 (form "onay"; sekiz kararda öneriler, aşağıda). Birleşim açılışta onaylandı ("evet"; `O1` onayında bağlam 200k'yı geçerse `O2` başlamaz). Form gönderilirken bağlam 200.951 tokendı (10:25:47Z): `O2` başlamadı, `O1` kapanır; kontrat `4 · O2` oturumudur (§1; §0 adım 7, 9).

**`W4O1OPN` (açılış, 2026-11-17T09:52Z–09:59Z):** dal `integrate/impl-96`, ağaç temiz, 88 commit, uç `Window 4 O0: discovery for the twelfth audit` (`--grep '^Window 4 O0:'` tek commit); etiket yok; 355 izlenen dosya; §1'de ilk `pending` aşama `4 · O1+O2`. Snapshot ve dosyalar `W4F01` gibi; plan 1043 satır.
- **Yayın:** `main` = `origin/main` = `081790f` (C3), `origin/main..HEAD` = 1 (`4 · O0` commit'i); `ls-remote`: `HEAD`, `main`, `integrate/impl-96` = `081790f` (tam hash). `gh api -i` (09:52:59Z–09:53:02Z): `ishtar_cam_modes`, `ishtar`, `android_local_manifests`, `android_device_xiaomi_ishtar` 200; silme yok.
- **Taban (09:55:11Z–09:55:26Z):** `NEXT_PROMPT.md` §7 tabanı tuttu: `step2`, `step1`, `step3-preflight` `--strict` 0; `all` 0 (yalnız denetim uyarısı); V2 1; V3 PASS, sha256 aynı; `step3` 0, `--strict` 1 (`strict_warning`); kimlik taraması PASS (`prose_mentions=26`); boru dışı yalnız plan `:177`, `:892` ve ledger'in bilinen satırları.
- **Bağlam (Ek A.7):** ilk ölçüm 69k; birleşim sorusunda 108k; plan taslağından sonra 169k.
- **`W4O1P01` kapasite yoklaması (≈ 10:23Z; danışman notu: reviewer penceresi bilinmiyordu):** iki `reviewer` yoklaması tam döndü: 369.082 B (Faz10'un beş alt planı, `Main-Planing.md`, Index) 56 s'de, 192.830 B 27,5 s'de; araç durumu `ctx 135K/1M` (369 KB'lık okumanın ortasında). `security-reviewer` 307.696 B'yi bağlam sınırına takılmadan okudu, ama `partial` döndü: uzun satırları `:raw` ile yeniden okumadı, satır sayıları tahmindi (yöntem sapması); penceresi görülmedi. Model üçünde `anthropic/claude-opus-5-5`.
- **Okuma yöntemi (`W4O1P01`):** okuyucu 768 karakterden uzun satırları keser, büyük dosyada blok atlar. Tam dönen reviewer 760 karakter üstü satırları `awk` ile buldu, onları ve atlanan blokları `:raw` ile yeniden okudu, satırları `wc -l` ile saydı; `4 · O2` bu yöntemi §8.3'te zorunlu kılar.
- **`W4O1P02` ledger §4 dilim baytları (10:33Z; `W4F05`'in [ÇIKARIM]'ı kapanır):** 47 satır (`:69`–`:115`) 76.612 B, satır 338–8.842 B. F10 5 satır 5.184 B (`:111`–`:115`); F3 11 satır 19.796 B (`:79`–`:89`); F1, F2, F5, F6 15 satır 12.381 B; F4, F7, F8, F9 16 satır 39.251 B (`:90`–`:110`). `cov-d`'nin alt planları ham 441.673 B: `W4F06`'nın 341,6 KB'ı sekiz emekli ya da ertelenmiş dosyanın hafif okunmasına dayanır; `4 · O2` bunu tanımlar ya da dilimi böler.

**Oturumlar** (tahmin §0 adım 9, ölçülen açılışla: ≈ 100k (`4 · O0` 98,6k, bu oturum 108k; zorunlu okuma ve taban dahil); tur başına ≈ 6k yürütme, ≈ 12k uzun yazım; oturum başına ≤ 240k ve en çok üç reviewer):

| Aşama | Kapsam | Görevler | Kapı ve geçit | Tahmin | Önkoşul |
|---|---|---|---|---|---|
| `4 · O2` | Denetim kontratı (§8.3): reviewer girdisi ve dosya listeleri, dönüş biçimi, kimlik, bulgu dosyası, `4 · O4` birleştirmesi, geçitler, sahiplik | `CT4` | açılışta taban; bayt, boru, kimlik | 100k + 10 × 12k ≈ 220k | `4 · O1` |
| `4 · O3a` | Faz10: kapsam; hazırlık `Faz10.1`–`10.5`; güvenlik | `cov-a` ∥ `rdy-a` ∥ `sec-a` → `FND-a` | açılışta taban; bulgu dosyası doğar; bayt, boru, kimlik | 100k + 14 × 6k ≈ 185k | `4 · O2` |
| `4 · O3b` | Faz 1–9 kapsamı; Faz1–9 hazırlık ve güvenlik desen taraması | `cov-b` ∥ `cov-c` ∥ `cov-d` ∥ `PAT4` → `FND-b` | açılışta taban; bayt, boru, kimlik | 100k + 16 × 6k ≈ 195k | `4 · O3a` |
| `4 · O4` | Audit'in şablonla yeniden yazımı (§8.3); geçitler | `AUD-D1` ∥ `AUD-D2` ∥ `AUD-D3` → `AUD-W` → `GATE4` | §8.3 geçitleri; yeni taban | ≈ 235k; taslaklardan sonra 200k'yı geçerse `GATE4` ayrı oturum (`4 · O4b`, §0 adım 7) | `4 · O3b` |
| `4 · O5` | Son inceleme, kapanış, yayın | `REV-5` ∥ `SEC-D` → `FIX4` → `GATE4` → `C4` → FF (onay) → `RID` → push (onay) → `LSR`, `DEL4` | `GATE4` yeniden; kimlik taraması; `ls-remote` | 100k + 20 × 6k ≈ 220k | `4 · O4` |

`O3` oturumlarının girdileri birbirinden bağımsızdır (ortak girdi değişmez); sıra yalnız bulgu dosyasının bölüm sırası ve kimlik sürekliliği içindir. Reviewer taşarsa (dönüş `partial` ya da bağlam hatası) dilim ikiye bölünür, yarılar taze gönderilir; üç reviewer sınırını aşan yarı sonraki `O3` oturumuna kalır. FF ve push yalnız `4 · O5`'te, `C4`'ten sonra, ayrı onaylarla (§3 Git, Ek A.5); ara kapanış commit'leri o zamana kadar yereldir.

**Dilim seçenekleri** (`W4F06`, `W4F07`; KB, dosya listesiyle; kesin listeler ve baytlar §8.3):

| Seçenek | Çalışmalar | Oturum | Not |
|---|---|---|---|
| A | 8: B'deki `cov-b` ikiye bölünür (`Faz3.1`–`3.6` ve `Faz3.7`–`3.11`; alt plan 111,7 ve 157,3 + paket) | 3 | `W4O1P01`'den sonra bağlam gerekçesi kalmadı; Faz3 daha dar okunur |
| B | 7 (`W4F06`): `cov-a` Faz10 334,5; `cov-b` Faz3 360,2; `cov-c` F1, F2, F5, F6 322,9; `cov-d` F4, F7, F8, F9 341,6; `rdy-a` 10.1–10.3 283,5; `rdy-b` 10.4–10.5 288,3; `sec-a` Faz10 296,8 | 3 | hepsi `W4O1P01`'in okuduğu 369 KB'ın altında |
| C (öneri) | 6: B'deki `rdy-a` ve `rdy-b` tek `rdy-a` olur (`Faz10.1`–`10.5`, 386,4) | 2 | bir oturum az; hazırlık Faz10'un bağımlılık zincirini (10.2–10.4 → 10.5) tek okumada görür; 1M pencerede pay geniş |
| D | 12: bütün roller bütün fazlarda tam okuma | 4 | en kapsamlı; iki oturum fazla, `PAT4` gerekmez (A–C'de readiness ve security yalnız Faz10'u okur, Faz1–9'u `PAT4` tarar) |

**Görevler** (reviewer'lar salt-okur; dönüş bloğu §3 ve §8.3; Audit ve bulgu dosyası yalnız orkestratörün; cihaz yok):

| Kimlik | Aşama | Ajan | İş | Çıktı | Kabul | Bağımlı |
|---|---|---|---|---|---|---|
| `CT4` | `O2` | orkestratör | Denetim kontratı (§8.3): çalışma başına dosya listesi ve baytları (≤ 400 KB), İngilizce reviewer görev metni, dönüş biçimi, kimlik, bulgu dosyası, `4 · O4` birleştirmesi, geçitler, sahiplik, `PAT4` desen listesi | plan §8.3 | §1 `4 · O2` satırının (`:72`) maddeleri §8.3'te tam; çalışma başına baytlar ölçülü | `4 · O1` |
| `cov-a`, `cov-b`, `cov-c`, `cov-d` | `O3a`; `O3b` | `reviewer` | Kapsam (Audit §3–§7, §9): faz ve klasör kapsaması, adlandırma ve sıra, Index tutarlılığı, 13 bölüm yapısı, kapsam kayması; dilimin destek belgesi maddeleri (S3) ve eski `AUDIT-FIX`'lerin durumu | dönüş bloğu ≤ 4 KB, ayrıntı `local://` | §8.3 girdi ve çıktı kuralları; her bulgu alıntılı `yol:satır` | `4 · O2` |
| `rdy-a` | `O3a` | `reviewer` | Hazırlık (Audit §8, §10, §12), `Faz10.1`–`10.5`: belgelenen ve uygulanan, yerel ve canlı, smoke ve üretim, operasyon boşlukları; `Faz10.x` kuyruk satırları | aynı | aynı; kuyruk satırları §12 sütunlarıyla | `4 · O2` |
| `sec-a` | `O3a` | `security-reviewer` | Güvenlik (Audit §11), Faz10: sırlar, komut yürütme, onay kapıları, güvensiz varsayılanlar, bağımlılıklar, dışa dönük değişiklik | aynı | aynı; kimlik değeri basılmaz | `4 · O2` |
| `PAT4` | `O3b` | orkestratör | Faz1–9 için hazırlık ve güvenlik desen taraması (§8.3 desen listesi; yalnız sayı ve konum) | bulgu dosyası | desen başına sayı; her isabet bulguya ya da gerekçeli `not_applicable`'a döner | `4 · O2` |
| `FND-a`, `FND-b` | `O3a`; `O3b` | orkestratör | Dönüşleri bulgu dosyasına yazar, kalıcı kimlik verir (`AUDIT-FIX-58`'den) | bulgu dosyası (karar 4) | §8.3 biçimi; geçici → kalıcı eşleme tam | o oturumun reviewer'ları |
| `AUD-D1`–`AUD-D3` | `O4` | `scout` (taslak) | Audit taslağı: D1 §1–§11, D2 §12 kuyruğu (47 satır), D3 §13–§15 | `local://` | §8.3 birleştirme kuralları | `4 · O3b` |
| `AUD-W`, `GATE4` | `O4` (`GATE4` `O5`'te yeniden) | orkestratör | Taslakları birleştirip yerine koyar, betikle doğrular; §8.3 geçitleri | `Planner-docs/Sub-Planing-Audit.md` | 16 başlık, durum satırı, 47 kuyruk satırı, P0/P1 yolu yazılı | `AUD-D1`–`AUD-D3` |
| `REV-5`, `SEC-D` | `O5` | `reviewer`, `security-reviewer` | Pencere 4 diff'i (`081790f..`): doğruluk, kontrata uyum, eksikler; sır ve kimlik değeri | dönüş bloğu | P0–P3 listesi | `GATE4` |
| `FIX4`, `C4`, `FF`, `RID`, `PUSH`, `LSR`, `DEL4` | `O5` | orkestratör (düzeltme gerekirse `task`) | Bulguları onaylı kapsamla düzeltir; faz kapanış commit'i `C4`; FF ve push ayrı onayla; silinecek üç deponun ölçümü | git | §3 Git, Ek A.5 | `REV-5`, `SEC-D` |

**Kararlar** (`W4F27`; form 2026-11-17, "onay"; sekizi de öneriyle):
1. **Geçit lafzı:** `--mode all` çıkış 0; `step3 --strict`'te yalnız `strict_warning=step4_has_nonblocking_warnings` kabul; Step 4 önkoşulu `p0_findings=0`, `p1_findings=0`. §8'deki geçit ve başlık lafzı düzeltildi.
2. **Durumlar:** 7 SUPERSEDED (`Faz7.2`, `7.3`, `8.1`, `8.3`, `Faz4.1`, `Faz4.7`, `Faz6.1`); `Faz4.6` DEFERRED (`W4F08`).
3. **Dilim:** C: 6 çalışma, 2 inceleme oturumu; readiness ve security yalnız Faz10'u okur, Faz1–9'u `PAT4` tarar (`W4F06`, `W4O1P01`).
4. **Bulgu dosyası:** kökte `AUDIT12_FINDINGS.md`, İngilizce, LF; Pencere 4 boyunca yalnız orkestratör yazar; her `O3` kapanış commit'ine girer; `4 · O4`'te Audit'e birleştirildikten sonra kanıt olarak kalır (`W4F25`).
5. **Kuyruk:** §12 47 satır, Index sırasıyla, `Faz10.1`–`10.5` dahil; durumlar ledger §4 ile tutarlı (`W4F11`).
6. **Yazarsız bulgular:** `AUDIT-FIX-22` → Ontology düzenlemesi (NUL `:313`, `:316`; S3-07 ile); `-37` → Comprehension düzenlemesi (S3-06 ile); `-50` kısmen konusuz (`beryl` koşulu), belge yarısı `Faz10.5` (`W4F23`).
7. **REV-3 P3 (ledger `:615`–`:618`):** ilgili coverage çalışmasının girdisi; denetim bulguya çevirir ya da gerekçeyle kapatır.
8. **`[ÇIKARIM]` satırları:** dilimin reviewer'ı doğrular; `W4F05`'inki `W4O1P02` ile kapandı; `W4F26` tahmindir.

Görev kimlikleri §3'te (Adlandırma, Pencere 4 görevleri); faz kapanış commit'i `C4`; FF ve push yalnız `4 · O5`'te, ayrı onaylarla.

### 8.3 Denetim kontratı (`4 · O2`, 2026-11-17)

**Kaynak.** `CT4`; kontrat onay kapısı değildir (§0 adım 5). Her madde §8.2'nin bir kararına bağlanır; okurlar `4 · O3a`, `4 · O3b`, `4 · O4`, `4 · O5`. İngilizce görev metni ve `PAT4` betiği Ek A.8'dedir. Numaralar `Window 4 O1` kapanışındaki ağaca aittir; `Planner-docs/`, `docs/`, modül kodu ve PROJECT_LOG `:712`–`:716` `4 · O4`'e kadar değişmez.

**`W4O2OPN` (açılış, 2026-11-17T11:50:59Z–11:54:00Z):** dal `integrate/impl-96`, ağaç temiz, 89 commit, uç `Window 4 O1: plan for the twelfth audit` (`--grep '^Window 4 O1:'` tek commit); etiket yok; 355 izlenen dosya; §1'de ilk `pending` `4 · O2`. Snapshot ve dosyalar `W4F01` gibi; Audit 437 satır, `:18` durum; plan 1109 satır.
- **Yayın:** `main` = `origin/main` = `081790f`, `origin/main..HEAD` = 2; `ls-remote`: `HEAD`, `main`, `integrate/impl-96` = `081790f`. `gh api -i` (11:50:59Z–11:51:01Z): dört depo 200 (`ishtar_cam_modes` ve `ishtar` özel, öteki ikisi açık); silme yok.
- **Taban (11:53:50Z–11:54:00Z):** `NEXT_PROMPT.md` §7 tabanı tuttu: `step2`, `step1`, `step3-preflight` `--strict` 0; `all` 0 (yalnız `step4_has_nonblocking_warnings=P2:1,P3:9`); V2 1; V3 PASS, sha256 aynı; `step3` 0, `--strict` 1 (`strict_warning`); kimlik taraması PASS (`prose_mentions=26`).

**1. Reviewer girdisi (karar 3, 7, 8).**
- **Görev metni:** `O3` orkestratörü her çalışmanın `task` çağrısına Ek A.8.1'i ve çalışmanın A.8.2 bloğunu (kısaltma paragrafıyla) aynen koyar. A.8.1: rol, şablon `Third-Planner.md:295`, izinli değerler (`W4F14`), salt-okur, kimlik değeri basılmaz, karar 2'nin durumları, dönüş biçimi. Plan ve PROJECT_LOG hiçbir reviewer'a bütün verilmez; plan satırı hiç verilmez, PROJECT_LOG yalnız `:712`–`:716`.
- **Okuma yordamı (`W4O1P01`):** A.8.1'de zorunlu: `wc -l -c`; `awk` ile 760 karakteri aşan satırlar yalnız `:raw` ile okunur; atlanan blok `:raw` ile yeniden okunur; satır sayısı tahmin edilmez. Yordamı atlayan ya da bir girdiyi bitiremeyen çalışma `partial` döner.
- **Ek okuma:** girdinin ya da atanan maddenin `yol:satır` atfı ±3 satır; çalışma başına ≤ 10 KB, baytı dönüşte bildirilir. Aşağıdaki toplamlar buna 10 KB eklendiğinde de ≤ 400 KB'tır (400 KB = 400.000 B, `W4F04` ile aynı birim).
- **Hafif okuma (cov-d sorusu):** SUPERSEDED ve DEFERRED satırları Step 4 kuyruğuna girmez (`Third-Planner.md:489`); içerik kalitesi denetlenmez, yapı başlıklardan, durum ledger §4'ten okunur. Hafif okuma: `wc`, başlık satırları ve `supersed|DEC-28|DEC-14` sayımı. `Faz4.6` (DEFERRED) için ayrıca `## 1.` ve `## 13.` bölümleri. Altı SUPERSEDED cov-d'de 2.306 B, `Faz4.6` 3.727 B, `Faz6.1` (cov-c) 373 B. cov-d'nin alt planları 441.673 B yerine 224.903 B: bölme gerekmez, `4 · O3b` üç reviewer'da kalır.

**`W4O2P02` çalışma baytları** (2026-11-17, orkestratörün `py -3` betiği; aralık baytı satır sonları dahil; A.8 = A.8.1 4.726 B + çalışma bloğu ve kısaltma paragrafı):

| Çalışma | Ajan | Oturum | Denetim bölümleri | Bileşenler (B) | Toplam (B) | `W4F06` ön değeri |
|---|---|---|---|---|---|---|
| `cov-a` | `reviewer` | `4 · O3a` | §3–§7, §9: Faz10 ve koşu 21'in Step 1'i | alt plan 192.830; Main 77.019; Index 64.839; ledger 11.345; Comprehension 2.394; Audit 13.377; TP+RS3 5.453; A.8 6.888 | 374.145 | 334,5 KB |
| `rdy-a` | `reviewer` | `4 · O3a` | §8, §10, §12: `Faz10.1`–`10.5` | alt plan 192.830; modül kodu 87.075; `smoke.sh`+`build-release.py` 32.888; docs aralıkları 7.695; `ishtar-aon-fix` 2.467; CHANGELOG 5.411; Main 20.250; Index 12.155; ledger 5.349; PROJECT_LOG 821; Audit 8.565; TP+RS3+PB 5.917; A.8 7.717 | 389.140 | 386,4 KB |
| `sec-a` | `security-reviewer` | `4 · O3a` | §11: Faz10 | alt plan 192.830; depo kuralları ve kod 117.585; Main 15.582; Index 3.904; ledger 6.253; PROJECT_LOG 821; Audit 2.051; TP+RS3+PB 4.177; A.8 6.728 | 349.931 | 296,8 KB |
| `cov-b` | `reviewer` | `4 · O3b` | §3–§7, §9: Faz3 | alt plan 268.994; Main 7.973; Index 64.839; ledger 19.961; Audit 12.906; TP+RS3 5.453; A.8 5.722 | 385.848 | 360,2 KB |
| `cov-c` | `reviewer` | `4 · O3b` | §3–§7, §9: Faz 1, 2, 5, 6 ve destek belgeleri | alt plan 223.031 + hafif 373; Main 7.114; Index 64.839; ledger 15.140 (biçim görünümü 300 dahil); Comprehension 8.039; Ontology 4.835; toolchain 12.654; Audit 14.765; TP+RS3 5.453; A.8 7.033 | 363.276 | 322,9 KB |
| `cov-d` | `reviewer` | `4 · O3b` | §3–§7, §9: Faz 4, 7, 8, 9 | alt plan 218.870 + hafif 6.033; Main 10.359; Index 64.839; ledger 39.416; Audit 21.227; TP+RS3 5.453; A.8 6.097 | 372.294 | 341,6 KB |

Ön değerden farklar: coverage çalışmaları Index `:1`–`:325`'i (§7 hariç) ve eski Audit'in §3–§7, §9 ve §13 başını okur; cov-a Main'in tamamını; sec-a ve rdy-a Faz10'un değiştirdiği kodu bütün okur. Kısaltmalar (Main, Index, TP, RS3, PB) A.8.2'nin başındadır.

**Dağıtım** (S3 maddeleri `W4F15`–`W4F24`, eski `AUDIT-FIX`'ler, karar 6–8; her madde tek sahipli; reviewer her birine A.8.1'in (b) satırını yazar):

| Sahip | Eski `AUDIT-FIX` | S3 maddeleri | Öteki |
|---|---|---|---|
| `cov-a` | `-41`, `-42`, `-57` | S3-09, S3-12, S3-13, S3-15, S3-18, S3-19, S3-20, S3-30 | REV-3 P3 (ledger `:615`–`:618`; §10'daki "REV-3 P3 → koşu 21" kaydı A.8.2'de İngilizce); `[ÇIKARIM]` `W4F15` (`:316` R1 eşlemesi) |
| `cov-b` | `-33` | S3-02 | — |
| `cov-c` | `-22`, `-25`, `-37` | S3-01, S3-06, S3-07, S3-08, S3-14, S3-27, S3-28 | `[ÇIKARIM]` `W4F17` (ledger §5 biçim satırları; içeriksiz `awk` görünümüyle) |
| `cov-d` | `-52`, `-53`, `-54`, `-55`, `-56` | S3-05 | `W4F08`: emekli dosyalarda supersession notu yok (hafif okuma sayımı) |
| `rdy-a` | `-50` | S3-03, S3-04, S3-11, S3-16, S3-17, S3-22, S3-23, S3-24, S3-25, S3-26, S3-29 | `[ÇIKARIM]` `W4F20` (S3-24'ün sahipsizliği) |
| `sec-a` | — | S3-10, S3-21 | — |
| orkestratör | — | S3-31 → `AUD-W` (eski durum, kuyruk ve hazırlık satırları yeniden yazımla gider); S3-32 → `GATE4` (yeni taban §3 Geçitler'e) | `W4F07`'nin `[ÇIKARIM]`'ı kullanılmaz (verified planlar tam okunur); `W4F26` tahmindir |

Kapsam: 32 S3 maddesinin hepsi; eski §13 tablosunun 13 kimliği (açık P2 1, açık P3 7, kabul P3 2, resolved 3). S3-27–S3-29 `-22`, `-37`, `-50`'nin sahipsizliğidir (ledger `:42`); karar 6 sahiplerini verir: `-22` Ontology düzenlemesi (S3-07 ile), `-37` Comprehension düzenlemesi (S3-06 ile), `-50`'nin belge yarısı `Faz10.5`, `beryl` koşulu konusuz.

**2. Çıktı biçimi (§3 dönüş bloğu, §0 adım 8).** Dönüş ≤ 4 KB: `status`, `changed_files`, `acceptance`, `contract_deviations`, `open_issues`, bulgu sayıları, `local://` yolu. Ayrıntı `local://<çalışma>.md`: (a) bulgular §13 sütunları artı `Temp ID` ve `Evidence` (alıntılı `yol:satır`, ≤ 160 karakter, kimlik değeri yok); (b) atanan maddelerin sonuçları; (c) rol bölümleri için notlar; (d) yalnız rdy-a: beş `Faz10.x` kuyruk satırı §12 sütunlarıyla; (e) okunan girdiler, `wc` sayıları, `extra_reads`. Değerler `W4F14`. `local://` aynı oturumda `FND-a`/`FND-b` ile bulgu dosyasına geçer. `partial` dönüş ya da bağlam hatasında dilim ikiye bölünür ve taze gönderilir (§8.2); üç reviewer'ı aşan yarı sonraki `O3`'e kalırsa oturum sayısı değişir: beklenmedik durum (§0 adım 6).

**3. Kimlik.** Reviewer geçici `<çalışma>-NN`, `PAT4` geçici `PAT4-<desen>-NN` verir. Kalıcı kimlik `AUDIT-FIX-58`'den sürer: `FND-a` sırası `cov-a`, `rdy-a`, `sec-a`; `FND-b` `cov-b`, `cov-c`, `cov-d`, `PAT4`; çalışma içinde geçici sırayla. Aynı konudaki iki geçici bulgu tek kimliğe gider; reddedilen geçici bulgu kimlik almaz, gerekçesiyle `rejected` yazılır. Eşleme tablosu bulgu dosyasındadır ve tamdır (her geçici kimlik bir satır).

**4. Bulgu dosyası (karar 4).** `AUDIT12_FINDINGS.md`, kök, İngilizce, LF; yalnız orkestratör yazar; `4 · O3a`'da doğar. Yapı: H1 `# Twelfth Audit Findings`; bir giriş paragrafı (kaynak bu bölüm); oturum başına bir `##` bölüm (`## Session 4 · O3a`, `## Session 4 · O3b`), altında `### Findings` (`| Finding ID | Temp ID | Severity | Status | Affected Files | Issue | Required Action |`), `### Dispositions`, `### Queue rows` (rdy-a, §12 sütunları), `### Section notes`, `### Runs` (çalışma, durum, bayt, `partial` notu, eşleme); `4 · O3b`'de ayrıca `### PAT4`. Her `O3` kapanış commit'ine girer. `.gitattributes` `* -text` (bayt korunur), `*.md` için `eol=lf` yok: LF baytla doğrulanır. `4 · O4`'ten sonra silinmez: başına tarihli birleştirme notu (`4 · O4` commit başlığıyla) yazılır, kanıt olarak kalır.

**5. `4 · O4` birleştirmesi (karar 2, 5, 6).**
- Audit `Third-Planner.md:295`–`:552` şablonundan yeniden yazılır: H1 `# Sub-Planing Audit` ve 15 `##` başlık birebir, tekil, sıralı (V:137-154, :371-388); her `##` gövdesi ≥ 20 karakter (V:1146-1152). Dosyadaki ilk `status:` eşleşmesi yeni durumdur (V:1071-1084): §1'in başında `status: <DEĞER>` satırı; ondan önce eski denetimin durumu alıntılanmaz (`W4F09`).
- §12: 47 satır, Index §3 haritasının sırasıyla, `Faz10.1`–`10.5` dahil; durumlar ledger §4 ile: 34 verified → COMPLETE, 7 SUPERSEDED, `Faz4.6` DEFERRED, `Faz10.x` rdy-a'nın satırlarından. Yol depoya göreli; aynı alt plana iki satır yok; kuyruk durumu (READY, NO_ACTION_REQUIRED, BLOCKED) yazılır.
- §13: başlık birebir; eski tablonun 13 kimliği yeni durumlarıyla (karar 6 dahil) ve yeniler; öteki 44 kimlik eski kuraldaki gibi tek cümleyle (onuncu denetimden önce kapandı, yeniden listelenmez). P sayıları yalnız `open` ve `accepted` satırlardan çıkar (V:1095-1134).
- Taslaklar `AUD-D1` (§1–§11), `AUD-D2` (§12), `AUD-D3` (§13–§15) salt-okur scout'larda, girdi bulgu dosyası, eski Audit, Index §3, ledger §4 durum sütunu ve bu bölüm; §14 Step 4 istemini yalnız P0 ve P1 0 ise basar (`Third-Planner.md:534`–`:537`). `AUD-W` taslakları birleştirir, `cp` ile yerine koyar, betikle doğrular (16 başlık, durum satırı, 47 satır, boru, LF).

**6. Geçitler (karar 1).** `--mode all` çıkış 0; `--mode step3 --strict`'te yalnız `strict_warning=step4_has_nonblocking_warnings` (denetim `PASS_WITH_WARNINGS` kaldıkça çıkış 1); Step 4 önkoşulu `p0_findings=0`, `p1_findings=0`; `step2`, `step1`, `step3-preflight` `--strict` 0; V3 değişmez. Yeni sayılar `4 · O4`'te §3 Geçitler'e yazılır (S3-32). **P0/P1 yolu:** `O3`'te P0 ya da P1 denetim bulgusu beklenmedik durumdur (§0 adım 6): kapanış yok, kullanıcıya sade soru. Seçenekler: (a) önerilen: bulgu kaydedilir, denetim `BLOCKED` ya da Step 4 önkoşulu kapalı yazılır, onarım ayrı bir Step 3.1 onarım koşusudur (`Third-Planner.md:535`; Audit dışı dosyaya bu fazda yazılmaz); (b) kanıt bulguyu düşürürse gerekçe bulgu dosyasına yazılır, akış sürer.

**7. Sahiplik.** Audit'i ve bulgu dosyasını yalnız orkestratör yazar. Reviewer'lar salt-okurdur: doğrulayıcı, test ya da cihaz komutu çalıştırmaz, yalnız `local://<çalışma>.md` yazar. `AUD-D` scout'ları yalnız `local://`'a yazar. `4 · O3a`–`4 · O4` boyunca Audit dışında `Planner-docs/` değişmez (`run-step3.md:12`); her kapanışta `git diff --stat` ile doğrulanır.

**8. `PAT4` desen listesi (Ek A.8.3).** Kapsam Faz 1–9'un 42 alt planı. Güvenlik: S1 seri numarasız `adb`; S2 yıkıcı komut (`rm -r`, `dd`, blok aygıtı, `fastboot`, silme); S3 AGC tercih yazımı ya da `.agc` içe aktarma; S4 geçmişi yeniden yazma ya da geniş push; S5 sır ataması; S6 değerli kimlik anahtarı; S7 SELinux ya da izin gevşetme; S8 indirip kabuğa verme. Hazırlık: R1 aşırı iddia; R2 yer tutucu; R3 emekli ROM ya da kiralık sunucu hedefi; R4 Android 16; R5 KernelSU ya da Magisk adı; R6 50 MP'yi yeniden açma.
- **`W4O2P01` kalibrasyonu (2026-11-17):** S1 17, S2 3, S3 12, S7 1, R1 6, R3 20, R4 81, R5 24; S4, S5, S6, S8, R2, R6 0; toplam 164. Faz 1–9 `4 · O4`'e kadar değişmediği için `4 · O3b`'deki sayım bunu verir; sapma beklenmedik durumdur.
- **Kural:** yalnız sayı ve `yol:satır` basılır, satır metni basılmaz. İsabetler (desen, dosya) gruplarıyla incelenir; her grup bir bulguya (`PAT4-<desen>-NN`) ya da gerekçeli `not_applicable`'a döner (ör. SUPERSEDED dosyadaki isabet, yasaklayan cümle). S5 ya da S6 isabeti satır okunmadan P0 adayıdır: beklenmedik durum.

## 9. Pencere 5+ — K7 = (a) Step 4 koşuları

- `run-step4.md`: 12. denetimin kuyruğu, dizin sırasıyla. Her dilim bir fazdır; aşamaları oturumlara §0 adım 9 ile dağılır.
- **Varsayılan:** küçük bir dilimde `O0`+`O1` bir oturum, `O2`–`O4` bir oturum, `O5` bir oturum (her birinin tahmini ≤ 240k ise). `O0`+`O1` birleşimini bir önceki kapanışın `NEXT_PROMPT.md`'si tahminle önerir, açılışta kullanıcı onaylar; `O2`–`O4` birleşimi dilimin `O1` planında onaylanır. Büyük dilim bölünür; küçük dilimler, toplam tahmin izin verirse, bir fazda birleşir (en çok dört).
- **Yazma yetkisi:** dilimin alt planındaki §9 uygulama sözleşmesi tablosunda adı geçen yollar (orkestratörün atadığı tek sahip); ledger §4/§5 ve bu dosya yalnız orkestratörde.
- **Kabul:** alt planın kabul kriterleri, §3'teki geçitler ve cihaz değişikliği varsa smoke bracket (önce/sonra, `BEGIN COMPARABLE`…`END COMPARABLE`); öngörü ve karar kuralı ölçümden önce yazılır.
- Kimlikler `IMPL-97`'den devam eder. Cihaz eylemleri kullanıcıdadır.
- Her pencere sonunda §1'e yeni satır eklenir (`5`, `6`, …).

### 9.1 Pencere 5 keşif envanteri (`5 · O0`, 2026-11-19, ağaç `77b5ded`)

`5 · O1`'in girdisi: açılış ölçümleri ve üç salt-okur scout (S1 kuyruk, bulgular ve Audit §14; S2 `Faz10.1` alt planı; S3 `Faz10.2`–`10.5` bağımlılık haritası ve yazma yolları). Satır numaraları `77b5ded` ağacına aittir; yerler alıntıyla doğrulanır. V = `validate_planner_docs.py`; ledger, Index, Audit, Comprehension ve Ontology `Planner-docs/` altında, alt planlar `Planner-docs/Faz-10-Plans/` altında. Scout'ların `local://` ayrıntıları oturumla gider (§0 adım 8); gereken olgular bu tablodadır. Kimlikler bu plana aittir (§3, Adlandırma).

| Kimlik | Konu | Olgu | Kaynak ve tarih |
|---|---|---|---|
| W5OPN | `5 · O0` açılışı | Dal `integrate/impl-96`, ağaç temiz, 94 commit; uç C4 `77b5ded` (`--grep '^Window 4 O5:'` tek commit); etiket yok; 356 izlenen dosya; §1'de `4 · O5` `done`, ilk `pending` `5+`. Yayın durum (a): `main` = `origin/main` = `integrate/impl-96` = uç, `origin/main..HEAD` = 0; `ls-remote`: `HEAD`, `main`, `integrate/impl-96` = uç (tam hash) | git; 2026-11-19T19:08:04Z |
| W5F01 | `4 · O5` yayın sonuçları | Reflog: FF (`fetch . integrate/impl-96:main`) 19:02:41Z, push (`origin/main` "update by push") 19:03:56Z. `RID` (Ek A.5) `4 · O5` dökümünde PASS (`value_lines=6`, `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=28`). `LSR`: üç ref = `77b5ded` (W5OPN). `DEL4` 19:04:01Z–19:04:03Z: `ishtar` (özel), `android_local_manifests`, `android_device_xiaomi_ishtar` (açık) 200 | reflog, `4 · O5` oturum dökümü (`archive`), `ls-remote`; 2026-11-19 |
| W5F02 | Snapshot ve depolar | `Main-Planing.md` sha256 `6790b6ae…`, 406 satır, 77.019 B, CRLF, NUL 0; ledger 662 satır, 657.403 B, CRLF, NUL 0; Audit 635 satır, 102.396 B, LF, NUL 0. `gh api -i`: `ishtar_cam_modes` 200 (özel); silinecek üç depo 200 (`ishtar` özel; `android_local_manifests`, `android_device_xiaomi_ishtar` açık); silme yok | betik, `gh api`; 2026-11-19T19:08:39Z–19:08:41Z |
| W5F03 | Taban geçitleri ve kimlik taraması | `step2`, `step1`, `step3-preflight` `--strict`: bulgu yok, çıkış 0. V1 `all` çıkış 0, yalnız `step4_has_nonblocking_warnings=P2:6,P3:49`; `PASS_WITH_WARNINGS`, P0 0, P1 0; 47/47/10; `secret_findings=0`. `step3` 0, `--strict` 1 (yalnız `strict_warning`). V2 `step4 --strict` 1, `execution_queue_state=READY`. V3 `SELF-TEST: PASS`, `407fb9be…`. Ek A.5: `value_lines=6`, `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=28` → PASS. Hepsi tabanda | V, `build-release.py`, Ek A.5; 2026-11-19T19:08Z |
| W5F04 | Bağlam ve birleşim | Ek A.7: açılış 66,9k; taban ve açılış okumalarından sonra 90,3k. Kullanıcı `O0`+`O1` koşullu birleşimini seçti (form): `O0` bitince bağlam ≤ 140k ise `O1` bu oturumda, değilse ayrı oturumda | Ek A.7, form; 2026-11-19 |
| W5F05 | Kuyruk | Audit §12 kuyruğu `READY`: beş satır `READY_WITH_WARNINGS`, 0 `NEEDS_REPAIR`, 0 `BLOCKED`; ledger 34 verified, 7 superseded, 1 implemented (`Faz4.6`), 5 planned. Baş `Faz10.1` (`independent`), başlangıç `F10.1-01`; `Faz10.2`–`10.4` `satisfied` (notlar oluşunca; `Faz10.4` telefon yarısı `F10.2-04` sonrası); `Faz10.5` `satisfied`, en son. Açık P0/P1 yok | `Audit:419`, `:469-477`; S1; 2026-11-19 |
| W5F06 | Ledger satırları | `Ledger:111-115` beşi de `planned`, `SNAP-2026-11-16-SUBPLANS`, Run ID `-`, Updated At 2026-11-16; VAL'ler önerilmiş, hiçbiri koşulmadı. Next Action ikilileri `F10.x-01`, `-02`. Yazma yolu sütunu yok; `Faz10.1` yolu yalnız Next Action'da (`scripts/hyperos4-probe.py`). Index girişleri durum yazmaz | `Ledger:67`, `:111-115`; `Index:167-171`; S1; 2026-11-19 |
| W5F07 | Bayat "bekler" ibaresi | Beş satırın Blocker sütunu twelfth Step 3 audit'i bekler der; `:111` Next Action'ı da "After the twelfth audit" ile açılır. Audit §14: Step 4 başlayabilir, ön koşul yalnız yerel commit'li audit ve temiz ağaç; ibare bayat | `Ledger:111-115`; `Audit:587`, `:591`; S1; 2026-11-19 |
| W5F08 | İnsan kapıları: `Faz10.1`, `Faz10.2` | Genel: her cihaz eylemi ve AGC tercih yazımı oturumda açık onay; tek seferde tek cihaz penceresi (`-67`, `-71`). `Faz10.1`: `VAL-101-MANUAL` (telefonun `dc27e5d0` olduğu teyidi, salt-okur PRB1–PRB8 onayı; kök diyaloğu kullanıcının). `Faz10.2`: `VAL-102-MANUAL` (iki kurulum, reboot'lar, 9 geçiş ve `50mp` ayrı onaylı); v2.2 kuruluyken tile tap, root grant yok (`-78`) | `Audit:479-487`; `Faz10.1:129`, `:162`; `Faz10.2:166`; S1, S2, S3; 2026-11-19 |
| W5F09 | İnsan kapıları: `Faz10.3`–`10.5` | `VAL-103-MANUAL`: tek onay yazımı ve otomatik geri yüklemeyi kapsar; olası `su` diyaloğu, relaunch. `VAL-104-MANUAL`: kurulum, reboot, rollback, 3 launch, SukiSU izni, tile ekleme, long press, drawer, kapılı DCG geçişi; §10 listesi ve `-80`'in dört yazımı. `VAL-105-MANUAL`: push, kurulum, reboot, `lang` geri yükleme, imza/özet kararı, AON kararı | `Faz10.3:163`; `Faz10.4:214`; `Faz10.5:111`, `:218`; `Audit:479-487`; S1, S3; 2026-11-19 |
| W5F10 | `Faz10.1`'i bağlayan bulgular | `AUDIT-FIX-74` (P3): `:76` PRB3 öncesi durur, `:162` kullanıcıya bırakır; iki yerde tek sonuç stop ya da kayıtlı PRB3 skip, PRB dizesi düzenlenmez. `AUDIT-FIX-66` (P3): `:29` bayat, `DEC-33` satırı `Ledger:619`'da var; ikinci satır eklenmez. `AUDIT-FIX-86` (P2): F10.1-01/-02'ye host-yalnız dosya tarama modu (dosya argümanı, adb yok, üç sınıf ve fixture, isabette sıfır-dışı çıkış), `VAL-101-IDENTITY`'de adlandırılır | `Audit:530`, `:538`, `:550`, `:602`; S1, S2; 2026-11-19 |
| W5F11 | Ontology bayt koruma | `AUDIT-FIX-22` (P2): Ontology `:313-318`'de 7 kontrol baytı (NUL `:313`, `:316`); Faz10 satırlarında yok. `AUDIT-FIX-99` Ontology notlarını `Faz10.1` kaydına bağlar; eylem aynı bayt-koruyucu düzenleme (octal `printf '%b'`, bayt diff, `rg -l InitializeScalerStaticCaps`). F10.1-06 aynı dosyayı değiştirir. `-61`, `-88` yalnız `Faz10.1` satırına atıf yapar | `Audit:509`, `:525`, `:552`, `:563`; `Faz10.1:95-97`; S1, S2; 2026-11-19 |
| W5F12 | Sonraki cihaz işinden önceki P2'ler | Ön koşul değil, kullanıcıyla kapatılır. `Faz10.2` öncesi: `-69` (dokuz modda 1080p60/4K60; DCG/LN video başarısız, sonuç tanımlanmalı), `-70` (F10.2-07 zip'i tüm ağaçtan; diff yalnız `setmode.sh`, `tile-app.apk` md5 v2.2'ye eşit), `-78` (ilk boot dört tile ekler; F10.4-11'e dek tap, grant yok; tile sayısı önce/sonra). `Faz10.4` öncesi: `-80` (dört host yazımı onaya; cleanup kapanış snapshot'ından önce) | `Audit:533-534`, `:542`, `:544`, `:589`, `:603-604`; S1; 2026-11-19 |
| W5F13 | Audit §14 destek eylemleri | Üçü de bulgu listesi, ön koşul değil. (1) bounded Step 2 Phase 10 ifade düzeltmesi: `-66`, `-67`, `-68`, `-71`, `-73`..`-76`, `-79`, `-83`..`-85`, `-87`..`-89`. (2) sonraki Step 1 Main amendment: `-58`..`-61`, `-72`, `-81`, `-107`. (3) tek Index düzeltmesi: `-63`, `-64`, `-92`, `-93`, `-101`, `-102`, `-106` | `Audit:593`; S1; 2026-11-19 |
| W5F14 | Yanlış eylemde ve eylemsiz bulgular | `AUDIT-FIX-67`'nin hedefi `Sub-Planing-Index.md` (`:165` "in any order", `:192` "side by side" 4e'ye uydurulacak), ama (3) yerine (1)'de. Destek eylemi olmayan açık bulgular: `-22`, `-99` (Ontology); `-37`, `-62`, `-98` (Comprehension); `-65`, `-97`, `-103`, `-109` (Ledger); `-100`; `-91`, `-104`, `-105`, `-108`; `-82`; `-50`, `-77` | `Audit:509-571`, `:531`, `:593`; S1; 2026-11-19 |
| W5F15 | `Faz10.1` görevleri ve sıra | F10.1-01 probu dondurur (`scripts/hyperos4-probe.py`, PRB1–PRB10 veri); -02 telefonsuz ret kanıtı (11. komut, üç sınıf fixture); -03 PRB7–PRB8; -04 PRB1–PRB6; -05 tarihli notlar; -06 Ontology değişmez 3; -07 Comprehension EV satırları; -08 tek snapshot ve dur. Onaydan önce host işi: -01, -02 ve `-86` dosya modu; sonra -03/-04 canlı, -05 → -06/-07 → -08. Kabul 10 madde; alt ajan önerilmez | `Faz10.1:75-118`, `:131`, `:166`; `Audit:605`; S2; 2026-11-19 |
| W5F16 | `Faz10.1` yazma yolları | §9: `scripts/hyperos4-probe.py` (F10.1-01/-02) ve `docs/hyperos4-adaptation-notes.md` (F10.1-05) yeni, sıcak nokta değil. Sıcak nokta, orkestratörün: `snapshots/` probe dosyası (F10.1-08), `Project-Ontology.md` (F10.1-06), `Project-Comprehension.md` (F10.1-07) ve tabloda olmayan ledger özeti (§12). Salt-okur: modül betikleri, `webroot/index.html`, `scripts/smoke.sh`, iki IMPL96 snapshot'ı | `Faz10.1:135-148`, `:184`; S2; 2026-11-19 |
| W5F17 | PRB özeti | `subprocess.run` ile `platform-tools/adb.exe -s dc27e5d0 shell`, kabuk tırnağı yok, çıktı `%TEMP%`'e. Canlı PRB1–PRB8; PRB9 (AGC) ve PRB10 (`sysui_qs_tiles`) donar, koşulmaz. Kök yalnız PRB4–PRB6; diyalogda dur, host tıklamaz. F10.1-03 F10.1-04'ten önce; snapshot PRB1→PRB8 sırasıyla. Hiçbiri yazmaz; SukiSU `su` kullanımını loglayabilir [ÇIKARIM] | `ORCHESTRATION_PLAN.md:637-661`; `Faz10.1:76`, `:88`, `:104`; S2; 2026-11-19 |
| W5F18 | Kimlik taraması, seri, VAL | Okumadan önce tarama: Luhn-geçerli 15 hane; `persist.sys.miui.sno`, `ro.ril.miui.imei0`, `imei1` anahtar-değer; `ro.serialno`, `ro.boot.serialno` ≠ `dc27e5d0`. İsabette maskeleme yok, abort ve `%TEMP%` silinir; fixture'lar sentetik, commit edilmez. Seri: `-s dc27e5d0` ve `ANDROID_SERIAL=dc27e5d0`; telefon yoksa canlı yarı durur. `VAL-101-PROBE`, `-IDENTITY`, `-NOTES`, `-ONTO`, `-COMP`, `-MANUAL` önerilmiş | `Faz10.1:76`, `:80`, `:124-131`, `:160`; S2; 2026-11-19 |
| W5F19 | Kök yöneticisi kuralı | `ORCHESTRATION_PLAN.md:637` PRB3'te paket değişimine izin verir; `Faz10.1:76` başka yönetici çıkarsa PRB3'ten önce durur; `:162` "PRB3'ün nasıl ilerleyeceğini" kullanıcıya bırakır. Audit yalnız iki sonuç tanır: dur ya da kayıtlı PRB3 skip; PRB dizesi düzenlenmez (`-74`, W4F19) | `ORCHESTRATION_PLAN.md:637`, `:787`; `Faz10.1:76`, `:162`; `Audit:538`, `:606`; S1, S2; 2026-11-19 |
| W5F20 | Kod ve betik notları | PRB6'nın iki `su -c 'cat /proc/1/mountinfo'` çağrısı timeout'suz (PRB4–PRB5 `timeout 20`). `scripts/smoke.sh` `-s` almaz (yalnız `-o`, `-h`); `:33-34` `platform-tools/adb.exe` çalışmazsa PATH'teki `adb`'ye düşer; seri yalnız `ANDROID_SERIAL` ile sabitlenir [ÇIKARIM]. `post-fs-data.sh:101-107` HAL md5 uyuşmazlığında `exit 0` (fail-closed); plan "exit" der, bilgi notu | `ORCHESTRATION_PLAN.md:643-645`; `scripts/smoke.sh:8-9`, `:33-34`; `ishtar-cam-modes/post-fs-data.sh:101-107`; S2; 2026-11-19 |
| W5F21 | Alt plan metni çelişkileri | `Index:165` 10.2–10.4 için "in any order" der; 4e ve `F10.2-04` kapısıyla çelişir (`-67`). `Faz10.3:145` `scripts/smoke.sh` için "owned by `Faz10.2`" der; `:134` `VAL-SMOKE`'u Faz 2.1'e verir, `Faz10.2` dosyayı yazmaz. F10.2-07 için `adb push` komutu tanımlı değil. `Faz10.4:184` `FullResTile.java`'yı `modified` listeler, açıklaması dosyayı siler | `Index:165`; `Audit:531`; `Faz10.3:134`, `:145`; `Faz10.2:94`, `:135`; `Faz10.4:184`; S1, S3; 2026-11-19 |
| W5F22 | `Faz10.2` test paketi derleme anı | F10.2-07 test paketi ağaçtan derlenir; `Faz10.4` kod düzenlemeleri ağaca indikten sonra derlenirse onları da taşır; atfedilebilirlik için derleme anı orkestratörce sabitlenmeli [ÇIKARIM]. İlgili: `-70` | `Faz10.2:94`; `Faz10.4:118`; `Audit:534`; S1, S3; 2026-11-19 |
| W5F23 | Depo kontrolleri | Ledger'da `IMPL-97` ve üstü yok, son `IMPL-96`; sıradaki `IMPL-97`. Comprehension son `EV-45`, `ARC-12` `uncertain`, `HyperOS` 0 isabet. Ontology §5 yalnız `start cameraserver`, değişmez 3 HyperOS adı içermez. Probe ve notlar dosyası yok; `platform-tools/adb.exe` var; `Faz10.1` etiketli snapshot yok. Alt plan atıfları (`setmode.sh:52-58`, `:79-83`, chcon satırları, `action.sh:56`, `index.html`) depoyla uyuşur | `Ledger:533`; `Project-Comprehension.md:76`, `:126`; `Project-Ontology.md:129-132`, `:401`; S2; 2026-11-19 |
| W5F24 | `PROJECT_LOG.md` maskesiz tercih değeri | `081790f` öncesi on satırda maskesiz `pref_48m_key` değeri (`4 · O5` genişletilmiş `pref_*` taraması); `Main-Planing.md`'deki `AUDIT-FIX-81` ile aynı sınıf; düzeltilmedi, push edilmiş; maskeleme ya da kural daraltması kullanıcı kararı | `PROJECT_LOG.md:236`, `:1348`; taslak okuması; 2026-11-19 |
| W5F25 | Bekleme haritası, görev sayıları | `docs/hyperos4-adaptation-notes.md`'yi `Faz10.2` (F10.2-01 karşılaştırması, uyuşmazlıkta dur; F10.2-05 servis seti), `Faz10.3` (dokunulmayacak servisler, kök kanalı), `Faz10.4` (F10.4-01 yönetici kaydı) bekler. `Faz10.4` telefon yarısı `F10.2-04`'ü ve açık 10.2/10.3 penceresinin kapanmasını bekler. `Faz10.3` 10.2/10.4'e bağlı değil; `Faz10.5` üçünün çıkışını bekler. Görevler 8/8/8/14/13 | `Faz10.2:75-77`, `:154-158`; `Faz10.3:153-155`; `Faz10.4:204-208`; `Faz10.5:210`; S2, S3; 2026-11-19 |
| W5F26 | Cihaz pencereleri | 10.1: 1 salt-okur (PRB1–PRB8). 10.2: 2 smoke braketi, 2 kurulum (v2.2, `%TEMP%` test paketi), en az 3 reboot, 9 mod geçişi ve 1 `50mp`, 9×2 video. 10.3: 1 braket (3 snapshot), 1 tercih dosyası yazımı (ve geri yükleme), AGC force-stop, kurulum ve reboot 0. 10.4: 1 braket (4 snapshot), push, kurulum, reboot, 3 kök `am start`, kapılı 1 DCG geçişi. 10.5: 1 braket (3 snapshot), kurulum, en az 2 reboot, `lang` yazımı | `Faz10.2:78-97`; `Faz10.3:79-97`; `Faz10.4:118-124`, `:168`; `Faz10.5:120-128`; S3; 2026-11-19 |
| W5F27 | Çoklu yazarlar, sıcak noktalar | 10.4 ve 10.5 ortak: `action.sh`, `service.sh`, `tile-app/AndroidManifest.xml`, `BaseTile.java`, `tile-app.apk` (sıra 10.4 → 10.5). Tek yazar: `setmode.sh` (10.2), `index.html`, `build.sh` (10.4). `snapshots/` her dilimde. `Faz10.5`'in orkestratör-yalnız yazımları: `module.prop`, `customize.sh`, `CHANGELOG.md`, `docs/release-manifest.md` | `Faz10.1:135-148`; `Faz10.2:135-150`; `Faz10.3:142-149`; `Faz10.4:177-200`; `Faz10.5:182-206`, `:210`; S3; 2026-11-19 |
| W5F28 | Modül giriş noktaları | Kurulum `customize.sh` (10.5). Erken boot `post-fs-data.sh` (`mode` okur) ve `halpatch.sh`: hiçbir dilim yazmaz. Geç boot `service.sh` `:32`'de `action.sh tiles install` çağırır (10.4, 10.5). `action.sh` MODES `:30`, `TILE_ADD_ORDER` `:43`, case `:169` (10.4, 10.5). `setmode.sh` `restart_camera` `:47`, `wait_svc` `:110` (yalnız 10.2). Tile-app ve `webroot/index.html` `ksu.exec` `:204` (10.4; sürüm, yorum 10.5) | `customize.sh:1-15`; `service.sh:19-43`; `action.sh:7-203`; `setmode.sh:14-47`; S3; 2026-11-19 |
| W5F29 | Faz gruplama olguları | 10.1 salt-okur; notlar çıkmadan 10.2–10.4 başlayamaz, aynı fazda ancak 10.1'den sonra. Aday faz {10.1, 10.2, 10.3, 10.4}: dört dilim; cihaz sırası 10.1 probu → 10.2 braket-1 (F10.2-02..04) → 10.4 telefon yarısı; 10.3 braketi bağımsız ama tek pencere kuralına tabi. Kâğıt işi F10.4-02..09, -13 paralel. 10.5, 10.1 ile aynı fazda olamaz (10.2–10.4 çıkışı, `dist/` ve manifest) | `Faz10.1:154`, `:162`; `Faz10.2:158`; `Faz10.4:208`; `Faz10.5:189-190`, `:210`; S3; 2026-11-19 |
| W5F30 | `5 · O1` için açık konular | (1) faz gruplaması (W5F29); (2) `Faz10.1` sıcak nokta yazımları, `-22`/`-99` sırası (W5F11, W5F16); (3) `-74` ve plan `:637` (W5F19); (4) `-86` host dosya modu (W5F10, W5F15); (5) `-66`, ikinci `DEC-33` yok (W5F10); (6) üç destek eylemi, `-67`, `Index:165` (W5F13, W5F14, W5F21); (7) `-69`, `-70`, `-78`, `-80` (W5F12, W5F22); (8) maskesiz `pref_48m_key` (W5F24); (9) bayat "bekler" ibareleri (W5F07); (10) `VAL-101-MANUAL` (W5F08, W5F15) | W5F05–W5F29; S1, S2, S3; 2026-11-19 |

### 9.2 Aşama ve görev planı (`5 · O1`, 2026-11-19)

**Onay:** kullanıcı, 2026-11-19 ≈ 20:40Z (form "onay"). Plan tablosu formdan önce sohbette gösterildi; on karar (`W5F30`) iki formla kapandı, onunda da öneri (aşağıda). Kullanıcının orkestrasyon şablonundan farklar (yeni dal, `isolated`, `outputSchema`, `librarian`, `designer`) açılış özetinde söylendi; plan kazandı (§0): dal sürer, şablonun Faz 2–5'i `5 · O2`–`5 · O5`'tir.

**`W5O1OPN` (açılış, 2026-11-19T19:38Z–19:46Z):** dal `integrate/impl-96`, ağaç temiz, 96 commit; uç `Window 5 O0 follow-up: shifted pipe exception lines in the hand-off` (`--grep '^Window 5 O0 follow-up:'` tek commit), `HEAD~1` `Window 5 O0: discovery for the first Step 4 slice` (`--grep '^Window 5 O0:'` tek commit); etiket yok; 356 izlenen dosya; §1'de `5 · O0` `done`, ilk `pending` `5 · O1`.
- **Yayın (durum (a), push edilmedi):** `origin/main` = yerel `main` = `77b5ded`; `origin/main..HEAD` = 2; `ls-remote`: `HEAD`, `main`, `integrate/impl-96` = `77b5ded` (tam hash). `gh api -i` (19:38:59Z–19:39:02Z): `ishtar_cam_modes` 200 (özel); `ishtar` (özel), `android_local_manifests`, `android_device_xiaomi_ishtar` (açık) 200; silme yok.
- **Taban (19:39Z–19:40Z):** §3 Geçitleri tuttu: `step2`, `step1`, `step3-preflight` `--strict` 0; `all` 0, yalnız `P2:6,P3:49`; `step3` 0, `--strict` 1 (`strict_warning`); V2 1 (`READY`); V3 PASS, sha256 aynı. Ek A.5: `value_lines=6`, `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=30` → PASS (28'den 30'a; `5 · O0` metni [ÇIKARIM]).
- **Snapshot (19:46:17Z, betik; danışman notu üzerine):** `Main-Planing.md` sha256 `6790b6ae…`, 406 satır, 77.019 B, CRLF, NUL 0; ledger 662 satır, 657.403 B, CRLF, NUL 0; Audit 635 satır, 102.396 B, LF, NUL 0; Ontology LF, NUL 2. Değişmedi.
- **Girdi:** §9.1 ve iki salt-okur scout: S4 (`Faz10.1` alt planı, ledger `:111`, Comprehension, Ontology, §7.2 PRB tablosu), S5 (Audit §12–§14, Index `:160`–`:195`).
- **Yeni olgular:** alt plan kabulü 10 madde (`Faz10.1:109`–`:118`); F10.1-08 snapshot'ı "after the identity scan passes" yazılır (`:104`); alt ajan önerilmez, gerekçe tek adb taşıması (`:166`); smoke braketi gerekmez (`:44`, `:144`); ölçümden önce öngörü kuralı alt planda yok, §9 Kabul bağlar; `-86` alt planda yok, yalnız `Audit:550`; F10.1-06 Ontology §7 madde 3'ü (`:402`) değiştirir, kontrol baytlarından (`:313`–`:318`) uzak; `-22`, `-99` hiçbir destek eylemi listesinde yok; Audit §14 düzeltmelerden sonra yeniden denetim istemez (`Audit:591`, `:613`).
- **Bağlam (Ek A.7):** açılış 86,2k; scout'lardan sonra 152,3k; onayda 191,5k.

**Dilim (karar 1):** yalnız `Faz10.1`. 10.2–10.4 notlara dayanır (`W5F25`, `W5F29`); Pencere 6'nın `O0`/`O1`'i onları notlar elde birlikte planlar; `Faz10.5` en son.

**Oturumlar** (tahmin §0 adım 9; açılış ≈ 90k, taban dahil; tur başına ≈ 6k yürütme, ≈ 10–12k yazım). §9 varsayılanı (`O2`–`O4` tek oturum) ≈ 460k tutar; `O2`+`O3a` ≈ 280k, `O3b`+`O4` ≈ 265k: birleşim yok, her aşama ayrı oturum.

| Aşama | Kapsam | Görevler | Kapı ve geçit | Tahmin | Önkoşul |
|---|---|---|---|---|---|
| `5 · O2` | Kontrat (§9.3): prob arayüzü (canlı mod, `--self-test`, `-86` dosya modu, çıkış kodları, host tarafı zaman aşımı; PRB dizeleri değişmez); PRB1–PRB10 aynen (§7.2); öngörü ve karar kuralları (IMPL96 snapshot'larından, ölçümden önce); `-74` kuralı; not iskeleti (10.2–10.4'ün beklediği bölümler, `W5F25`); sıcak nokta yazım kuralları; İngilizce görev metinleri; VAL komutları | `CT5` | açılışta taban; bayt, boru, kimlik | 90k + 9 × 12k ≈ 200k | `5 · O1` |
| `5 · O3a` | Host işi, telefon yok: F10.1-01, -02, `-86` | `PRB-W` → `PRB-R` ∥ `PRB-S` → `PRB-F` (gerekirse) → `HV5` | VAL-101-PROBE, -IDENTITY (host); taban | 90k + 14 × 6k ≈ 175k | `5 · O2` |
| `5 · O3b` | Tek cihaz penceresi ve kanıt: F10.1-03, -04, -08, -05 | `VAL-101-MANUAL` (onay) → `DEV5` → `NTS-W` | onay formu; tarama; VAL-101-IDENTITY (canlı), -NOTES; taban | 90k + 16 × 6k ≈ 185k | `5 · O3a` |
| `5 · O4` | Sıcak noktalar ve geçitler: F10.1-06, -07; ledger | `ONT5` → `CMP5` → `LDG5` → `GATE5` | VAL-101-ONTO, -COMP; Ontology bayt diff'i; ledger CRLF ve yalnız ekleme; §3 Geçitleri | 90k + 8 × 10k ≈ 170k | `5 · O3b` |
| `5 · O5` | Son inceleme, kapanış, yayın | `REV-6` ∥ `SEC-E` → `FIX5` → `GATE5` → `C5` → FF (onay) → `RID` → push (onay) → `LSR`, `DEL5` | `GATE5` yeniden; kimlik; `ls-remote` | 90k + 20 × 6k ≈ 210k | `5 · O4` |

**Görevler** (alt ajanlar doğrulayıcı, test, format ve adb çalıştırmaz; dönüş bloğu §3; aynı anda tek yazar, `run-step4.md` "only one writer modifies files per slice"):

| Kimlik | Aşama | Ajan | İş | Yazma yetkisi | Kabul ve doğrulama | Bağımlı |
|---|---|---|---|---|---|---|
| `CT5` | `O2` | orkestratör | Kontrat §9.3 (oturum tablosundaki kapsam) | bu dosya | bayt, boru, kimlik | `5 · O1` |
| `PRB-W` | `O3a` | `task` | F10.1-01, -02, `-86`: PRB tablosu veri; `-s dc27e5d0` ve `ANDROID_SERIAL`; döküm `%TEMP%`'e; okumadan önce kimlik taraması (üç sınıf), isabette abort ve silme, maskeleme yok; 11. komut reddi; dosya modu (dosya argümanı, adb yok, isabette sıfır-dışı çıkış); sentetik fixture, commit edilmez | `scripts/hyperos4-probe.py` (tek sahip) | alt plan kabul 1–3; `-86` | `CT5` |
| `PRB-R`, `PRB-S` | `O3a` | `reviewer`; `security-reviewer` (kabuksuz: girdi `local://`) | Doğruluk ve kontrata uyum; komut yürütme, kimlik taraması, seri sabitleme, zaman aşımı | yalnız `local://` | P0/P1 beklenmedik durum (§0 adım 6) | `PRB-W` |
| `PRB-F` | `O3a` | `task` | İnceleme bulgularının düzeltmesi (gerekirse) | aynı betik | bulgular kapandı | `PRB-R`, `PRB-S` |
| `HV5` | `O3a` | orkestratör | Host doğrulaması: `--self-test` (11. komut reddi, üç sınıf fixture); dosya modu (isabette sıfır-dışı, temiz dosyada 0) | — | VAL-101-PROBE, -IDENTITY (host yarısı) | `PRB-F` |
| `DEV5` | `O3b` | orkestratör (adb yalnız onda) | `VAL-101-MANUAL` (karar 10) → F10.1-03 (PRB7–PRB8) → F10.1-04 (PRB1–PRB6) → tarama → F10.1-08 snapshot (PRB1→PRB8 sırası) → `%TEMP%` silinir; PRB9, PRB10 koşulmaz | `snapshots/YYYYMMDD-HHMM__Faz10.1__probe.txt` | VAL-101-MANUAL, -IDENTITY (canlı); cihaza yazım yok | `HV5` |
| `NTS-W` | `O3b` | `task` | F10.1-05: notlar snapshot'tan; tarihli; çıkarımlar işaretli | `docs/hyperos4-adaptation-notes.md` (tek sahip) | alt plan kabul 4–7 (VAL-101-NOTES) | `DEV5` |
| `ONT5`, `CMP5` | `O4` | orkestratör | F10.1-06 (Ontology §7 madde 3, `:402`; karar 2); F10.1-07 (`EV-45`'ten sonra yeni satırlar; `EV-12`, `ARC-12` değişmez) | Ontology, Comprehension | alt plan kabul 8–9; Ontology bayt diff'i (NUL 2, `:313`–`:318` aynen) | `NTS-W` |
| `LDG5` | `O4` | orkestratör | Ledger: `IMPL-97` (§5); `:111` durum ve Next Action; `:112`–`:115` Blocker eki (karar 9); `-66` notu (karar 5) | ledger §4/§5 | CRLF; değişen satır başına difflib "yalnız ekleme"; §4 satırında 10 boru | `ONT5`, `CMP5` |
| `GATE5` | `O4`; `O5`'te yeniden | orkestratör | §3 Geçitleri; alt plan kabul 10 (cihaza yazım yok, IMPL96 snapshot'ları bayt-aynı) | — | tabanla aynı | `LDG5` |
| `REV-6`, `SEC-E` | `O5` | `reviewer`, `security-reviewer` | Pencere 5 diff'i (`77b5ded..`): doğruluk, kontrata uyum, eksikler; sır ve kimlik değeri | yalnız `local://` | dönüş bloğu | `5 · O4` |
| `FIX5`, `C5`, `FF`, `RID`, `PUSH`, `LSR`, `DEL5` | `O5` | orkestratör (düzeltme gerekirse `task`) | Düzeltme, faz kapanış commit'i, onaylı yayın, silinecek depoların ölçümü | — | Ek A.5 | `REV-6`, `SEC-E` |

**Sahiplik:** yazma yetkisi yalnız yukarıdaki tabloda. Orkestratörün (§3): `snapshots/`, Ontology, Comprehension, ledger §4/§5, bu dosya, PROJECT_LOG, `NEXT_PROMPT.md`, git ve bütün adb komutları (tek taşıma, `Faz10.1:166`). Herkese salt-okur: `Main-Planing.md`, Index, Audit, `AUDIT12_FINDINGS.md`, alt planlar, `ishtar-cam-modes/`, `scripts/smoke.sh`, `scripts/build-release.py`, iki IMPL96 snapshot'ı, `CHANGELOG.md`, sürüm yerleri, `docs/release-manifest.md`, `.gitignore`, `.gitattributes`, `dist/`.

**Kabul:** alt planın on kriteri (`Faz10.1:109`–`:118`); `-86` (`Audit:550`); §3 Geçitleri tabanda (Audit ve P2/P3 sayıları değişmez); cihaz yalnız onaylı ve salt-okur, smoke braketi yok; öngörü ve karar kuralları `CT5`'te ölçümden önce (§9 Kabul); Ek A.5 PASS.

**Sıra notu:** F10.1-08 snapshot'ı alt planın sözüyle tarama geçince (`Faz10.1:104`), canlı koşudan hemen sonra yazılır; notlar (F10.1-05) ondan çıkar; döküm oturum sınırını geçmez (§0 adım 8). `W5F15`'in "-05 → -06/-07 → -08" sırasından tek sapma; plan onayıyla kabul edildi.

**Kararlar** (iki form, 2026-11-19; onunda da öneri):
1. **Dilim:** yalnız `Faz10.1` (yukarıda).
2. **Ontology:** yalnız F10.1-06, `edit` ile ve bayt diff'iyle; 2 NUL ve `:313`–`:318`'in 7 kontrol baytı aynen kalır; `-22`, `-99` açık.
3. **`-74`:** PRB1/PRB2 `com.sukisu.ultra` dışında bir yönetici bulursa PRB3'ten önce durulur; kullanıcı iki sonuçtan birini seçer: canlı yarı biter ya da PRB3 kayıtlı atlanır. PRB dizeleri değişmez. §7.2'nin PRB3 paket değişimi cümlesi (`:647`) ve alt plan `:162`'nin serbestliği `Faz10.1`'de bu iki sonuçla sınırlıdır.
4. **`-86`:** dosya modu F10.1-01/-02'de, cihaz onayından önce; `VAL-101-IDENTITY`'de adlandırılır; 10.2–10.5 tüketir.
5. **`-66`:** ikinci `DEC-33` yazılmaz (ledger `:619`); alt plan `:29` destek eylemi (1)'e kalır; `IMPL-97`'de not.
6. **Destek eylemleri:** Pencere 5'te yok. (1) ve (3), `-67` (3)'e taşınarak (Index `:165`, `:192`), `Faz10.2` cihaz işinden önce tek sınırlı düzeltme; zamanı Pencere 6 `O1`. (2) sonraki Step 1'e.
7. **`-69`, `-70`, `-78`, `-80`, `W5F22`:** Pencere 6 `O1`'de, notlar elde.
8. **Maskesiz `pref_48m_key` değeri (`W5F24`):** `5 · O1` kapanışında `PROJECT_LOG.md`'de `W5F24`'ün on satırında `[value withheld]` ile maskelendi; değer için `docs/agc-12mp-configuration.md`'ye atıf; geçmiş yeniden yazılmadı. Kapsam dışı, değişmedi: geçiş gösterimli satırlar (`:364`, `:367`, `:622`, `:365`) ve öteki tercih anahtarları (PROJECT_LOG §2.6, §11).
9. **Bayat ibareler (`W5F07`):** `LDG5` `:111`'i günceller; `:112`–`:115` Blocker hücrelerine tarihli ek (yalnız ekleme).
10. **`VAL-101-MANUAL`:** `5 · O3b` başında tek evet/hayır formu (host işi ve incelemeler yeşilse): telefonun `dc27e5d0` olduğu teyidi; önce PRB7–PRB8, sonra PRB1–PRB6; kök diyaloğunda durulur, karar kullanıcının.

**Kimlikler ve commit'ler:** görev kimlikleri §3'te (Adlandırma, Pencere 5 görevleri); `Faz10.1`'in ledger kaydı `IMPL-97`; aşama kapanışları `Window 5 O2: contract for Faz10.1`, `Window 5 O3a: host probe for Faz10.1`, `Window 5 O3b: device probe and notes for Faz10.1`, `Window 5 O4: hot spots and gates for Faz10.1`; faz kapanışı `C5` = `Window 5 O5: final review and closing for Faz10.1`. FF ve push yalnız `5 · O5`'te, `C5`'ten sonra, ayrı onaylarla; ara kapanış commit'leri o zamana kadar yereldir.

### 9.3 Kontrat (`5 · O2`, 2026-11-20)

`CT5`'in çıktısı. `5 · O3a`–`5 · O5` bu bölümü ve Ek A.9'u (İngilizce görev metinleri; kontratın parçası) uygular. Kontrat onay kapısı değildir (`4 · O2` emsali). Kontratı yalnız orkestratör değiştirir ve PROJECT_LOG §11'e yazar; alt ajan ihtiyacı raporlar. Satır numaraları `7445fda` ağacınındır; yerler alıntıyla doğrulanır.

**`W5O2OPN` (açılış, 2026-11-20T06:29Z–06:41Z):** dal `integrate/impl-96`, ağaç temiz, 97 commit; uç `Window 5 O1: plan for the first Step 4 slice` (`--grep '^Window 5 O1:'` tek commit), `HEAD~1` `Window 5 O0 follow-up: shifted pipe exception lines in the hand-off`; etiket yok; 356 izlenen dosya; §1'de `5 · O1` `done`, ilk `pending` `5 · O2`.
- **Yayın (durum (a), push edilmedi):** `origin/main` = `main` = `77b5ded`; `origin/main..HEAD` = 3; `ls-remote`: `HEAD`, `main`, `integrate/impl-96` = `77b5ded` (tam hash). `gh api -i` (06:30:28Z–06:30:31Z): `ishtar_cam_modes` 200; silinecek üç depo 200; silme yok.
- **Snapshot (06:31Z, `py -3` bayt betiği):** `Main-Planing.md` sha256 `6790b6ae…`, 406 satır, 77.019 B, CRLF, NUL 0; ledger 662 satır, 657.403 B, CRLF, NUL 0; Audit 635 satır, 102.396 B, LF, NUL 0; Ontology 453 satır, 87.114 B, LF, NUL 2. Değişmedi.
- **Ek ölçüm (kabul 10 ve `GATE5` için):** IMPL96 probe snapshot'ı sha256 `1ac46226aff016b5bd1b83c6785851fe29dbe01202edd3f40b1a7a3308243d41` (374 satır, 20.078 B, LF); smoke tabanı `dbbf5b4fccc5b2682466e53524b5e93854afdabe39c4b5385612a7c40d60d462` (157 satır, 5.673 B, LF); Comprehension 176 satır, 57.030 B, LF, NUL 0; `Faz10.1` alt planı 193 satır, 25.142 B, LF. Host `py -3` = Python 3.14.10.
- **Taban (06:32Z):** §3 Geçitleri tuttu: `step2`, `step1`, `step3-preflight` `--strict` 0; `all` 0, yalnız `P2:6,P3:49`; `step3` 0, `--strict` 1; V2 1, `READY`; V3 PASS, sha256 aynı. Ek A.5: `value_lines=6`, `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=30` → PASS.
- **Girdi:** üç salt-okur scout: S6 (IMPL96 snapshot'ları ve `W3P01`–`W3P04`'ten PRB1–PRB8 öngörüleri), S7 (notların tüketicileri ve başlıkları), S8 (host betik gelenekleri: `scripts/build-release.py`, `scripts/smoke.sh`, `.gitignore`, `.gitattributes`).

**Prob arayüzü** (`PRB-W` yazar; İngilizce şartname Ek A.9.2). Tek dosya `scripts/hyperos4-probe.py`; yalnız standart kütüphane; `build-release.py` gelenekleri (argparse, `SELF-TEST: PASS`/`FAIL`, LF, dört boşluk). Beş mod:
- `--self-test`: hiçbir süreç başlatmaz. PRB sha256'sı; 11. komutun, PRB9'un, PRB10'un ve tablo dışı yükün adb başlamadan reddi; üç kimlik sınıfının her biri için sentetik fixture (yakalanır, doğru satır, döküm silinir); temiz fixture (`dc27e5d0`, `<redacted>`, yalnız anahtar adı, Luhn'u tutmayan 15 hane) geçer; dosya modu uçtan uca; çıktıda fixture değeri yok.
- **Fixture'lar** çalışırken sentetik rakamlardan üretilir (Luhn kontrol hanesi hesaplanır, anahtar adları birleştirilir), geçici dizinde kalır ve silinir; commit edilmez.
- `--scan-file YOL [YOL …]` (`-86` dosya modu, karar 4): adb yok; üç sınıf; dosya başına yalnız sınıf sayıları ve isabet satır numaraları, satır metni asla; `Faz10.2`–`10.5` aynı komutu tüketir.
- `--live services` (F10.1-03: PRB7, PRB8) ve `--live manager [--skip-prb3]` (F10.1-04: PRB1–PRB6). Her çağrı `platform-tools/adb.exe -s dc27e5d0 shell <PRBn>` biçiminde liste argümanıdır; ortamda `ANDROID_SERIAL=dc27e5d0`; stdin boş; stdout ve stderr boru değil, doğrudan `%TEMP%` dökümüne; PRB başına host zaman aşımı 60 s (PRB6 dahil; PRB dizeleri değişmez).
- `--assemble MANAGER SERVICES` (F10.1-08): iki dökümü yeniden tarar; geçerse `snapshots/YYYYMMDD-HHMM__Faz10.1__probe.txt`'yi (dakika: `services` koşusunun UTC başlangıcı) PRB1→PRB8 sırasıyla yazar, sonra iki dökümü siler; isabette ikisini de siler, hiçbir şey yazmaz; bir `__Faz10.1__probe` dosyası zaten varsa yazmaz.
- **PRB verisi:** §7.2 `:650`–`:659` aynen. On yük (kimlik ve ardındaki boşluklar çıkarılmış) `\n` ile birleşince 1.439 B, sha256 `515d426d45bb8cf90ea5c5b9db9cf84b210983c10be4a6665384778700188f84` (2026-11-20, betik); betik bu değeri taşır, `--self-test` doğrular. Canlı izin listesi PRB1–PRB8; PRB9, PRB10 veri olarak donar.
- **Seri ve adb:** yalnız depo kökündeki `platform-tools/adb.exe`, betiğin konumundan çözülür; PATH'teki `adb`'ye düşmez (`smoke.sh:33-34`'ün tersine). Ortamdaki `ANDROID_SERIAL` başka bir değerse adb başlamadan ret. PRB dışı adb çağrısı ve yoklama komutu yok: telefon yoksa ilk PRB'nin adb hatası canlı yarıyı durdurur, başka seri denenmez.
- **Kimlik taraması** (alt plan `:80`, `:125`), döküm kapanınca ve kimse okumadan: sınıf 1 rakamla sınırlı, Luhn-geçerli 15 hane; sınıf 2 `persist.sys.miui.sno`, `ro.ril.miui.imei0`, `ro.ril.miui.imei1` için `key=value`, `key: value` ya da `[key]: [value]` biçiminde boş olmayan, `<redacted>` olmayan değer; sınıf 3 `ro.serialno`, `ro.boot.serialno` için aynı biçimlerde `dc27e5d0`, boş ve `<redacted>` dışındaki değer. İsabette maskeleme yok.
- **Kaynak kuralı:** betik metni Ek A.5'ten geçer: 15 haneli literal yok; üç kimlik anahtarından birinin hemen ardından `=` ya da `:` ve değer gelen satır yok.

| Çıkış | Anlam | Karar |
|---|---|---|
| 0 | Başarı: self-test PASS; dosyada isabet yok; canlı grup bitti, tarama geçti, döküm tutuldu; snapshot yazıldı | Sonraki adım |
| 1 | Self-test FAIL ya da kimlik isabeti (dosya modunda sayı ve satır; canlı modda ve `--assemble`'da döküm silindi) | Beklenmedik durum; değer okunmaz, aranmaz |
| 2 | Kullanım hatası ya da ret (11. komut, PRB9, PRB10, farklı `ANDROID_SERIAL`, okunamayan dosya); adb başlamadı | Komut düzeltilir; betik hatasıysa `PRB-F` |
| 3 | `platform-tools/adb.exe` yok ya da `dc27e5d0` bulunamadı, yetkisiz ya da çevrimdışı; döküm silindi | Canlı yarı durur; kullanıcı telefonu bağlar ya da yarıyı bitirir |
| 4 | `-74`: PRB1 ya da PRB2'de `com.sukisu.ultra` dışında kök yöneticisi; PRB3'ten önce durdu; döküm tarandı, tutuldu | Karar 3: kullanıcı canlı yarıyı bitirir ya da `--skip-prb3` ile PRB3 kayıtlı atlanır |
| 5 | Kök ya da zaman aşımı durağı: bir PRB 60 s'yi aştı ya da PRB4'ten sonra `u:r:` bağlamı yok; sonraki PRB'ler koşmadı; döküm tarandı, tutuldu | Kök diyaloğu sayılır: host dokunmaz, karar kullanıcının |

**Öngörüler** (ölçümden önce, 2026-11-20; kaynak IMPL96 snapshot'ları ve `W3P01`–`W3P04`, S6). `DEV5` canlı sonucu bu tabloyla karşılaştırır. Tutmayan öngörü notlara tarihli olgu olarak, PROJECT_LOG §11'e de sapma olarak yazılır. "Beklenmedik durum" yazan satırlar §0 adım 6'dır: notlar ve sıcak noktalar kullanıcı kararına kadar yazılmaz.

| PRB | Öngörü | Çelişki ve karar |
|---|---|---|
| PRB1 | İki satır: `com.sukisu.ultra` versionCode 41140 ve `com.xiaomi.android.overlay.ishtar` versionCode 33 (desendeki `ishtar` aygıt kod adını da tutar; yönetici değil) | Başka kök yöneticisi: çıkış 4 (karar 3). `com.ishtar.*` paketi: modül izi, beklenmedik durum. Sürüm farkı: kayıt |
| PRB2 | Tek etkinlik, `com.sukisu.ultra/.ui.` altında (`W3P01`'de rastgele adlı `hdhrsdynpwdActivity`; APK yeniden kurulmadıkça aynı [ÇIKARIM]) | Başka paket: çıkış 4. Etkinlik yok ya da adı farklı: kayıt (F10.4-01 girdisi) |
| PRB3 | `versionCode=41140`, `versionName=v4.3.0-r1`, `lastUpdateTime` satırı; `.ui.webui.WebUIActivity` için "No activity found" | Farklı sürüm ya da etkinlik çözülürse: kayıt; F10.4-01 41140'tan farkta durur (S7) |
| PRB4 | `4.3.0-r1:KernelSU`, `41140`, `ksud 4.3.0-r1 (uapi: 6)`, `u:r:ksu:s0`; diyalog yok (`W3P02`) | `u:r:` yok ya da zaman aşımı: çıkış 5. Sürüm farkı: kayıt |
| PRB5 | `/data/adb/ksu` listesi `.allowlist` ile; `metamodule` için "No such file"; `metamodule=` isabeti yok; sayı `0` | Sayı sıfırdan büyük, `metamodule` dizini ya da isabeti: modül izi, beklenmedik durum |
| PRB6 | `4 data/app`, `1 system/lib64`, `1 system/priv-app`; KSU kaynaklı sayı `0` | `odm/` ya da `vendor/` altında mount, ishtar modül dizini ya da KSU sayısı sıfırdan büyük: beklenmedik durum. Öteki sayı farkı: kayıt |
| PRB7 | Üç `init.svc` satırı `running`: `cameraserver`, `vendor.camera-provider`, `vendor.camera-provider-2-7-ext-uvc`; rc'de ayrıca tanımlı ve çalışmayan `vendor.camera-provider-2-7-ext`, `virtual_camera`; `ps` etiketleri `cameraserver` ve `hal_camera_default` [ÇIKARIM] | Hizmet seti 2026-11-15'ten farklı: kayıt; F10.2-01 o farkta durur (S7) |
| PRB8 | İki dosya `root root`, `u:object_r:vendor_file:s0`, 27.305.440 B ve 1.062.250 B; `/odm/lib64/hw` `vendor_hal_file`, `/odm/lib64/camera` `vendor_file` [ÇIKARIM] | Dosya etiketi ya da boyutu farklı: HAL ya da sensör değişmiş (Ek A D4), beklenmedik durum. Dizin etiketi farkı: kayıt |

**Karar kuralları** (`DEV5`; karar 3 ve 10):
- **Sıra:** `VAL-101-MANUAL` → `--live services` → `--live manager` → `--assemble` → snapshot'ta `--scan-file` → Ek A.5 → `%TEMP%`'te `ishtar-faz101-*` dosyası kalmadığı → IMPL96 iki snapshot'ın sha256'sı yukarıdaki değerlerde. Smoke braketi yok, cihaza yazım yok; her adım bir öncekinin çıkış 0'ına bağlı.
- **Kimlik isabeti** (çıkış 1): döküm silinmiştir; değer okunmaz, aranmaz, yeniden kurulmaz; beklenmedik durum. Yeniden koşu kullanıcı kararıyla.
- **`-74`** (çıkış 4): kullanıcı iki sonuçtan birini seçer: canlı yarı biter (tutulan dökümler `--assemble` ile durma kaydıyla birlikte saklanır, `Faz10.1` kabulü eksik kalır, plan değişikliği gerekir) ya da `--live manager --skip-prb3` (durmuş döküm silinir; atlama dökümde ve notlarda kayıtlı). PRB dizeleri değişmez; başka yönetici için PRB3 düzenlenmez (Audit `-74`).
- **Kök diyaloğu** (çıkış 5 ya da kullanıcının telefonda gördüğü diyalog): host dokunmaz. Kullanıcı izin verirse durmuş döküm silinir ve `--live manager` baştan koşar; vermezse canlı yarı biter (yukarıdaki gibi).
- **Telefon yok** (çıkış 3): kullanıcı `dc27e5d0`'ı bağlar ve aynı grup baştan koşar; başka seri ya da PATH'teki `adb` kullanılmaz.
- **Bir grup iki kez koşarsa** yalnız son geçen dökümü `--assemble`'a girer; öteki silinir. Her koşu PROJECT_LOG §11'e UTC zamanıyla yazılır.

**Not iskeleti** (`NTS-W`; Ek A.9.6, S7): `docs/hyperos4-adaptation-notes.md` dokuz H2 başlığı bu sırayla taşır: `Measurement run`, `Root manager and WebUI` (F10.4-01), `Root channel` (`Faz10.3`, F10.4-01), `KernelSU state` (`Faz10.4`, `Faz10.2`), `Camera services` (F10.2-01, F10.2-05, `Faz10.3`), `Restart order` (F10.2-05), `File labels` (F10.2-01), `Comparison with 2026-11-15` (olgu başına `matches` ya da `differs`; F10.2-01 farkta durur), `Inferences and open questions` (metamodule sorusu `Faz10.4`'e, yanıtlanmaz). Kabul 4–7 bu başlıklarla karşılanır. Sınırlar notlarda söylenir: PRB7'nin rc taraması yalnız `/system`, `/vendor`, `/odm` `etc/init`; sağlayıcı ikili yolu PRB7'de yok, 2026-11-15 tarihiyle kalır; AGC sahibi, etiketleri ve QS kutucukları ölçülmedi (PRB9, PRB10).

**Sıcak nokta kuralları** (yalnız orkestratör):
- **Snapshot (`DEV5`):** yalnız `--assemble` yazar; LF, CR 0, NUL 0; başlıkta iki `taken` (UTC), `serial dc27e5d0`, tarama sonucu; düzeltilmez. Kanıt kopyası değildir: `%TEMP%` dökümleri silinir.
- **Ontology (`ONT5`, karar 2; F10.1-06):** iki `edit`. (1) §7 madde 3 (`:402`) tek satır olarak yeniden yazılır: AOSPA kara önizleme geçmişi ve `IMPL-13` cümleleri korunur; ölçülmüş HyperOS 4 adları tarihleriyle; iki yarı: istemci HAL'den önce durur, HAL istemciden önce başlar. (2) §5 yeniden başlatma listesinden sonra (`:133` boş satırından sonra) bir tarihli işaret paragrafı ve boş satır: §5 adım 2, son adım ve §6 kamera çerçevesi maddesi (`:143`) AOSPA geçmişidir, HyperOS 4 seti madde 3'te.
- **Ontology bayt diff'i** (`py -3`, `difflib` satır listesi üstünde): yalnız bir 2 satırlık ekleme ve bir 1 satırlık değişim; NUL 2; 7 kontrol baytı aynı sırayla ve aynen, satırları +2 kayar (`:313`–`:318` → `:315`–`:320`); LF; 455 satır. `-22`, `-99` açık kalır.
- **Comprehension (`CMP5`; F10.1-07):** `EV-45`'ten (`:76`) hemen sonra dört satır `EV-46`–`EV-49`: hizmet seti, dosya etiketleri, yönetici, mount özeti. Her biri 7 boru; Evidence Type `runtime`; Confidence `confirmed`; Evidence Source snapshot yolu, PRB kimlikleri ve UTC tarih. Çıkarımlar satır olmaz. `EV-12`, `ARC-12` bayt-aynı; `difflib`: yalnız bir 4 satırlık ekleme; 180 satır, LF.
- **Ledger (`LDG5`):** CRLF korunur; değişen satır baştan yazılır, her biri `difflib` ile denetlenir. `:111` (`Faz10.1`): yalnız Status (kabul 1–10 karşılandıysa `verified`, değilse `implemented` ve eksik kriter Blocker'da), Run ID `IMPL-97`, Validation Evidence, Blocker, Next Action, Updated At değişir; Sub-plan Path, Snapshot ID, Superseded By aynen; 10 boru.
- **Ledger ekleri:** `:112`–`:115` Blocker hücresine tarihli ek (karar 9), `difflib` yalnız ekleme. §5'te `IMPL-96` satırından hemen sonra `IMPL-97` satırı (7 boru): dilim, VAL kanıtı, snapshot ve notlar yolu, `-66` notu (ikinci `DEC-33` yok, `:619`; karar 5), `EV-12` ve `ARC-12`'nin değişmediği. Ledger 663 satır, hepsi CRLF.

**VAL komutları** (kökten; `HV5` host yarısı, `DEV5` canlı yarısı):
- `VAL-101-PROBE`: `py -3 scripts/hyperos4-probe.py --self-test` → çıkış 0, son satır `SELF-TEST: PASS`, PRB sha256 satırı yukarıdaki değerle. `PRB-R` kod okumasıyla doğrular: her süreç `platform-tools/adb.exe` ve `-s dc27e5d0` ile başlar, yük tablodan gelir, `am start` yok. Canlı yarı: iki grup çıkış 0, snapshot başlığında argv biçimi.
- `VAL-101-IDENTITY` (host): self-test sınıf satırları; `py -3 scripts/hyperos4-probe.py --scan-file snapshots/20261113-1819__IMPL96__hyperos4-readonly-probe.txt snapshots/20261113-1821__IMPL96__hyperos4-smoke-baseline.txt` → öngörü çıkış 0, sınıf sayıları 0 (maskeli değerler ve `dc27e5d0` geçer); `HV5`'in `%TEMP%`'te ürettiği sentetik isabet dosyasında çıkış 1, dosya sonra silinir.
- `VAL-101-IDENTITY` (canlı): iki döküm ve `--assemble` taraması geçti; snapshot'ta `--scan-file` 0; Ek A.5 PASS.
- `VAL-101-NOTES`: notlarda `--scan-file` 0; dokuz başlık sırasıyla; her olgu satırında bir `2026-` tarihi; adlı iki çıkarım `[INFERENCE]` ile; `pref_` değeri yok; kabul 4–7 satır numaralarıyla eşlenir.
- `VAL-101-ONTO`, `VAL-101-COMP`: yukarıdaki bayt kuralları; kabul 8–9.
- `VAL-101-MANUAL` (`5 · O3b` başı, karar 10): tek evet/hayır formu: bağlı telefon `dc27e5d0` mı; önce PRB7–PRB8, sonra PRB1–PRB6 salt-okur koşusu onayı; kök diyaloğunda ya da başka yöneticide durulacağı. `adb devices` koşulmaz (başka cihazın serisi basılmasın).

**Ek notlar:** `README.md:152` yeni betiği listelemez; `Faz10.1` yazma yollarında değil, dokunulmaz (`REV-6` değerlendirir). `smoke.sh`'in modülsüz HyperOS 4'te `sensor.*` ve `hal.*` alanlarını boş girdiyle okuması bilinir (Ek A D4; PROJECT_LOG `:99`); `Faz10.1` braket kullanmaz. Kök diyaloğu öngörülmez: `W3P02`'de `su` diyalogsuz çalıştı [ÇIKARIM: izin kalıcı].

### 9.4 Pencere 6 keşif envanteri (`6 · O0`, 2026-11-24, ağaç `f7d32f8`)

`6 · O1`'in girdisi. Salt okur: notlar, ledger `:111`–`:115`, Index sırası, `Faz10.2`–`Faz10.4` kabul ve cihaz adımları. Alt plan, Index, Audit ve `Main-Planing.md` yazılmadı. Satır numaraları `f7d32f8` ağacına aittir. Kimlikler `W6OPN`, `W6F01`–`W6F16`.

| Kimlik | Konu | Olgu | Kaynak ve tarih |
|---|---|---|---|
| W6OPN | Açılış | Dal `integrate/impl-96`, ağaç temiz, 103 commit. Uç `Window 5 O5: final review and closing for Faz10.1`. Etiket yok. 359 dosya. İlk `pending` `6+` idi. | git; 2026-11-23T21:31Z |
| W6F01 | Yayın (a) | `origin/main` = `main` = `77b5ded`. `origin/main..HEAD` = 9. `ls-remote` üç ref = `77b5ded`. FF ve push yok. Dört depo HTTP 200 (21:31:47Z–21:31:51Z). Görünürlük aynı: iki özel, iki açık (21:34:30Z–21:34:32Z). Silme yok. | git, `gh api`; 2026-11-23 |
| W6F02 | Snapshot | `Main-Planing.md` `6790b6ae…`, 406 satır, 77.019 B, CRLF. Ledger 663 satır, hepsi CRLF. Audit 635 satır, LF, 102.396 B. Ontology 455, LF, NUL 2. Comprehension 180, LF. IMPL96 `1ac46226…` ve `dbbf5b4f…`. `Faz10.1` probe `bbf29b22…`, 81 satır. | betik; 2026-11-23 |
| W6F03 | Taban | `step1`, `step2`, `step3-preflight` `--strict` çıkış 0. `all` çıkış 0, yalnız `P2:6,P3:49`; P0 0, P1 0; 47/47/10. `step3` 0, `--strict` 1. `step4 --strict` 1, `READY`. V3 PASS, `407fb9be…`. Kimlik PASS (`value_lines=6`, `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=32`). | V, Ek A.5; 21:35:22Z–21:35:29Z |
| W6F04 | Birleşim | Yanıt hayır: yalnız `O0`. `O1` başlamadı. Adb yok. | açılış talimatı; 2026-11-24 |
| W6F05 | Audit farkı | §12 kuyruk `READY`, baş `Faz10.1`, `:111` metni `planned`. Ledger `:111` `verified`, `IMPL-97`. Bilinen fark. Audit yazılmadı. | `Audit:469`, `:477`; `Ledger:111` |
| W6F06 | Ledger `:112`–`:115` | Dördü `planned`, Run ID `-`, Updated At 2026-11-16. 2026-11-23 ekleri: 12. denetim beklemesi bayat; not yolu yazıldı. `:115` 10.2–10.4 çıkışını bekler. | `Ledger:112-115` |
| W6F07 | Notlar | Dokuz H2 başlık sözleşmedeki sırada. Karşılaştırma 26 madde: 18 uyum, 8 fark. Farklar: 41150 / `v4.3.0-r2`, `su` ve `ksud` aynı sürüm, etkinlik `jeksggvxarxActivity`, `data/app` 16, iki kamera süreci. | notlar `:1-9`, `:93-122` |
| W6F08 | F10.2-01 | UVC çalışıyor, ext çalışmıyor, iki dosya `vendor_file`. Üçü de 2026-11-15 ile aynı, bu yüzden F10.2-01 durmaz. HAL 27305440 B, sensör 1062250 B. | notlar `:50-90`, `:117-121`; `Faz10.2:75-78` |
| W6F09 | `setmode.sh` | Betik hâlâ ext'i durdurup başlatıyor. UVC ve `virtual_camera` adları yok. İstemci önce durur, HAL önce başlar. Değişiklik `Faz10.2`'nin işi. | notlar `:69-78` |
| W6F10 | F10.4-01 | Alt plan, yönetici `v4.3.0-r1` / 41140 değilse komut listesini durdurur. Ölçüm 41150 / `v4.3.0-r2`. Etkinlik sınıfı değişti; F10.4-05 sınıfı çalışma anında çözer. Metamodule dizini yok; soru açık. `O0` karar vermez. | `Faz10.4:90-92`, `:214`; notlar `:97-102`, `:129` |
| W6F11 | `Faz10.3` | Notlar AGC sahibi, etiket ve QS kutucuğu söylemez. F10.3-01 canlı üçlüyü W3P04 ile karşılaştırır; farkta durur. Hizmet adları ve kök kanalı notlarda var. | notlar `:31-37`, `:50-68`, `:130`; `Faz10.3:77-78` |
| W6F12 | Index sırası | `:165` "in any order", `:192` "side by side". 4e tek pencere ve `Faz10.4` telefon yarısını `F10.2-04` sonrasına bağlar. Karar 6 düzeltmeyi `O1`'e bırakır. Index yazılmadı. | `Index:165`, `:192`, `:287`; §9.2 karar 6 |
| W6F13 | `Faz10.2` cihaz | Kabul: değişmemiş v2.2, HAL kapalı çıkış, UVC başlar, ext başlamaz, `50mp` reddi, dokuz mod, mod başına iki video. Cihaz: iki kurulum, reboot, dokuz geçiş ve bir `50mp`; hepsi kullanıcıda. | `Faz10.2:100-116`, `:166` |
| W6F14 | `Faz10.3` cihaz | Kabul: yedek, doğrulanmış yazım ya da geri yükleme; resim boyutu, `sed -i` ve `.agc` yok. Cihaz: tek onay ve kullanıcının yeniden açması. Kurulum yok. §10'da tek pencere cümlesi yok (`-71`). | `Faz10.3:101-117`, `:163` |
| W6F15 | `Faz10.4` cihaz | Kabul: `50mp` yüzeyden gider, üç tile, aynı imza, uzun basış. Telefon yarısı `F10.2-04` sonrası. Dört host yazımı onayda yok (`-80`). Test paketi bütün ağaçtan derlenir (`-70`). | `Faz10.4:133-151`, `:206-214` |
| W6F16 | `O1` açıkları | (1) dilim 10.2–10.4, 10.5 en son. (2) karar 6, Index `:165` ve `:192`. (3) karar 7: `-69`, `-70`, `-78`, `-80`, `W5F22`. (4) 41140 duruşu. (5) F10.3-01 canlı üçlü. (6) oturumlar ve onay. (7) Audit yazılmaz. | W6F05–W6F15; §9.2 karar 1, 6, 7 |

### 9.5 Aşama ve görev planı (`6 · O1`, 2026-11-24)

**Onay:** kullanıcı, 2026-11-24 (form). Dört soru, dördünde de öneri. Onay plan metninin yazılması içindir. Uygulama, FF ve push bu onayda yoktur.

**`W6O1OPN` (açılış, 2026-11-24T07:15Z):** dal `integrate/impl-96`, ağaç temiz, 104 commit. Uç `Window 6 O0: discovery for the next Step 4 slices` (`--grep '^Window 6 O0:'` tek commit). Etiket yok. 359 izlenen dosya. §1'de `6 · O0` `done`, ilk `pending` `6 · O1` idi.

- **Yayın (a):** `origin/main` = `main` = `77b5ded`. `origin/main..HEAD` = 10. `ls-remote` üç ref = `77b5ded`.
- **Depolar:** HTTP 200. Görünürlük 07:15:32Z–07:15:35Z: `ishtar_cam_modes` ve `ishtar` özel; `android_local_manifests` ve `android_device_xiaomi_ishtar` açık. Silme yok.
- **Taban:** `step1`, `step2`, `step3-preflight` `--strict` çıkış 0. `all` çıkış 0, yalnız `P2:6,P3:49`; P0 0, P1 0; 47/47/10. `step3` 0, `--strict` 1. `step4 --strict` 1, `READY`. V3 PASS, sha256 `407fb9be…`. Kimlik PASS (`value_lines=6`, `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=32`).
- **Snapshot:** `Main-Planing.md` `6790b6ae…`. Ledger 663 satır, hepsi CRLF. Audit 635, LF. Ontology 455, LF, NUL 2. Comprehension 180, LF. İki IMPL96 özeti `1ac46226…` ve `dbbf5b4f…`. `Faz10.1` probe `bbf29b22…`.
- **Ledger:** `:111` `verified`, `IMPL-97`. `:112`–`:115` `planned`.
- **Girdi:** §9.4. Scout yok. Adb yok. Audit, Index, alt plan ve `Main-Planing.md` yazılmadı.

**Dilim:** `Faz10.2`, `Faz10.3` ve `Faz10.4`. `Faz10.5` bu dilimde yoktur. On üç aşama vardır. Her biri ayrı oturumdur. `O2a`+`O2b` yaklaşık 420k tutar. Birleşim yoktur.

**Koşu sırası:** `O2a` → `O2b` → `O3a` → `O3b` → `O3f` → `O3c` → `O3d` → `O3e` → `O3g` → `O3h` → `O4` → `O5`. `O3i` bu zincirin dışındadır ve `blocked` kalır. Harf sırası koşu sırası değildir: `O3f`, `O3c`'den önce koşar.

**Tahmin:** açılış yaklaşık 90k. Yazım turu yaklaşık 12k. Yürütme turu yaklaşık 10k. `O3h` yaklaşık 230k. Kaynak düzenlemesi 200k'yı geçerse APK derlemesi §0 adım 7 ile bölünür.

| Aşama | Kapsam | Görev | Kapı | Tahmin | Önkoşul |
|---|---|---|---|---|---|
| `6 · O2a` | Ortak kurallar ve `Faz10.2` kontratı | `CT6a` | Taban. Telefon yok | ≈ 210k | `6 · O1` |
| `6 · O2b` | `Faz10.3` ve `Faz10.4` kontratı | `CT6b` | Taban. Telefon yok | ≈ 210k | `6 · O2a` |
| `6 · O3a` | Index `:165` ve `:192` | `IDX6` | İki satır. Audit yok | ≈ 140k | `6 · O2b` |
| `6 · O3b` | `setmode.sh`, F10.2-05 ve F10.2-06 | `H2` | F10.2-01 durmaz (`W6F08`) | ≈ 170k | `6 · O3a` |
| `6 · O3f` | AGC betiği, fixture, iki belge | `H3` | Modül ağacı durur | ≈ 210k | `6 · O3b` |
| `6 · O3c` | Değişmemiş v2.2 braketi | `DEV2A` | `VAL-102-MANUAL` | ≈ 170k | `6 · O3f` |
| `6 · O3d` | Zip kapısı, kurulum, beş mod | `DEV2B` | `-70`. Pencere açık kalır | ≈ 190k | `6 · O3c` |
| `6 · O3e` | Dört mod, `50mp`, reboot, diff | `DEV2C` | `-69`. Pencere kapanır | ≈ 190k | `6 · O3d` |
| `6 · O3g` | AGC canlı üçlü ve yazım | `DEV3` | F10.3-01 farkta durur | ≈ 170k | `6 · O3e` |
| `6 · O3h` | Fayans ve WebUI kaynakları | `H4` | Zip md5 kayıtlı. Telefon yok | ≈ 230k | `6 · O3g` |
| `6 · O3i` | `Faz10.4` telefon yarısı | `DEV4` | 41140 kapısı | ≈ 210k | Kapı açık ve `F10.2-04` |
| `6 · O4` | Ledger ve geçitler | `LDG6`, `GATE6` | Biten dilimler | ≈ 190k | `6 · O3h` |
| `6 · O5` | İnceleme, kapanış, yayın | `REV-7`, `SEC-F`, `C6` | FF ve push ayrı onay | ≈ 210k | `6 · O4` |

**Görevler.** Alt ajan doğrulayıcı, test, format ve adb çalıştırmaz. Dönüş bloğu §3'tedir. Cihazda adb yalnız orkestratördedir.

| Kimlik | Aşama | Ajan | İş | Yazma yetkisi | Bağımlı |
|---|---|---|---|---|---|
| `CT6a` | `O2a` | orkestratör | Aşağıdaki ortak kurallar ve `Faz10.2` VAL. `H2` için İngilizce görev metni | bu dosya, Ek | `6 · O1` |
| `CT6b` | `O2b` | orkestratör | `Faz10.3` ve `Faz10.4` VAL. `H3` ve `H4` görev metinleri | bu dosya, Ek | `CT6a` |
| `IDX6` | `O3a` | orkestratör | `:165` ve `:192` iki satır. 4e ile aynı iki koşul | Index | `CT6b` |
| `H2` | `O3b` | `task`, sonra `reviewer` | F10.2-05 ve F10.2-06 | `ishtar-cam-modes/setmode.sh` | `IDX6` |
| `H3` | `O3f` | `task`, sonra `reviewer` | F10.3-02..06. Fixture hostta | betik ve iki belge | `H2` |
| `DEV2A` | `O3c` | orkestratör | F10.2-02, -03, -04. Kullanıcı kurar ve reboot eder | `snapshots/` | `H3` |
| `DEV2B` | `O3d` | orkestratör | Zip kapısı, kurulum, `stock` `ln2` `ln4` `ln2s` `ln4s` | `snapshots/` | `DEV2A` |
| `DEV2C` | `O3e` | orkestratör | `ln2f` `ln4f` `dcgA` `dcgB`, bir `50mp`, reboot, diff | `snapshots/` | `DEV2B` |
| `DEV3` | `O3g` | orkestratör | F10.3-01, yazım ya da geri yükleme, relaunch | `snapshots/` | `DEV2C` |
| `H4` | `O3h` | `task`, sonra `reviewer` | F10.4-02..09 ve F10.4-13. Telefon yok | alt planın kağıt yolları | `DEV3` |
| `DEV4` | `O3i` | orkestratör | F10.4-10'dan sonrası. Kapı açılmadan başlamaz | `snapshots/` ve notlar | kapı |
| `LDG6` | `O4` | orkestratör | Biten dilimin ledger satırı. `:111` ve `:115` durur | ledger §4 ve §5 | `H4` |
| `GATE6` | `O4`, `O5` | orkestratör | §3 geçitleri | — | `LDG6` |
| `REV-7`, `SEC-F` | `O5` | `reviewer`, `security-reviewer` | Pencere 6 diff'i | yalnız taslak | `6 · O4` |
| `FIX6`, `C6`, `DEL6` | `O5` | orkestratör | Düzeltme, kapanış, depo ölçümü. FF ve push ayrı onay | — | `REV-7`, `SEC-F` |

**Karar 6 (form, öneri):** `6 · O3a` yalnız Index `:165` ve `:192` satırını değiştirir. Eklenen koşul 4e ile aynıdır: aynı anda tek cihaz penceresi; `Faz10.4` telefon yarısı `F10.2-04` kaydından sonra. Destek eylemi (1) bu dilime girmez. Destek eylemi (2) sonraki Step 1'e kalır. Audit, alt plan ve `Main-Planing.md` yazılmaz.

**Karar 7 (form, öneri):** beş kural kontratta durur. `CT6a` onları ölçümden önce yazar. Alt plan metni bu yüzden değişmez.

1. **`-69`.** Bir modda 1080p60 ya da 4K60 düşerse o mod tarihli bir HyperOS 4 sınırı olarak yazılır. `Faz10.2` bu yüzden durmaz. Dilim bu yüzden düşmez. `Faz10.4` sayfa metni, video sonucunu ölçümden önce söylemez.
2. **`-70` ve `W5F22`.** `Faz10.2` test paketi, modül ağacının yayımlanmış v2.2'ye farkı yalnız `setmode.sh` iken kurulur. `tile-app.apk` md5'si v2.2 kopyasıyla aynı olur. Ölçüm o anda alınır. `Faz10.4` ağaç düzenlemesi, bu zip'in md5'i yazıldıktan sonra başlar. Çıkış `%TEMP%` altındadır. `dist/` ve `docs/release-manifest.md` durur.
3. **`-78`.** Değişmemiş v2.2 kurulu iken fayansa basılmaz ve karo uygulamasına kök izni verilmez. İlk açılış dört fayans ekleyebilir. Bu ekleme kaydedilir. Eylem düğmesi ve WebUI o pencerede kullanılmaz.
4. **`-80`.** `Faz10.4` telefon yarısının onayı dört host yazımını adıyla sayar: QS yedeğinin `/data/local/tmp` altına yönlendirilmesi, test zip'inin `adb push`'u, koşullu `settings` geri yazımı, kapanıştaki `rm` temizliği. Onaysız hiçbiri koşmaz. Kapı kapalıyken bu yazımlar da beklemede kalır.
5. Kurallar kontratın parçasıdır. Bu pencere alt plan dosyasına bu beş kuralı işlemez.

**41140 kapısı (form, öneri):** telefon yarısı alt planın kapısında durur. Kod başka yöneticiye uydurulmaz. Ölçüm 41150 / `v4.3.0-r2` kayıttır. `H4` kağıt işi sürebilir. F10.4-05 çalışma anında sınıfı çözer. Doğrudan `WebUIActivity` yedeği, bir açılış ölçülmeden yazılmaz. Bilinmeyen bileşende çıkış 1 kolu durur. `6 · O3i` kullanıcı kapıyı açmadan başlamaz. `:114` o zamana kadar `planned` kalır. `O4` ve `O5` biten dilimleri kapatır. `Faz10.4`'ü bu yüzden `verified` saymazlar.

**F10.2-01:** `W6F08` duruşu karşılamaz. UVC çalışıyor, ext çalışmıyor, iki dosya `vendor_file`. Üçü de 2026-11-15 ile aynı. `O3b` bunu yazar ve telefonu yeniden ölçmez.

**F10.3-01:** canlı sahip, etiket ve kip `6 · O3g` başında okunur. Sahip ya da etiket W3P04'ten farklıysa oturum durur. `chown` ve `chcon` yoktur. Üçlü uydurulmaz. Bu, alt planın kendi duruşudur.

**Cihaz pencereleri:** aynı anda biri açıktır. `O3c` kendi penceresini açar ve kapatır. `O3d` ile `O3e` tek penceredir. `pre-edit` anından `post-reboot` anına kadar başka plan telefonu açmaz. `O3g` ancak `O3e` kapanınca başlar. `O3i` ancak kapı açıksa, `F10.2-04` kayıtlıysa ve pencere boşsa başlar.

**`H2` sınırı:** yalnız `setmode.sh`. İstemci sağlayıcılardan önce durur. Sağlayıcılar istemciden önce başlar. Başlatılanlar `vendor.camera-provider` ve `vendor.camera-provider-2-7-ext-uvc` olur. Ext başlatılmaz. `50mp` ret kolu mod dosyasından önce çıkar. `halpatch.sh` ve HAL md5 sabitleri durur.

**`H3` yolları:** `scripts/agc-trap-clean.sh`, `docs/phase3-preconditions.md`, `docs/agc-12mp-configuration.md`. `sed -i` yoktur. `.agc` içe aktarma yoktur. Resim boyutu ve pin girişi yazılmaz. Modül ağacına dokunulmaz.

**Zip:** `py -3 scripts/build-release.py` yalnız `--out` ve `--manifest` ile, ikisi de depo dışında. Bayraksız koşu yoktur. `O3d` bu kurulumu ilk iş olarak yapar. O anda ağaçta `Faz10.4` düzenlemesi yoktur.

**Sıcak nokta:** `O4` biten dilimi yazar. `Faz10.2` kabulü tutarsa `:112` ve `IMPL-98`. `Faz10.3` kabulü tutarsa `:113` ve `IMPL-99`. Telefon yarısı bitmezse `:114` `planned` kalır ve `IMPL-100` yazılmaz. `:111` ve `:115` durur. Ontology bu dilimde F10.2-05 için yeniden yazılmaz. Alt plan, yeniden başlatma sırasını betikte arar.

**Kontrat onay kapısı değildir.** `4 · O2` ve `5 · O2` emsali. `O2a` ve `O2b` yeni plan onayı sormaz. Cihaz kurulumu, reboot, deklanşör, video, AGC yazımı ve `Faz10.4` telefon yarısı kendi oturumunda sorulur.

**Kapanış başlıkları:**

- `Window 6 O2a: contract for Faz10.2`
- `Window 6 O2b: contract for Faz10.3 and Faz10.4`
- `Window 6 O3a: Index order for the device window`
- `Window 6 O3b: setmode retarget for Faz10.2`
- `Window 6 O3f: host cleanup script for Faz10.3`
- `Window 6 O3c: unchanged v2.2 bracket for Faz10.2`
- `Window 6 O3d: edited package and first modes for Faz10.2`
- `Window 6 O3e: remaining modes for Faz10.2`
- `Window 6 O3g: AGC cleanup bracket for Faz10.3`
- `Window 6 O3h: tile and WebUI sources for Faz10.4`
- `Window 6 O3i: phone half for Faz10.4`
- `Window 6 O4: hot spots and gates for the finished slices`
- `Window 6 O5: final review and closing for Window 6`

FF ve push yalnız `6 · O5`'te, `C6`'dan sonra, ayrı onayladır.

### 9.6 Kontrat (`6 · O2a`, 2026-11-24)

`CT6a`'nın çıktısı. `6 · O3a`–`6 · O3e` bu bölümü uygular. `H2` İngilizce görev metnini Ek A.10'dan aynen alır. Kontrat onay kapısı değildir (`4 · O2` ve `5 · O2` emsali). Kontratı yalnız orkestratör değiştirir. Alt ajan ihtiyacı raporlar, dosyayı kendisi yazmaz. `CT6b` (`Faz10.3`, `Faz10.4`, `H3`, `H4`) bu bölümde yoktur. Alt plan metni değişmez. `setmode.sh` satır numaraları `6 · O1` ağacınındır (`3b0f39a`); bu commit o dosyayı değiştirmez.

**`W6O2aOPN` (açılış, 2026-11-24T07:45Z–07:48Z):** dal `integrate/impl-96`, ağaç temiz, 105 commit. Uç `Window 6 O1: plan for Faz10.2 through Faz10.4` (`--grep '^Window 6 O1:'`). Etiket yok. 359 izlenen dosya. §1'de `6 · O1` `done`, ilk `pending` `6 · O2a` idi. `6 · O3i` `blocked`. `6+` ilk `pending` değildi.

- **Yayın (a):** `origin/main` = `main` = `77b5ded`. `origin/main..HEAD` = 11. `ls-remote` üç ref = `77b5ded`. FF yok. Push yok.
- **Depolar:** `gh api -i` HTTP 200, 07:46:11Z–07:46:15Z. Görünürlük 07:45:44Z–07:45:47Z: `ishtar_cam_modes` ve `ishtar` özel; `android_local_manifests` ve `android_device_xiaomi_ishtar` açık. Silme yok.
- **Taban (07:47:58Z–07:48:08Z):** `step1`, `step2`, `step3-preflight` `--strict` çıkış 0. `all` çıkış 0, yalnız `P2:6,P3:49`; P0 0, P1 0; 47/47/10. `step3` 0, `--strict` 1, yalnız `strict_warning`. `step4 --strict` 1, `READY`. V3 PASS, sha256 `407fb9be…`. Kimlik PASS (`value_lines=6`, `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=32`).
- **Snapshot:** `Main-Planing.md` `6790b6ae…`. İki IMPL96 özeti `1ac46226…` ve `dbbf5b4f…`. Ledger 663 satır, hepsi CRLF. `:112` durum hücresi `planned`. Satır yazılmadı. Ontology 455, LF, NUL 2. Comprehension 180, LF.
- **Audit:** §12 kuyruk başı hâlâ `Faz10.1` ve `:111` için `planned` diyor. Ledger `:111` `verified`. Bilinen fark. Sapma değil. Audit yazılmadı.
- **Girdi:** §9.5 ve `Faz10.2` §7–§10. Adb yok. `adb devices` yok. Ortamda `ANDROID_SERIAL` aranmadı.

**Karar 7, beş kural.** Ölçümden önce yazılır. Bu oturum cihaz, video, zip ve fayans ölçmedi. Alt plan dosyasına işlenmez.

1. **`-69`.** Bir modda 1080p60 ya da 4K60 düşerse o mod, tarihli bir HyperOS 4 sınırı olarak yazılır. `Faz10.2` bu yüzden durmaz. Dilim bu yüzden düşmez. `Faz10.4` sayfa metni, video sonucunu o not yazılmadan söylemez.
2. **`-70` ve `W5F22`.** `Faz10.2` test paketi, modül ağacının yayımlanmış v2.2'ye farkı yalnız `setmode.sh` iken kurulur. `tile-app.apk` md5'si v2.2 kopyasıyla aynı olur. Ölçüm o anda alınır ve PROJECT_LOG §11'e yazılır. `Faz10.4` ağaç düzenlemesi ancak bu cümleden sonra başlar. Çıkış `%TEMP%` altındadır. `dist/` ve `docs/release-manifest.md` durur.
3. **`-78`.** Değişmemiş v2.2 kurulu iken fayansa basılmaz ve karo uygulamasına kök izni verilmez. İlk açılış dört fayans ekleyebilir. Bu ekleme kaydedilir. Eylem düğmesi ve WebUI o pencerede kullanılmaz.
4. **`-80`.** `Faz10.4` telefon yarısının onayı dört host yazımını adıyla sayar: QS yedeğinin `/data/local/tmp` altına yönlendirilmesi, test zip'inin `adb push`'u, koşullu `settings` geri yazımı, kapanıştaki `rm` temizliği. Onaysız hiçbiri koşmaz. Kapı kapalıyken bu yazımlar da bekler.
5. Kurallar kontratın parçasıdır. Bu pencere alt plan dosyasına bu beş kuralı işlemez.

**Karar 6.** `6 · O3a` yalnız Index `:165` ve `:192` satırını değiştirir. 4e (`Index:287`) ile aynı iki koşul eklenir: aynı anda tek cihaz penceresi; `Faz10.4` telefon yarısı `F10.2-04` kaydından sonra.

`:165`'te "in any order" kalır ve bu iki koşul aynı cümleye eklenir. `:192`'de "side by side" kalkar; yerine aynı iki koşul yazılır. Başka Index satırı değişmez. Destek eylemi (1), Faz 10 alt plan sözcük düzeltmesi, bu dilime girmez. Destek eylemi (3)'ün `:165` ve `:192` dışındaki maddeleri (`-63`, `-64`, `-92`, `-93`, `-101`, `-102`, `-106`) bu dilime girmez. Destek eylemi (2) sonraki Step 1'e kalır. Audit, alt plan ve `Main-Planing.md` yazılmaz.

**41140 kapısı.** Telefon yarısı alt planın kapısında durur. Kod başka yöneticiye uydurulmaz. Ölçüm 41150 / `v4.3.0-r2` kayıttır. `H4` kağıt işi sürebilir. F10.4-05 çalışma anında sınıfı çözer. Doğrudan `WebUIActivity` yedeği, bir açılış ölçülmeden yazılmaz. Bilinmeyen bileşende çıkış 1 kolu durur. `6 · O3i` kullanıcı kapıyı açmadan başlamaz. `:114` o zamana kadar `planned` kalır. `O4` ve `O5` biten dilimleri kapatır. Telefon yarısı bitmeden `Faz10.4`'ü `verified` saymazlar. Bu oturum kapıyı açmaz.

**Cihaz pencereleri.** Aynı anda biri açıktır. `O3c` kendi penceresini açar ve kapatır. `O3d` ile `O3e` tek penceredir: `pre-edit` anından `post-reboot` anına kadar başka plan telefonu açmaz. `O3g` ancak `O3e` kapanınca başlar. `O3i` ancak kapı açıksa, `F10.2-04` kayıtlıysa ve pencere boşsa başlar. `O3f`, harfi geç olsa da `O3c`'den önce koşar. `O3f` telefon açmaz. Adb yalnız orkestratördedir: `platform-tools/adb.exe -s dc27e5d0`. `adb devices` yok. Alt ajan adb, doğrulayıcı, test ve format çalıştırmaz.

**F10.2-01.** `W6F08` duruşu karşılamaz. UVC çalışıyor, ext çalışmıyor, iki dosya `vendor_file`. Üçü de 2026-11-15 ile aynı. `O3b` bunu PROJECT_LOG §11'e bir cümle yazar ve telefonu yeniden ölçmez. `Faz10.1` kaydı bu üçlüden ayrılırsa oturum durur. Üçüncü bir hizmet listesi uydurulmaz.

**`H2` sınırı** (`O3b`; ayrıntı Ek A.10). Yalnız `ishtar-cam-modes/setmode.sh`. İstemci sağlayıcılardan önce durur. Sağlayıcılar istemciden önce başlar. Başlatılanlar `vendor.camera-provider` ve `vendor.camera-provider-2-7-ext-uvc` olur. Ext durdurulabilir, başlatılmaz. `50mp` ret kolu mod dosyasından (`setmode.sh:204`) önce çıkar. `halpatch.sh` ve iki HAL md5 sabiti durur. HyperOS sağlama toplamı bu sabitlere yazılmaz.

**Zip** (`O3d`'nin ilk işi). Ağaç kural 2'yi tutuyorsa, Git Bash'te, depo kökünden: `py -3 scripts/build-release.py --out "$TEMP/ishtar-cam-modes-v2.2-faz102.zip" --manifest "$TEMP/ishtar-cam-modes-v2.2-faz102.md"`. İki yol da depo dışındadır. Bayraksız koşu yoktur. `git status` yeni dosya göstermez. O anda ağaçta `Faz10.4` düzenlemesi yoktur.

**VAL komutları.** Kök `Faz10.2` §9'dur. Bu oturum hiçbiri koşmaz. Smoke Git Bash'tedir: `ANDROID_SERIAL=dc27e5d0 MSYS_NO_PATHCONV=1 scripts/smoke.sh -o AD`. Betik `.txt` ekler (`smoke.sh:284`). `AD` `snapshots/` ve `.txt` taşımaz. Karşılaştırma yalnız `BEGIN COMPARABLE` ile `END COMPARABLE` arasındadır. Eski snapshot bayt-aynı kalır.

| VAL | Oturum | Koşu |
|---|---|---|
| `VAL-SMOKE` | `O3c`, `O3d`, `O3e` | Dört ad: `pre-v22`, `post-v22`, `pre-edit`, `post-reboot`. Başlıkta seri `dc27e5d0`. |
| `VAL-101-IDENTITY` | her yeni snapshot | `py -3 scripts/hyperos4-probe.py --scan-file` o dosyada. İsabet commit'i durdurur. Yerinde maske yok. |
| `VAL-102-GUARD` | `O3c` | `dist/ishtar-cam-modes-v2.2.zip` md5'si Ek A.2 `REL` (`e95789572311cc95266d3ab4045cdcba`). Sensör bağlar. `DURDU(HAL)` `post-fs-data.sh:101-107`. HAL bağ yok (`:127`). |
| `VAL-102-BRACKET` | `O3c`–`O3e` | Yalnız dört yeni dosya. `post-v22` içinde `mode.file` `stock`. |
| `VAL-102-SVC` | `O3e` | Bir sensör geçişinden sonra iki `getprop`. UVC `running`. Ext `running` değil. `wait_svc` duruşu kanıt değildir (`setmode.sh:110-124`). |
| `VAL-102-REFUSE` | `O3e` | Bir `50mp`. Çıkış sıfır değil. Mod dosyası bayt-aynı. Yığın yeniden başlamaz. |
| `VAL-102-MODES` | `O3d`, `O3e` | Canlı `setmode.sh` md5'si düzenlenen host dosyasıyla aynı, ilk geçişten önce. Dokuz sensör modu. İkinci reboot önceki modu tutar. |
| `VAL-102-MANUAL` | `O3c`–`O3e` | Kullanıcı iki kurulumu, reboot'ları, deklanşörü ve videoyu yapar. Her geçiş ayrı onay. Orkestratör gönderir. |

`VAL-102-SVC` iki okumadır: `platform-tools/adb.exe -s dc27e5d0 shell getprop init.svc.vendor.camera-provider-2-7-ext-uvc` ve aynı komutun `init.svc.vendor.camera-provider-2-7-ext` hali.

**Geçiş komutu** (orkestratör, onaydan sonra, alt ajan değil): `platform-tools/adb.exe -s dc27e5d0 shell su -c 'sh /data/adb/modules/ishtar_cam_modes/setmode.sh <mode>'`. Eylem düğmesi yok. `O3d` beş moddur: `stock`, `ln2`, `ln4`, `ln2s`, `ln4s`. `O3e` dörttür: `ln2f`, `ln4f`, `dcgA`, `dcgB`, sonra bir `50mp`. Her sensör geçişinde kullanıcı kamerayı açar ve 1080p60 ile 4K60 kaydeder. Kayıt modu adıyla yazılır. Düşen kayıt kural 1'dir, duruş değildir.

**Duruşlar.** Sensör koruması tutmazsa alt plan durur. HAL koruması kapalı çıkmazsa alt plan durur. `HAL_STOCK_MD5` bu yüzden değiştirilmez. Değişmemiş v2.2 sırasında bir geçiş olursa `init.svc.vendor.camera-provider-2-7-ext` yazılır ve kullanıcı reboot eder. `O3c` penceresinde geçiş yoktur.

**Ortak kurallar.** Tercih anahtarı yazılmaz. Değer kopyalanacaksa `[value withheld]`. Depoya `camera.qcom.so`, `*.apk`, `*.zip`, `*.keystore`, `blobs/*.bin` girmez. İkinci `DEC-33` yazılmaz. Geniş RAW tablosu daralmaz. `50mp` ile DCG/LN dışlaması kalkmaz. Komutlar `py -3` iledir. Ledger CRLF. Bu dosya, PROJECT_LOG ve `NEXT_PROMPT.md` LF. Kapanışta Ek A.5. Yeni snapshot commit'ten önce `VAL-101-IDENTITY`.

### 9.7 Kontrat (`6 · O2b`, 2026-11-24)

`CT6b`'nin çıktısı. `6 · O3f` ve `6 · O3g` `Faz10.3` yarısını, `6 · O3h` kağıt `Faz10.4` yarısını uygular. `6 · O3i` kapı açılmadan başlamaz. `H3` İngilizce görev metnini Ek A.11'den, `H4` Ek A.12'den aynen alır. §9.6'daki beş kural, karar 6, 41140 kapısı ve cihaz penceresi durur; bu bölüm onları yeniden yazmaz. `Faz10.2` kontratı (§9.6, Ek A.10) bu oturumda değişmedi. Alt plan metni değişmez. Index değişmez. Bu oturum VAL komutlarının hiçbirini koşmaz.

**`W6O2bOPN` (açılış, 2026-11-24T08:08Z–08:11Z):** dal `integrate/impl-96`, ağaç temiz, 106 commit. Uç `Window 6 O2a: contract for Faz10.2` (`--grep '^Window 6 O2a:'`). Etiket yok. 359 izlenen dosya. §1'de `6 · O2a` `done`, ilk `pending` `6 · O2b` idi. `6 · O3i` `blocked`. `6+` ilk `pending` değildi.

- **Yayın (a):** `origin/main` = `main` = `77b5ded`. `origin/main..HEAD` = 12. `ls-remote` üç ref = `77b5ded`. FF yok. Push yok.
- **Depolar:** `gh api -i` HTTP 200. `ishtar_cam_modes` 08:08:53Z, `ishtar` 08:08:54Z, ikisi özel. `android_device_xiaomi_ishtar` 08:08:56Z, açık. `android_local_manifests` 08:10:52Z, açık. Silme yok.
- **Taban:** `step1`, `step2`, `step3-preflight` `--strict` çıkış 0. `all` çıkış 0, yalnız `P2:6,P3:49`; P0 0, P1 0; 47/47/10. `step3` 0, `--strict` 1, yalnız `strict_warning`. `step4 --strict` 1, `READY`. V3 PASS, sha256 `407fb9be…`. Kimlik PASS (`value_lines=6`, `NOT_REDACTED=0`, `LUHN15=0`, `prose_mentions=32`).
- **Snapshot:** `Main-Planing.md` `6790b6ae…`. İki IMPL96 özeti `1ac46226…` ve `dbbf5b4f…`. Ledger 663 satır, hepsi CRLF. `:113` ve `:114` durum hücresi `planned`. Satır yazılmadı. Ontology 455, LF, NUL 2. Comprehension 180, LF. Index 443, LF.
- **Audit:** açılmadı. `step4` `READY`. Bilinen bayat baş `Faz10.1` sapma değildir.
- **Girdi:** §9.5, §9.6 ve `Faz10.3` ile `Faz10.4` §7–§10. Adb yok. `adb devices` yok. Ortamda `ANDROID_SERIAL` aranmadı.

**`H3` sınırı** (`O3f`; ayrıntı Ek A.11). Yazılan yollar yalnız `scripts/agc-trap-clean.sh`, `docs/phase3-preconditions.md` ve `docs/agc-12mp-configuration.md`. `sed -i` yoktur. `.agc` içe aktarma yoktur. Resim boyutu ve pin girişi yazılmaz. Modül ağacı durur. İş F10.3-02..06'dır. F10.3-01, F10.3-07 ve F10.3-08 `O3g`'dedir. Telefon yok.

**`H4` sınırı** (`O3h`; ayrıntı Ek A.12). İş F10.4-02..09 ve F10.4-13'tür. F10.4-01 ile F10.4-10'dan sonrası `O3i`'dedir ve kapı kapalıyken koşmaz. `H4`, `O3d` `Faz10.2` test zip'inin md5'sini PROJECT_LOG §11'e yazmadan başlamaz. Bu oturum o zip'i derlemez. `O3h` de onu yeniden derlemez. Index bu oturumda değişmez. Telefon yok.

**Sıra, ajan.** Alt ajan doğrulayıcı, test, derleme, format ve adb çalıştırmaz. `O3f`: görev üç dosyayı yazar, orkestratör `--fixture` koşar, reviewer farkı okur. `O3h`: görev kağıt yolları yazar, reviewer farkı okur, açık P0 ya da P1 yoksa orkestratör F10.4-09 derlemesini koşar. İkisi de telefon açmaz.

**`Faz10.3` VAL.** Kök alt plan §9'dur. Smoke Git Bash'tedir: `ANDROID_SERIAL=dc27e5d0 MSYS_NO_PATHCONV=1 scripts/smoke.sh -o AD`. Betik `.txt` ekler. `AD` `snapshots/` ve `.txt` taşımaz. Karşılaştırma yalnız `BEGIN COMPARABLE` ile `END COMPARABLE` arasındadır. Eski snapshot bayt-aynı kalır. Yeni snapshot commit'ten önce `py -3 scripts/hyperos4-probe.py --scan-file` o dosyada. İsabet commit'i durdurur. Yerinde maske yok.

| VAL | Oturum | Koşu |
|---|---|---|
| `VAL-103-GUARDS` | `O3f` | `bash scripts/agc-trap-clean.sh --fixture`. Adb yok. Dört red, bir kısa yazım geri yüklemesi, bir izinli tuzak satırı. |
| `VAL-103-NOWRITE` | `O3f` | Betik metni: `sed -i` yok, `.agc` yok, üç pin anahtarına yazım yok, kamera hizmeti durmaz ve başlamaz. |
| `VAL-103-DOCS` | `O3f` | İki belgenin geri okuması. AOSPA yolu tarihli kalır. HyperOS 4 yolu yeni betiktir. |
| `VAL-103-SERIAL` | `O3g` | `get-serialno` `dc27e5d0` basmadan başka adb yok. |
| `VAL-103-OWNER` | `O3g` | F10.3-01. Sahip ya da etiket W3P04'ten farklıysa duruş. `chown` ve `chcon` yok. |
| `VAL-103-AUDIT` | `O3g` | Smoke alanları `prefs.trap.armed`, `prefs.trap.count`, `prefs.trap.keys`. Değer belgelere kopyalanmaz. |
| `VAL-103-BACKUP` | `O3g` | İki yedek canlı md5 ve uzunlukla aynı. İkinci durdurmadan sonra kayma yok. Süzülmüş kopyanın md5'si eşleşir. |
| `VAL-103-VERIFY` | `O3g` | Yazımdan sonra md5 ve uzunluk. Geri yüklemede md5, uzunluk, sahip, etiket ve kip. |
| `VAL-103-STOPPED` | `O3g` | `pidof org.codeaurora.snapcam` yedekte, yazımda ve doğrulamada boş. |
| `VAL-103-BRACKET` | `O3g` | `pre-clean`, `post-clean`, `post-relaunch`. |
| `VAL-103-MANUAL` | `O3g` | Kullanıcı yazımı ve otomatik geri yüklemeyi onaylar, diyaloğu görür, AGC'yi başlatıcıdan açar. |
| `VAL-SMOKE` | `O3g` | Üç ad. Başlıkta seri `dc27e5d0`. |
| `VAL-101-IDENTITY` | her yeni snapshot | Yukarıdaki tarama. |
| `VAL-READONLY` | `O3g` | Smoke ek cihaz komutu eklemez. |

**F10.3-01** (orkestratör, `O3g`, onaydan sonra): `platform-tools/adb.exe -s dc27e5d0 shell su -c 'ls -ldZ /data/data/org.codeaurora.snapcam/shared_prefs; ls -lZ /data/data/org.codeaurora.snapcam/shared_prefs/org.codeaurora.snapcam_preferences.xml'`. Sahip `u0_a478` ve etiket `c222,c257,c512,c768` değilse oturum durur. Kip bu okumayla kaydedilir. `0660` dayatılmaz.

**Canlı betik** (`O3g`, `VAL-103-MANUAL` evet dedikten sonra). Sıra sabittir. `ANDROID_SERIAL` doluysa ve `dc27e5d0` değilse çıkış, adb yok. Sonra `platform-tools/adb.exe -s dc27e5d0 get-serialno` yalnız `dc27e5d0` basar. Ancak ondan sonra değişken yazılır. `am force-stop org.codeaurora.snapcam` ve `pidof` boş. Canlı dosya `/data/local/tmp/faz103-agc-backup.xml` altına kopyalanır ve host kopyası `$TEMP/faz103-agc/` altındadır, depo dışındadır. İkisi de canlı md5 ve uzunlukla aynıdır. Süzme hosttadır. Silinen satırlar yalnız `pref_raw_key` ve `pref_fix_resolution_key` ailesidir, tarihsel tek rakamlı sonek dahil. Sekiz baytlık pencere yoktur. Boş, büyük, tuzak dışı silme, resim boyutu değişimi ve bozuk `</map>` reddedilir. XML bildirimi, `<map>` ve kapanış satırı bayt-aynıdır. Geçen dosya itilir. Cihazdaki süzülmüş kopyanın md5'si host ile aynıdır. `cat` öncesi ikinci `force-stop`, `pidof` boş, canlı md5 ve uzunluk hâlâ yedekle aynıdır. Değilse yazım yok, geri yükleme yok. `cat` aynı inode'a yazar. Sonra canlı md5 ve uzunluk süzülmüş kopyayla, sahip, etiket ve kip F10.3-01 üçlüsüyle aynıdır. Uyuşmazlıkta yedek aynı inode'a döner. Kabul, beşi de tutunca olur. `/data/local/tmp` altındaki bu koşunun dosyaları yalnız doğrulanmış yazımdan ya da doğrulanmış geri yüklemeden sonra silinir. Geri yükleme doğrulanamazsa yedek durur, yolu kullanıcıya yazılır, durulur. `cameraserver` ve sağlayıcı durmaz, `setmode.sh` çağrılmaz, `monkey` yoktur.

**`Faz10.4` VAL.** Kağıt yarısı `O3h`. Telefon yarısı `O3i` ve bu tablonun canlı satırları kapı açılmadan koşmaz. `H4` görev metni doğrudan `WebUIActivity` yedeğini yazmaz. `*)` kolu `exit 1` kalır. `enableEdgeToEdge(true)` yazılır. Çağrının kalkması F10.4-11 ölçümünü bekler.

| VAL | Oturum | Koşu |
|---|---|---|
| `VAL-104-SURFACE` | `O3h` | Yedi kaynakta `50mp`, `50MP`, `FullResTile`, `com.rifsxd.ksunext` aranır. İstisna: `action.sh` içindeki `active` ve yorumu, bir `remove-tile` satırı. `FullResTile.java` yoktur. `WebUiActivity.java` Intent okumaz. |
| `VAL-104-BUILD` | `O3h` | `tile-app/build.sh` içinde yalın `python` yoktur. Bir Git Bash koşusu `classes.dex` satırını basar. |
| `VAL-104-APK` | `O3h` | aapt2 dökümü üç hizmet. Sertifika SHA-256 eskisiyle aynı. `git status` apk ya da anahtar dosyası göstermez. |
| `VAL-104-SYSAPP` | `O3h` kağıt, `O3i` okuma | Notta olgular ve çıkarımlar ayrı. `O3h` kurulum yapmaz ve telefonu okumaz. |
| `VAL-104-NOTES` | `O3h` kağıt, `O3i` telefon olguları | Parola, kimlik değeri, allowlist içeriği ve kutucuk dizisi yazılmaz. |
| `VAL-CONTENTS` | `O3h` | Geçici paket yeni `tile-app.apk` gösterir. `FullResTile.java` yoktur. |
| `VAL-104-PUSH` | `O3i` | Kapı. Host md5 ve uzunluk, bir yeniden itme, sonra duruş. |
| `VAL-104-LIVE` | `O3i` | Dört dosya ve kurulu APK yolu, alıntılı `md5sum`. |
| `VAL-104-REG` | `O3i` | Yalnız sayım ve durum sözcüğü. |
| `VAL-104-LAUNCH` | `O3i` | Salt okur işleyici, sonra üç kök açılış. Her biri ayrı onay. |
| `VAL-104-LONGPRESS` | `O3i` | Uzun basış ve çekmece. Kullanıcı yapar. |
| `VAL-104-SWITCH` | `O3i` | Kapı önce. Kapalıysa dokunuş yok. |
| `VAL-104-MANUAL` | `O3i` | Kurulum, reboot, açılışlar, kök izni, uzun basış ve kapı açıksa geçiş. |
| `VAL-SMOKE` | `O3i` | `pre-install`, `post-reboot`, `post-chain`, `closing`. |
| `VAL-101-IDENTITY` | her yeni snapshot ve not | Yukarıdaki tarama. Seri satırı `dc27e5d0`. |

**F10.4-09** (orkestratör, `O3h`, reviewer'da açık P0 ya da P1 yokken). Anahtar `ishtar-cam-modes/tile-app/debug.keystore` yoksa durulur. Yeni anahtar üretilmez. Parola yazılmaz. Önce mevcut izlenmeyen `tile-app.apk` için `apksigner verify --print-certs` ile sertifika SHA-256 kaydedilir. Sonra Git Bash'te `tile-app/build.sh`, depo dışındaki SDK köküyle. `classes.dex` satırı vardır. Yeni sertifika eskisiyle aynıdır. `out/ishtar-cam-tiles.apk`, izlenmeyen `ishtar-cam-modes/tile-app.apk` üzerine kopyalanır. Ardından, depo kökünden: `py -3 scripts/build-release.py --out "$TEMP/ishtar-cam-modes-faz104.zip" --manifest "$TEMP/ishtar-cam-modes-faz104.md"`. Bayraksız koşu yoktur. Zip md5'si ve paket içindeki `setmode.sh` ile `post-fs-data.sh` md5'si şununla yazılır: `py -3 -c "import hashlib,sys,zipfile; z=zipfile.ZipFile(sys.argv[1]); [print(n, hashlib.md5(z.read(n)).hexdigest()) for n in ('setmode.sh','post-fs-data.sh')]" "$TEMP/ishtar-cam-modes-faz104.zip"`. `git status` yeni apk, zip ya da anahtar göstermez. `dist/` ve `docs/release-manifest.md` durur. Sertifika özeti ve anahtar yolu notlara yazılabilir. Telefon olgusu yazılmaz.

**`VAL-104-SWITCH` kapısı** (`O3i`, kapı açıkken). Host kopyası `restart_camera` içinde `vendor.camera-provider` ve `vendor.camera-provider-2-7-ext-uvc` başlatır. `grep -nE 'vendor\.camera-provider-2-7-ext($|[^-])' ishtar-cam-modes/setmode.sh` her satırı durdurma ya da yorumdur. Sonra `platform-tools/adb.exe -s dc27e5d0 shell "su -c 'md5sum /data/adb/modules/ishtar_cam_modes/setmode.sh'"` host md5'siyle aynıdır. Biri tutmazsa kapı kapalıdır ve fayansa basılmaz.

**Kapı ve kurallar.** 41140 kapısı, karar 6, beş kural ve cihaz penceresi §9.6'dadır. Bu oturum kapıyı açmaz. `:113` ve `:114` `planned` kalır. `IMPL-99` ve `IMPL-100` yazılmaz. İkinci `DEC-33` yazılmaz. `setmode.sh` bu kontratta değişmez.

## 10. Kapsam dışı, bildirilen bulgular (dokunulmadı)

- Ledger'da IMPL-96 kapsamı dışındaki kaymalar (PROJECT_LOG §8 tablosundaki `Planner-docs/Planing-Ledger.md:` satırları: `:19`, `:51`, `:57-60`, `:66`, `:88-97`, `:106`, §5 biçim satırları, `:575`, `:582-583`, `:586`, `:633`) → koşu 21 ya da 12. denetim.
- `.gitignore`'da `camera.qcom.so` ya da `*.so` kuralı yok; değişmez 9 yalnız build-release A2 kontrolü ve disiplinle korunuyor. HyperOS 4 HAL'i analiz için kopyalanacaksa (K9) önce kural eklenmesi önerilir.
- `docs/patch-table-format.md:57`: 23,853,648 = `0x16BFA50`; dosyada `0x16BBBD0` yazıyor.
- `docs/recovery-runbook.md:68-70`: HyperOS 4 notu yok; temiz devre dışı bırakmadan sonra AOSPA HAL md5'ini bekliyor.
- Modül içindeki bayat yorumlar (`action.sh:7`, `:17`; `service.sh:8-12`; `tile-app/AndroidManifest.xml:5`, `:52-54`; `BaseTile.java:17`; `customize.sh:62`) ve tile-app `versionName 2.1` → v2.3.
- `smoke.sh`: `-s` seçeneği yok; birden çok cihaz bağlıyken `ANDROID_SERIAL` verilmezse alanlar boş kalır ve betik yine 0 ile çıkar [ÇIKARIM].
- `build-release.py --self-test` üç boş geçici dizin bırakıyor ve `debug.keystore`'u geçici olarak kopyalıyor.
- `docs/agc-12mp-configuration.md:380-381`: betiğin yalnız varlığı bildirdiğini söylüyor; oysa `prefs.trap.count` varlığı sayar ve yanına `armed`/`values` eklendi (smoke baseline `:148`, `:150-151`).
- Probe'da 8192x6144 ayrıca kullanımdan kalkmış `android.scaler.availableRawSizes` etiketinde de geçiyor; NEXT_PROMPT "yalnız vendor etiketleri" diyordu.
- Snapshot'ta "Open Camera" adı geçmiyor; `com.xiaomi.module.evaluation` 1.55'in Open Camera olduğu AOSPA dönemi kanıtına (`FIND-4.4-02`) dayanıyor.
- `PROJECT_LOG.md` §2.3, "(yamasız APK'da bu anahtar yok)" [ÇIKARIM: yanlış; anahtar yalnız prefs dosyasında yok] → Pencere 2, W5.
- AGC ve Open Camera'nın `lastUpdateTime` değeri 2026-09-20, ROM'un derleme tarihinden önce [ÇIKARIM: `/data` ROM değişiminden sağ çıktı ya da saat yanlıştı].
- **Pencere 1 keşfinde bulunan, W3/W4 tablolarında olmayan kaymalar (2026-11-13; dokunulmadı; satır numaraları C1 ağacına göre):** `README.md` :100 yamalı AGC'yi "Currently installed" diye anıyor (cihazda yamasız V9.6; D9); :124-127 2026-09-05 tuzak durumunu anlatıyor (bugün `prefs.trap.armed = 10`); :78-79 "None of these is in version control" diyor, ama :112-113'teki iki `.agc` dosyası izleniyor; :194 `ishtar-cam-modes/mode` ve `lang`'i dışlanmış sayıyor, ikisi de izleniyor; :42-43, :48 ve :65 A16 derlemesini canlı bir girdi gibi anlatıyor (`DEC-28`); :193 `dist/*.zip`'i kapsamıyor (E6).
- `UNTRACKED-BY-DESIGN.md` (satır numaraları C1 ağacına göre): :33 `agc-50mp-yama/` için 4 dosya diyor (2026-08-24 ölçümü; bugün kökte 15, `tools/`'ta 3; E4); :47 "Partial/failed clone…" yanlış log atfına dayanıyor (E11); :49 Faz 1.6'yı açık sayıyor (E1); :75 `hal-raw50-deneme.patch` boyutu güncel değil; `dist/` için satır yok (`*.zip` ile dışlanıyor).
- `docs/agc-12mp-configuration.md:375` APK'yı yamalı `ce65f862…`'ye sabitliyor (AOSPA); HyperOS 4'teki APK `fa4066eb…` (D9). `:378` "2 / 12" AOSPA dönemine ait.
- `PROJECT_LOG.md:823` izlenen dosya sayısını "344" diyor (Pencere 1 açılışında 350; G12) → Pencere 2, W5. `PROJECT_LOG.md:812` hatalı `-o` biçiminin sonucunu `snapshots/snapshots/…` diye anlatıyor; o dizin olmadığı için yönlendirme başarısız olur ve betik yine `stored:` yazar [ÇIKARIM: çalıştırılmadı].
- Snapshot adlarındaki saat tutarlı değil (E7); README :143 W3 ile düzelir. Başka belgelerdeki "UTC" iddiaları (PROJECT_LOG §6'nın andığı `Faz3.7:71`) koşu 21 ya da 12. denetimde ele alınır.
- **`O2`'de eklenen (2026-11-14; dokunulmadı):**
  - Bu bölümün ilk maddesindeki ledger atıfları ve Ek A.4 çapaları C1 öncesine göre numaralı. Güncel karşılıkları LSH ile; içerikle doğrulanmış örnekler: `:575` → `:578` (`DEC-04`), `:582-583` → `:585-586` (`DEC-11`, `DEC-12`), `:586` → `:589` (`DEC-14`), `:633` → `:642` (`FIND-2.3-03`). Ek A.4 Pencere 1'in kaydıdır, düzeltilmez.
  - Hetzner ifadesi `DEC-26`'dan (Scaleway; ledger §7 `:552`) beri bayat ve yedi yerde canlı: `Main-Planing.md` `:75`, `:211`, `:265`; Ontology değişmez 11 (`:429`); `Project-Comprehension.md` `:25`, `:51`; `docs/reverse-engineering-toolchain.md:220` (`AUDIT-FIX-57`; §7 soru 7). `Sub-Planing-Index.md:10` ve `Faz7.1` satır 5 tarihseldir (Audit `:380`).
- **`O3`'te eklenen (2026-11-14; SEC-A1–A3 ve REV-3 bulguları):**
  - **REV-3 P3 → koşu 21 (ledger):** `Planner-docs/Planing-Ledger.md` `:607` (`DEC-29`), `:609` (`DEC-31`), `:610` (`DEC-32`) ve kısmen `:608` (`DEC-30`, K6 yarısı): "Raised by" hücresi "The user, 2026-11-13" diyor. Ek A soruyu kimin açtığını söylemiyor; oturumun açtığı sorular için ledger geleneği "put to the user <tarih> by `IMPL-NN`" biçimidir (`DEC-23` `:600`, `DEC-25` `:603`). Karar, durum ya da ölçüm etkilenmiyor.
  - **REV-3 P2 → düzeltildi (karar 4):** `UNTRACKED-BY-DESIGN.md:36` Faz 1.1'deki izlenen dosya sayısını 84 diyordu; ledger `:66`, `:113` ve `git ls-tree` 86 veriyor (Ek A.6 `G12b`). Düzeltici task satırı bu aşamanın kapanış commit'inde düzeltti. §5.1'deki W4 `:36` hedefi ("84, Faz 1.1 rakamı olarak kalır") yanlıştı; §5.1 Pencere 1'in kaydıdır, düzeltilmez. `NEXT_PROMPT.md`'nin `2 · O3` kabulündeki "`UNTRACKED-BY-DESIGN.md` dokunulmamış" ifadesi karar 4 ile çelişiyordu; plan kazandı.
  - **SEC-A3 P3 → kabul, işlem yok:** `PROJECT_LOG.md`, `NEXT_PROMPT.md` ve bu dosyadaki yerel yollar (`gh.exe`, ClaudeQB eklentisi, `../ishtar-arsiv` aynaları, depo kökü) Windows kullanıcı adını içeriyor. Depo özel; aynı yollar push edilmiş ağaçta da var (ör. ledger `:178`, `:542`; `docs/reverse-engineering-toolchain.md:21`) ve komutların çalışması için gerekli. Kullanıcı isterse sonraki bir kapanışta `$LOCALAPPDATA` ya da `~` biçimine çevrilir.
  - **SEC-A3 gözlemi → koşu 21 ya da sonraki plan revizyonu:** Ek A.5 betiğindeki `D15` deseni yalnız bitişik 15 haneyi yakalar; boşluk ya da tireyle bölünmüş bir IMEI sayılmaz. Bu aralıkta öyle bir dizi yok (SEC-A1–A3'ün ayrı taraması 0).
  - **SEC-A1–A3 notları (bulgu değil):** `7fa0a51`, `03b0898` ve `775b321`'in commit mesajlarındaki `Co-Authored-By` trailer'ı hizmetin noreply adresini taşıyor; aynı trailer push edilmiş `587e3b5`'te de var. Probe, üçüncü taraf kernel'in herkese açık derleme dizgisini (`kullanıcı@makine` biçiminde) ve kurulu modül ve uygulama adlarını içeriyor; depo özel. `DEC-10`'daki debug imza varsayılanının değeri push aralığında geçmiyor.
  - **W5'in envanter dışı gözlemleri (dokunulmadı; REV-1, `O5` FIX ya da koşu 21 için; satır numaraları `2 · O3` kapanışındaki `PROJECT_LOG.md`'ye göre):** §2.1 `:46` satır sonundaki "(Ö13)" etiketi artık 2026-11-14 olgularını da kapsıyor; §3.1 `:292` "girdiler GitHub'da" depo silme yürütülünce bayatlar; §3.1 `:297` Faz 8 özeti `DEC-08`'in konusuzluğunu anmıyor; §3.3 `:417` yalın "§7" ledger §7'yi kastediyor (günlükte §7 belge haritasıdır); §5.1 `:669` "yalnızca statik; üçlü uyum bekliyor" ve `:670` "DEC-08 için öneri" (`DEC-28` ile konusuz); §5.2 `:679` AOSPA A15 bulgusu dönemi belirtilmeden şimdiki zamanla; §7 `:767` tarih hücresi 2026-09-20 (dosyada 2026-11-13 eki var), `:772` (`docs/agc-12mp-configuration.md` "2026-09-05"; C1 değiştirdi), `:783` (README "v2.1'de kalmış"; C1 yeniden yazdı), `:786` (UNTRACKED "remote yok diyor"; C1 yeniden yazdı), `:791` (plan "Pencere 1 girişi"); §8 `:801` (ledger `:101` IMPL-96 notunu taşıyor ama satır "Çözüldü" diye işaretli değil) ve `:848` ("Kısmen çözüldü (IMPL-96, ledger `:532`)" olabilir); §10 `:919` kimlik listesi Pencere 2 görev kimliklerini anmıyor.
- **`O4`'te eklenen (2026-11-14):**
  - **`git log --grep 'Window 2 O2'` iki commit döndürüyor → düzeltildi (kullanıcı onayı, takip commit'i):** `2 · O0+O1` commit'inin gövdesi O2 aşamasını adıyla anıyor; çıktının ilk satırı (en yeni) `2 · O2` kapanışıdır. §1 `:45`'teki ve §6.4 `:341`'deki (SEC-B girdisi) kalıp bu yüzden tek başına belirsizdi; takip commit'i `Window 2 O4 follow-up: anchor the O2 commit lookups` ikisini konu satırına bağladı (`git log -1 --format=%h --grep '^Window 2 O2:'` yalnız `2 · O2` kapanışını verir; Ek A.6 `O4OPN`). §1'deki öteki `--grep` aramaları (`IMPL-96: repository move`, `Window 2 O0-O1`, `Window 2 O3`) 2026-11-14'te tek commit döndürüyor. `Window 2 O4` düz aranırsa `2 · O3` commit'inin gövdesi ve takip commit'i de eşleşir; §1'deki `2 · O4` satırı bu yüzden konu satırına bağlı biçimi kullanır.
  - **`NEXT_PROMPT.md`'nin `2 · O4` devri planla çelişiyordu (plan kazandı):** devir, I2a'da `git diff --stat`'ın yalnız üç dosyayı göstereceğini söylüyordu; `2 · O3` kapanışı REV-3 düzeltmesiyle `UNTRACKED-BY-DESIGN.md:36`'yı da değiştirmişti (karar 4; yukarıdaki `O3` maddesi). Sahiplik kontrolü dört dosyayla yapıldı; dördüncü dosyanın tek değişikliği o düzeltmedir.
- **`O5`'te eklenen (2026-11-14):**
  - **W5'in envanter dışı gözlemleri → REV-1'de hüküm verildi:** 15 gözlemin 13'ü `2 · O5` FIX'iyle düzeltildi (PROJECT_LOG §11, `2 · O5` girdisi); `:292` ("girdiler GitHub'da") bugün doğru, depo silme ölçülünce Pencere 3 günceller (§7 "Açılışta ayrıca" listesine eklendi); `:679` (§5.2'deki AOSPA bulgusu) `O2`'de tarihsel sayılmıştı (§6.5.1), not eklenmedi.
  - **REV-1 → koşu 21 (ledger çapaları):** Ek A.6 `LMAP` ledger §4'teki IMPL-96 notlarını yalnız `:100` ve `:101` diye sayıyor; ledger `:97`, `:102` ve `:104`'te de, ayrıca §6 `:542` ve §7 `:567`'de IMPL-96 notu var (2026-11-14, `IMPL-96` araması). A.6 Pencere 2'nin kaydıdır, düzeltilmez; koşu 21 ledger çapalarını içerikle yeniden doğrular.
  - **REV-2, plan parçası → bu aşamada düzeltildi (orkestratör):** B1 (P2) §7'ye Step 1.5 (Autopsy) ve `--mode autopsy` eklendi (sorular 7–8, doğrulayıcı tuzakları, ClaudeQB süreci); B2 Step 2 tekrar kuralı ve "aynı oturumda"; B3 §6 tablolarının taranması; B4 denetim durumu regex'i (§7 ve §8); B5 "Açılışta ayrıca"daki I2a/I2b ifadesi; B6 Ek A.6 başlığı; B7 §3 Adlandırma (`FF`, `G12b`, `K0`); B8 soru 8'in emsal listesi (koşu 10, 17 ve 18). Hepsi ClaudeQB kaynağında ve doğrulayıcıda orkestratörce doğrulandı.
  - **REV-2, `NEXT_PROMPT.md` parçası → bu aşamada düzeltildi:** P0/P1 yok; 2 P2 (`--mode autopsy` geçidi Step 1.5'e bağlı değildi; §10'da yanlış bölüm atfı) ve 9 P3; hepsi düzeltici task ile 14 satırda düzeltildi. Plana düşen üç uzantı orkestratörce §7'ye işlendi (`autopsy` kipinin Comprehension'ı da denetlemesi; Step 1.5 yönergesi `Autopsy-Planner.md`; alt plan dosya adının `FazN.M-` öneki). Koşu 21'e not: `git log --grep '^…'` kalıbı gövde satırlarını da eşler; aramanın yalnız konu satırını bulması gövdede o başlıkla başlayan satır olmamasına dayanır (bu bölümün `O4` maddesindeki "konu satırına bağladı" ifadesi bu anlamdadır).
  - **SEC-B notu (bulgu değil):** push edilmiş `587e3b5`'in commit mesajında `Co-Authored-By` satırının yanında bir oturum adresi var; push aralığının dışında, kimlik bilgisi taşımıyor.
  - **W6 süreci:** `task` ajanının 100K bağlamı yine yetmedi (A parçası ≈ 67 KB girdiyle taştı ve `partial` döndü); B parçası geniş bağlamlı salt-okur bir ajana taslak olarak yazdırıldı ve orkestratör `edit` ile uyguladı (`2 · O3`'teki P2–P5 yöntemi).
- **`3 · O1`'de eklenen (2026-11-15):**
  - **`W3F27` (S4):** `docs/recovery-runbook.md:113` `setmode.sh:253-255`'i anıyor, bugün `:254-256`; `docs/agc-12mp-configuration.md:381` smoke'un yalnız tuzak anahtarının varlığını raporladığını söylüyor (IMPL-80'den beri bayat). → 12. denetim ya da `Faz10.5`.
  - **Sınırlı Step 2'nin dışında kalanlar (`W3F13`, `W3F14`, `W3F29`):** `Faz9.2`:54'teki Android 16 cümlesi; Comprehension'ın Hetzner dışındaki bayat satırları (TRACE-14 ve ARC-06 dahil); Ontology'nin değişmez 10 ve 11 dışındaki yerleri. Step 1.5 atlandığı için koşu 21 bunları düzeltmez → 12. denetim.
- **`3 · O2a`'da eklenen (2026-11-15):**
  - **`Main-Planing.md`'nin koşu 21 kararlarına bağlı olmayan eski ifadeleri:** `:18` ve `:247` (sürüm denetimi yok), `:310` (ledger, Ontology ve Comprehension "yoktu"); yeniden yazılan satırlarda korunan eski yan cümleler (`:22` "no safety net", `:57` "complete through v2.1", `:69` "v2.1 built but never flashed", `:75` sürüm denetimi ve README maddeleri). Numaralar Step 1'den önceki dosyanındır; Step 1 listesinde olmadıkları için dokunulmadı → 12. denetim.
- **`3 · O3a`'da eklenen (2026-11-16):**
  - **`.gitignore`'da `camera.qcom.so` ya da `*.so` kuralı yok (`SEC` P3):** değişmez 9 bu dosyanın depoya girmesini yasaklar; bugün yalnız alışkanlık koruyor (`.gitignore:45-58` yalnız sensör `.bin`, `*.apk`, `*.zip` ve blob klasörlerini dışlar). Sıcak nokta, aşamanın kapsamı dışında → 12. denetim ya da `Faz10.5`.
- **`3 · O3b`'de eklenen (2026-11-16):**
  - **`CPb`'de haritaya girmeyenler:** `W3F27` yolları (`docs/recovery-runbook.md:113`, `docs/agc-12mp-configuration.md:381`) ve `.gitignore` kuralı `Faz10.5`'e girmedi; `ishtar-cam-modes/tile-app/res/drawable/ic_camera.xml`, `FullResTile.java` silinince kullanılmaz kalır ve yorumu 50MP'yi anar → 12. denetim.
  - **İnceleme çıkarımları (`REV`, `SEC`):** SukiSU-Ultra'nın kurulumdan sonra `customize.sh`'i sildiği KernelSU'dan çıkarımdır (`Faz10.5` dosyayı arşivde denetler); `enableEdgeToEdge(true)` imzası upstream belgesindendir (`Faz10.4`). İkisi de cihazda ölçülmedi → yürütmede ölçülür.
  - **Cihaz penceresi (`SEC` P3, teyit turu):** aynı anda tek açık cihaz penceresi kuralı yalnız `Faz10.4`'te yazılı (§10 "Device window"); `Faz10.2` ve `Faz10.3` bu aşamanın yazma kümesi dışında. `3 · O4` kuralı PROJECT_LOG §5'e taşır: `Faz10.2`–`Faz10.4` arasında aynı anda tek cihaz penceresi açılır.
- **`3 · O4`'te eklenen (2026-11-16):**
  - **Hedef dışı bayat satırlar (taslak scout'ları):** Index `:43` (7. ve 8. satırları `SNAP-2026-09-10-MAIN`'e bağlayan cümle) ve `:66` (emekli sunucu kayıtları paragrafı; `:10` tarihsel, `:783`); ledger `Faz6.2` (`:101`) Next Action hücresi hâlâ Faz 7'nin `VAL-BUILD`'ini anar (`I3a`-4 notu koşmayacağını söyler); Comprehension `EV-20` (`:51`) Confidence hücresi `confirmed` kalır → 12. denetim.
  - **Toolchain §7 (`W3F14`):** bölümün tamamı (`:213`–`:229`) Faz 7'yi varsayar; `I3b`-5 yalnız `:220`'deki Hetzner cümlesine not yazdı. Scout'un bölüm başlığına eklediği not kapsam dışı olduğu için teyit incelemesinde (`R6`) geri alındı → 12. denetim.
  - **Index `:165`, `:192` (Step 2 metni, `CPa`/`CPb`):** Phase 10 bloğu 10.2–10.4'ü "in any order", madde 16 "side by side" diye anar; `Faz10.4` §10'a göre telefon yarısı `Faz10.2`'nin v2.2 açılış kaydını bekler ve aynı anda tek cihaz penceresi açılır (PROJECT_LOG §5.5). Bu aşamanın notları (4e, §7) uyarıyı taşır; Step 2 satırları → 12. denetim.
  - **Satır kayması (`3 · O4` takibi; kullanıcı kararı "takip", 2026-11-16):** bu aşamanın eklemeleri eski satır numaralarını kaydırdı. Eski N → yeni: ledger 653 → 662 (N ≤ 41 aynı, 42–58 +1, 59–107 +3, 108–610 +8, ≥ 611 +9); Index 426 → 443 (≤ 145 aynı, 146–151 +1, 152–266 +2, 267–281 +3, 282–304 +9, ≥ 305 +10); PROJECT_LOG ≥ 712 +5 (§5.5); toolchain ≥ 227 +4. Betik taraması: kayan eski atıf PROJECT_LOG'da 223, bu dosyada 64 (çoğu `ledger:NNN`); içerikle doğrulanır.
  - **`FIX3` (`3 · O5`, orkestratör):** `Faz10.5` `:33`, `:65`'teki `PROJECT_LOG.md:852-866` → `:857-871` (13 `Kullanim.txt` ifadesi); PROJECT_LOG §4 başlığı (`:597`) `DEC-01 … DEC-33`; `DEC-33`'ü sonraki boş numara sayan `:165`, `:638`, `:912` ile `:651`'e (ledger `:619`) ve K9'u açık gösteren `:166`, `:601`, `:710`, `:889`, `:891`'e tarihli not. Bu dosyadaki `:524`, `:691` ağaç tarihlidir, değişmez.
- **`3 · O5`'te eklenen (2026-11-16; `REV-4`, `SEC-C`, kapsam "hepsi"):**
  - **Onaylı `Main-Planing.md` metni (sha256 snapshot kararıyla sabit) → 12. denetim:** `:178`, `:349` AGC ölçümünü `Faz10.2`'ye de verir (yalnız `Faz10.3` ölçer); `:282` SukiSU-Ultra'yı 2026-11-13'e bağlar (`W3P01`: 2026-11-15); `:367` kendini 2026-11-15 kontrollerinin tek kaydı sayar (`W3P01`–`W3P04` burada); `:15` "functionally proven" şimdiki zamanda.
  - **Kural ve kabul:** `Main-Planing.md:293`'teki tuzak değeri ve `:348`'deki iki AGC ayar değeri PROJECT_LOG §5.5'in "tercih değeri" lafzına takılır (kimlik değil; kuralın daraltılması 12. denetimde); `W3P01`'deki rastgele etkinlik adı kabul edildi (geçmişte duruyor, depo özel).
  - **Kod ve belge (kapsam dışı) → 12. denetim:** `setmode.sh:218`, `:226` video için stoka dönmeyi önerir; `Faz10.2`'nin her modda video ölçütü dcgB, ln2f, ln4f'de düşebilir [ÇIKARIM], çözüm `Main-Planing.md:91` kararıdır; `smoke.sh:280`, `:284` iki `emit`; `action.sh:8`, `:70`, `:148`, manifest `:7`, `:48`, `index.html:196` KernelSU adını taşır; `:809` ile `Faz10.3` `F10.3-06` aynı satırı iki kez sayar; `Faz10.1:76` PRB3'te durur (§7.2 paket değişimi der).

## Ek A — IMPL-96 contract (English)

Single source of facts for every IMPL-96 writer (ledger drafters, README/UNTRACKED editors, PROJECT_LOG/NEXT_PROMPT editors). A fact not in this appendix is not written; a writer that needs one reports it instead. Line numbers refer to the tree of 2026-11-13 and are re-checked before every edit.

### A.1 Identifiers

| ID | Meaning | Status |
|---|---|---|
| IMPL-96 | Record of the 2026-11-13 sessions: repository move, ROM-build retirement, HyperOS 4 read-only baseline, the 2026-09-20 AOSPA A15 device notes, K4 cleanup, K8 identifier redaction and branch rebuild, T2/T3 document fixes, and the user's verdicts. Record-only: no sub-plan changed, no device state changed. | one ledger §5 row (window 1) |
| DEC-27 | Repository move: `origin` = private `ahmetxa/ishtar_cam_modes`; 62 commits pushed with unchanged hashes. Replaces DEC-01's repository (`ahmetxa/ishtar`), not the private-remote decision. | answered by the user, 2026-11-13 |
| DEC-28 | ROM build abandoned; the phone runs HyperOS 4 (`OS4.0.0.44.WMACNXM`), **observed** 2026-11-13 (ROM build date 2026-09-23; `/data/adb/modules` dated 2026-10-26, so installed before the observation). Phases 7 and 8 lose their purpose; formal retirement is planning run 21. Moots DEC-07, DEC-08, DEC-22, DEC-24, DEC-25, DEC-26. | answered by the user, 2026-11-13 |
| DEC-29 | `Kullanim.txt` stays as shipped in v2.2; corrected in the next release (K1 = b). | answered by the user, 2026-11-13 |
| DEC-30 | The three ROM-build GitHub repositories are deleted by the user (K5 + K6): `ahmetxa/ishtar`, `ahmetxa/android_local_manifests`, `ahmetxa/android_device_xiaomi_ishtar`. Mirrors of the two public ones are kept in `../ishtar-arsiv/`. Execution is measured with `gh api` (404 = deleted). | answered by the user, 2026-11-13; execution pending (all three still existed on 2026-11-13) |
| DEC-31 | K8 = A: the committed but unpushed probe snapshot held device identifiers (two IMEIs and `persist.sys.miui.sno`). They were redacted in place and the three unpushed commits rebuilt before any push. This is the one recorded exception to the standing rule against rewriting history (ledger rows cite commit hashes); no ledger row cited the old hashes. The unredacted original is kept outside the repository in a verified bundle. | answered by the user and executed, 2026-11-13 |
| DEC-32 | K7 = (a): adapt the module to HyperOS 4. Scope (50MP HAL re-derivation = K9, tile/WebUI chain, AGC traps, v2.3) is settled by planning run 21. | answered by the user, 2026-11-13 |

### A.2 Facts

| # | Fact | Value | Source / when measured |
|---|---|---|---|
| G1 | `main` | 63 commits, tip `7fa0a51` (planning run 20 + eleventh audit, 4 files, committed unchanged 2026-11-13); not pushed | git, 2026-11-13 |
| G2 | `integrate/impl-96` | Rebuilt 2026-11-13 (K8) on `7fa0a51`: `70946ff` (the two IMPL96 snapshots; probe lines 42, 190, 191 redacted), `03b0898` (historical notes in `docs/build-environment.md` and `docs/pre-rental-plan.md`, plus `docs/rom-build-device-notes.md`, a new file), `775b321` (`PROJECT_LOG.md`, `NEXT_PROMPT.md`), then the window 0 commits `b603516` (C0, adds this file) and `c2abd46` (follow-up); 68 commits at the window 1 opening. The old hashes `37edb5f`, `6a20999`, `fcceaab` exist only in the bundle and the local reflog: cite only the new ones | git, 2026-11-13 (re-checked at the window 1 opening) |
| G3 | `origin` | `https://github.com/ahmetxa/ishtar_cam_modes.git`, private, default branch `main` | `gh api`, 2026-11-13 |
| G4 | Remote state | `git ls-remote origin` → `refs/heads/main` = `587e3b581a66961082e49e2449327478724ad765` (62 commits); nothing after it is pushed | 2026-11-13 |
| G5 | Root commit | `ff6934e` (2026-08-24), identical locally and on GitHub | PROJECT_LOG §11; git |
| G6 | Old remote | `ishtar-eski` (`ahmetxa/ishtar`) removed locally; its only branch `main@f8a05ca` (IMPL-89, 2026-09-10) is an ancestor of `main` | git merge-base, 2026-11-13 |
| G7 | Pre-push secret scan | Whole history clean; the only password-pattern hit is the accepted debug signing default (DEC-10) | PROJECT_LOG §11 |
| G8 | Repositories to delete | All three still existed on 2026-11-13 (`gh api` 200): `ahmetxa/ishtar` private, the other two public. Re-measured at the window 1 opening, 2026-11-13T17:22:43Z: all three still 200, visibility unchanged | `gh api`, 2026-11-13 (twice) |
| G9 | Mirrors | `../ishtar-arsiv/android_local_manifests.git` (`main@22283d8`), `../ishtar-arsiv/android_device_xiaomi_ishtar.git` (`beryl@d48816f`, `vauxite@713784c`); `git fsck` exit 0 for both | 2026-11-13 |
| G10 | K8 bundle | `../ishtar-arsiv/impl-96-unredacted.bundle`, 77,094 B, sha256 `b9fa9c5cd5d0ae78f9f051ab62ecbfc2d9b2fa2fecd33f40247ef88bf58f6cd3`; ref `refs/heads/integrate/impl-96` = `fcceaab`; requires `7fa0a51`; `git bundle verify` OK | 2026-11-13 |
| G11 | K8 scan | Masked scan of `git log --all -p` and of every tracked file: 0 occurrences of the three values after the rebuild (before: one each, all in `37edb5f`). Tree diff old tip → new tip: probe only, 3 lines | 2026-11-13 |
| G12 | Tracked files | 350 at the window 1 opening (349 before C0, which added this file); re-measure with `git ls-files \| wc -l` when writing | git, 2026-11-13 |
| K4 | Deleted 2026-11-13 (five items) | Never-tracked `devir-teslim-promptu.md` (replaced by `NEXT_PROMPT.md`); empty root dir `UsersahmetAppDataLocalTempaon-smoke/`; never-tracked logs ignored by `.gitignore:48` (`*.log`): `install.log` (line-identical to tracked `snapshots/20260831-1603__faz2.2__install-transcript-v2.1.txt`, CR aside), `common_clone.log`, `kernel_clone.log` | PROJECT_LOG §2.1, §11 |
| D1 | ROM | HyperOS `OS4.0.0.44.WMACNXM`, Android 17 (SDK 37), security patch 2026-09-01 | adb getprop, 2026-11-13; probe |
| D2 | Vendor/odm fingerprint | `Xiaomi/ishtar/ishtar:13/TKQ1.221114.001/OS4.0.0.44.WMACNXM:user/release-keys` | adb getprop, 2026-11-13 |
| D3 | Kernel / root | `5.15.215-KylinKernel-260925-Release`; SELinux Enforcing; `su` context `u:r:ksu:s0`; verifiedbootstate `orange`; KernelSU `4.3.0-r1` (`ksud 4.3.0-r1 (uapi: 6)`) | adb, 2026-11-13 (`ksud` re-read at the window 1 opening); probe :118, :214, :218, :273, :356, :360 |
| D4 | Camera HAL | `/odm/lib64/hw/camera.qcom.so` md5 `2a955e68ad043380675529edb64a40f7`, 27,305,440 B; differs from the AOSPA A15 stock HAL the module is locked to (`HAL_STOCK_MD5` `c3fa63a8…`, 27,268,688 B) | adb, 2026-11-13; probe :245; `halpatch.sh:32-34`. Not the smoke baseline: without the module its `sensor.*` and `hal.*` fields hash empty input (`d41d8cd9…`) |
| D5 | Sensor blob | `/odm/lib64/camera/com.qti.sensormodule.ishtar_semco_imx989_wide.bin` md5 `9e4d0fe1a8bf2eb4146c9917a0ac2c4c`, 1,062,250 B = module `EXPECT_MD5` and `EXPECT_SIZE` (`post-fs-data.sh:8-9`, `customize.sh:14`) | adb, 2026-11-13; probe :247 |
| D6 | AON | `/vendor/lib64/camera/aon_front.pb -> /odm/lib64/camera/aon_front.pb` ships in the ROM | adb, 2026-11-13 |
| D7 | Modules | `ishtar_cam_modes`, `ishtar_aon_fix` absent; 13 other module dirs (FreePPS, advsettings-en, box_for_root (disabled), eight `*-morphe`, unlimitedphotos, zygisksu = NeoZygisk) | adb su ls, 2026-11-13; probe :287-353 |
| D8 | Cameras | 13 camera devices; hal0 standard streams max 4096x3072; 8192x6144 appears only in vendor tags and the deprecated `android.scaler.availableRawSizes` | probe :267, :368, :372 |
| D9 | AGC | `org.codeaurora.snapcam` versionName `8.4.300.414775575.18` = unpatched `AGC8.4.300_V9.6_snap.apk` (md5 `fa4066eb3bf82cc097906fd108073500`); `pref_camera_resolution=full` → 12.58 MP derived (4096x3072); `prefs.trap.armed = 10` (value 37); `agc.pref_48m` absent | adb, 2026-11-13; probe; smoke baseline |
| D10 | Other apps | `com.android.camera` (`1+6.4.000380.1`); `com.xiaomi.module.evaluation` 1.55 (Open Camera per `FIND-4.4-02`; the probe itself does not name it); no project tile app (`com.ishtar.cammodes`); no `com.rifsxd.ksunext` or `me.weishu.kernelsu` package | adb pm, 2026-11-13 (re-read at the window 1 opening); probe :220-221, :223-239 |
| D11 | Extra ROM identity | Build `CP2A.260605.016`; vendor security patch 2026-02-01; bootimage fingerprint carries `OS3.0.305.0.WMACNXM` | probe :119, :121-122, :198; adb, window 1 opening |
| V1 | Validator `--mode all` | `error_count=0`, `warning_count=1` (`step4_has_nonblocking_warnings=P2:1,P3:9`), `p0_findings=0`, `p1_findings=0`, `subplan_count=42`, `secret_findings=0` | 2026-11-13 (also after the rebuild) |
| V2 | Validator `--mode step4 --strict` | Fails only on `strict_warning=step4_has_nonblocking_warnings=P2:1,P3:9` (expected baseline) | 2026-11-13 |
| V3 | Self-test | `SELF-TEST: PASS`; VAL-BUILD2 sha256 `407fb9be180d96ff0fc6d409d27ad35d4b3de10e0ea3dea8e53a1daee33cb2e0`; A1–A3 PASS | 2026-11-13 |
| REL | Release | `ishtar-cam-modes` v2.2 / versionCode 13; `dist/ishtar-cam-modes-v2.2.zip` md5 `e95789572311cc95266d3ab4045cdcba` | md5sum, 2026-11-13 |
| T3 | `smoke.sh -o` path bug | `docs/release-checklist.md:165` and `docs/agc-12mp-configuration.md:202` pass `snapshots/…`; `smoke.sh` prepends `snapshots/` itself (`:38`, `:284`); correct form at `docs/release-checklist.md:414` | 2026-11-13 |
| TRAP | Trap clearing | No procedure in `docs/agc-12mp-configuration.md`; the only one is `docs/phase3-preconditions.md:71-119`: no backup step; an in-place overwrite through a redirect (:99, `cat /data/local/tmp/p.xml > $PREFS`) truncates the original before the write, and nothing checks that the filtered temp file (:96-97) is non-empty; AOSPA owner and SELinux label hard-coded (:83-85, :110) | 2026-11-13; re-read at the window 1 opening |
| M1 | Module on HyperOS 4 (code reading, not measured) | Sensor guard passes (`EXPECT_MD5`), so the sensor layer would mount; the HAL guard (`post-fs-data.sh:101-107`) fails closed and skips the HAL layer; `setmode.sh:52-58`, `:79-83` stop and start `cameraserver`, `vendor.camera-provider` and `vendor.camera-provider-2-7-ext`: the probe shows the first two running (:15, :17) and `vendor.camera-provider-2-7-ext-uvc` in place of the third (:18; the probe's property filter is not recorded); tile long-press needs `com.rifsxd.ksunext` (`WebUiActivity.java:15`) | ModuleMap and DocsT3Evidence scouts; probe :15-18 [INFERENCE] |
| E1 | Faz 1.6 | `Planner-docs/Faz-1-Plans/Faz1.6-workspace-readme-and-refs-index.md` is `verified`, updated 2026-08-30 | ledger :71 |
| E2 | DEC-05 | "**Closed clean, 2026-08-24 (IMPL-02).**" No keystore entry in any of the five archives; no rotation or withdrawal needed | ledger :576 |
| E3 | AON fix behaviour | `ishtar-aon-fix/post-fs-data.sh:12-15` exits when `/vendor/lib64/camera/aon_front.pb` exists; otherwise `:22-40` copies `/vendor/lib64/camera` into the module, adds the file and bind-mounts the directory | ModuleMap |
| E4 | `agc-50mp-yama/` | `README.md` (reproduction recipe), two smali sources (`allOutputSizes.smali`, `getSupportedOutputSizes.smali`), seven experimental HAL patch tables (`hal-*-deneme.patch`), four Faz 4.1 stage tables (`f41-*.tbl`), `find_tag_write_site.py`, `tools/` | ls, 2026-11-13 |
| E5 | `docs/` | 18 Markdown documents (formats, procedures, evidence, runbooks, the generated release manifest) | ls, 2026-11-13 |
| E6 | `dist/` | `ishtar-cam-modes-v2.2.zip` (1,009,107 B, md5 `e95789572311cc95266d3ab4045cdcba`; installed on AOSPA A15 by IMPL-81, VAL-INSTALL) and `ishtar-cam-modes-v2.1.zip` (1,008,686 B, md5 `4a8226d6f4c4cacd97d8b96086bb36fa`, an IMPL-76 rebuild; the root v2.1 zip is md5 `fea919b67a4693a4591127be4a6e9daa`) | md5sum, 2026-11-13; PROJECT_LOG §2.2; README :77 |
| E7 | Snapshot names | The time in the name is typed by the operator (`smoke.sh -o NAME`) and is not a reliable clock: of 172 time-stamped `.txt` names, 64 match the header time as UTC, 52 as UTC+3 (host local time), 14 neither (±6 min), and 42 have no header time. The header `taken` line is UTC and authoritative. The IMPL96 pair uses UTC+3: `20261113-1821` ↔ `2026-11-13T15:21:35Z` | smoke baseline header; name/header scan of `snapshots/`, 2026-11-13 |
| E8 | Tags | The repository has no tags | `git tag`, 2026-11-13 |
| E9 | DEC-01 history | Private remote `ahmetxa/ishtar` from 2026-09-10 (IMPL-90; `main` pushed at `f8a05ca`); the DEC-01 row notes that `snapshots/` holds full-resolution camera captures, so a public remote would publish them | ledger :599 |
| E10 | `candidates/*.bin` rule | `.gitignore:56-58`: "Faz 5.1 candidate blobs: regenerated by tools/mode0_12bit.py, and kept out of blobs/ so no mode switch can select an unproven variant." | `.gitignore` |
| E11 | Deleted logs (K4) | `common_clone.log` = `Cloning into 'common_sm8550'...`; `kernel_clone.log` = `fatal: destination path 'kernel_ishtar' already exists and is not an empty directory.` | PROJECT_LOG §2.1 |
| E12 | README remote | `README.md` states no repository remote (its remote mentions concern `device_ishtar/` and `refs/`) | grep, 2026-11-13 |
| E13 | `snapshots/` | Tracked (`FIND-2.2-03`), although `README.md:186` lists it under Exclusions | README; PROJECT_LOG §8 |
| K3 | Open kernel input (closed) | `docs/rom-build-device-notes.md:79-84`, recorded 2026-09-20 and unverified: the user's report that third parties upstreamed the kernel used by MIUI and AOSPA, which would have changed kernel scoping (`Faz8.2`; `DEC-08`, recommendation defer). The user dropped it on 2026-11-13 (K3), still unverified; the file records the closure at `:239-240` (its §10, commit `03b0898`); `DEC-28` moots `DEC-08` | `docs/rom-build-device-notes.md`, 2026-11-13 |
| AUD11 | Eleventh audit | `Planner-docs/Sub-Planing-Audit.md`: 2026-09-14, `PASS_WITH_WARNINGS`, supersedes the tenth (2026-09-13). A bounded audit of planning run 20's `Faz7.2` amendment; the other 41 sub-plans keep the tenth audit's content assessment. Set 42: 4 queued, all `READY_WITH_WARNINGS` (`Faz7.2` → `Faz7.3` → `Faz8.1`'s agreement half → `Faz8.3`), 35 COMPLETE (among them `Faz3.7`, `Faz7.1` and `Faz8.2`), 2 SUPERSEDED (`Faz4.1`, `Faz4.7`), 1 DEFERRED (`Faz4.6`); `Faz6.1` COMPLETE with its ledger status kept `implemented` (effect verification owned by `F7.3-08`); queue state READY; ten active findings, none P0 or P1. The queue is void since 2026-11-13 (`DEC-28`) | `Sub-Planing-Audit.md` :6, :57, :113-114, :290-293, :305-314, :331, :348-350, :432-434 |
| OPN | Window 1 opening re-measurement | 2026-11-13, 17:22-17:25 UTC, read-only, on `dc27e5d0` only: D1-D7, D9 (`smoke.sh` to stdout only: its COMPARABLE block is byte-identical to the 15:21:35Z baseline; no file written), D10, D11, 13 camera devices, `/data/adb/modules` mtime 2026-10-26; `git ls-remote origin` → `main` = `587e3b5` (G4); G8; G9 (refs as listed, `git fsck` exit 0); G10 (size, sha256, `git bundle verify` OK); G12; V1-V3 at baseline. Not re-measured: D8's vendor-tag scan (hal0's stream rows were re-read inside the smoke COMPARABLE block); G11. A second stdout-only `smoke.sh` run at the window 1 close (21:31:25Z) matched the baseline again | adb, gh, git, 2026-11-13 |

### A.3 Rules for every writer

- English in `Planner-docs/`, `docs/`, `README.md`, `UNTRACKED-BY-DESIGN.md`; Turkish in `PROJECT_LOG.md`, `NEXT_PROMPT.md`, this plan's body.
- The ledger is CRLF; every other file touched here is LF. Never convert line endings.
- AOSPA A15 evidence stays valid as history; never generalize it to HyperOS 4, and vice versa.
- Never write secrets, tokens, server addresses, or any device serial other than `dc27e5d0`. Never quote the redacted IMEI or `persist.sys.miui.sno` values: name the key and line only.
- Status values only from the fixed vocabulary; no compound values (AUDIT-FIX-11).

### A.4 Ledger conventions and anchors (2026-11-13 tree)

- 644 lines, all CRLF, NUL 0. §2 :13 (header :15; run 20 :41 is a historical row and is not edited). §4 :62 (header :64; rows :66–:107; exactly 10 `|` each). §5 :109 (header :111; IMPL-95 :524 is followed directly by `## 6.` at :525: the new row goes between them, with no blank line). §6 :525 (:527 repository, :529 deliverables, :531 device, :541 build environment). §7 :547 (blockquote entries newest first, separated by `>` lines; a new top entry goes after :548; standing triggers :559–:565; vendor-blob trigger :564). §8 :569 (header :571; 7 `|` per row; last row DEC-26 at :601; new rows go after :601).
- §4 status vocabulary: `planned, ready, ready_with_warnings, in_progress, implemented, verified, blocked, superseded`. IMPL-96 changes no status. Dated notes go into free-text cells (precedents :90, :106); `Updated At` → `2026-11-13`.
- §4 cell-end anchors (each unique): Faz6.1 :97 Next Action `deliberately — see IMPL-03 note.`; Faz7.2 :100 Blocker ``Faz7.1` is verified (`IMPL-91`).`` and Next Action `then stop for the rental approval.`; Faz7.3 :101 Blocker `tenth Step 3 audit of planning run 19's amendment.` and Next Action `the AGC re-configuration and a trap audit.`; Faz8.1 :102 Blocker (whole cell) and Next Action ``ontology entry, byte-preserving (`AUDIT-FIX-22`).``; Faz8.3 :104 Blocker `blocks it and raises a replanning input instead.` and Next Action `Android 16 init service names before any mode switch.`
- §5 columns `| Run ID | Date | Sub-plan | Slice performed | Validation evidence | Outcome |`. Record-only precedents: IMPL-89 :518, IMPL-95 :524 (`…; no sub-plan edited`). The slice opens with a scope disclaimer and then numbered items (1)…; commits are backticked short hashes; snapshots are full backticked paths; validator results are `key=value`; hygiene line `Ledger: CRLF kept, no bare CR, N pipes on each edited row.`; Outcome = bold verdict, open items, `Next:`.
- §6 keeps old text with dated bold notes, appended (:527 `**Superseded on one point …**`) or prefixed (:541 `… The sentences that follow are kept as the record of what was true before.**`). Paragraph-end anchors: :527 ``with `main` pushed at `f8a05ca`.**``; :531 ``and the standing warning in `README.md` applies.``; :541 `which is a Linux environment, not an interpreter.`
- §7 headline style `> **REPLANNING INPUT 2026-11-13 (`DEC-28`): …**`; inline status updates `**Status 2026-11-13:** …`. Anchors: :549 ends ``and `Faz7.2` does not enter a paid session before it.``; :551 ends `before any of them enters the Step 4 queue.` §7 has **no** 2026-09-20 kernel entry: that open input is `docs/rom-build-device-notes.md:79-84`, and K3 closes it in the IMPL-96 row.
- §8 columns `| ID | Decision | Owner | Raised by | Blocks | Status |`, Owner `User`. Status is free text (`**ANSWERED 2026-11-13 by the user: …**`); updates put the new status first and keep the old after `Previous status, kept:` (:579, :599, :601), or append a dated note. "moot" is not yet used in §8 and goes into the Status cell as free text. Row-tail anchors: DEC-07 ``and on-device (`F8.1-07`) agreement. |``; DEC-08 ``Open, the user's. |``; DEC-22 `and choose the distribution they support. |`; DEC-24 `planning run 17 amended Main-Planing Phases 7 and 8. |`; DEC-01 ``already cleared the keystore question. |``; DEC-25 ``stays private. |``; DEC-26 `flexible IPv4 billing and deletion; snapshots; every price. |`.
- DEC-01 is already answered (private `ahmetxa/ishtar`, IMPL-90): DEC-27 replaces the repository, not the private-remote decision.
- The eleventh audit (2026-09-14, PASS_WITH_WARNINGS) is still called pending at :100 and :549; :101 still cites the tenth audit; :551, :553 and :555 still say a re-audit is outstanding.
- Verified at the window 1 opening (2026-11-13, by script): 644 lines, all CRLF, NUL 0; every line number in this section holds; each quoted anchor occurs exactly once; §4 rows carry 10 `|` each and §8 rows 7.

### A.5 Push rules

- Only explicit refspecs: `git push origin main integrate/impl-96`; never `--all` or `--mirror`; then `git ls-remote origin` hash comparison.
- Before any push, an identity check over everything reachable from any ref (`git log --all -p`) and over every tracked file: every value-bearing line with the key `persist.sys.miui.sno`, `ro.ril.miui.imei0` or `ro.ril.miui.imei1` (forms `[key]: [value]`, `key=value`, `key: value`) reads `<redacted>`, and no digit-bounded 15-digit number passing the Luhn check appears. Lines that only name a key in prose are counted and reported but do not fail the check (decision 5a, 2026-11-14: read literally, the check would fail on prose such as this line). Report counts and locations only; the redacted values are never recovered, read or written. Window 2 order (§6.4): SEC-A1–A3 in `O3`, SEC-B in `O5` before C2; this check (RID) runs in `O5` after C2 and the fast-forward, immediately before the push, so it covers C2. Every stage closing also runs it (§0 step 4). The script below is the reference implementation (run from the repository root, for example through `py -3 - <<'EOF'` in Git Bash); it never prints a value:

```python
import re, subprocess
KEYS = r"persist\.sys\.miui\.sno|ro\.ril\.miui\.imei[01]"
KEY = re.compile(KEYS)
VAL = [re.compile(r"\[(?:%s)\]\s*:\s*\[([^\]]*)\]" % KEYS), re.compile(r"(?:%s)\s*[=:]\s*(\S+)" % KEYS)]
D15 = re.compile(r"(?<!\d)\d{15}(?!\d)")
def luhn(s):
    t = 0
    for i, ch in enumerate(reversed(s)):
        d = int(ch)
        if i % 2:
            d = d * 2 - 9 if d > 4 else d * 2
        t += d
    return t % 10 == 0
def scan(name, text, c):
    for n, line in enumerate(text.splitlines(), 1):
        if KEY.search(line):
            vals = [m.group(1) for r in VAL for m in r.finditer(line)]
            if vals:
                c["value_lines"] += 1
                if any("<redacted>" not in v for v in vals):
                    c["NOT_REDACTED"] += 1
                    print("not redacted:", name, n)
            elif "<redacted>" not in line:
                c["prose_mentions"] += 1
        for m in D15.finditer(line):
            if luhn(m.group()):
                c["LUHN15"] += 1
                print("luhn candidate:", name, n)
c = dict(value_lines=0, NOT_REDACTED=0, prose_mentions=0, LUHN15=0)
log = subprocess.run(["git", "log", "--all", "-p", "--no-color"], capture_output=True).stdout
scan("git-log", log.decode("utf-8", "replace"), c)
files = subprocess.run(["git", "ls-files", "-z"], capture_output=True).stdout.decode("utf-8", "replace").split("\0")
for f in filter(None, files):
    try:
        scan(f, open(f, "rb").read().decode("utf-8", "replace"), c)
    except OSError:
        pass
print(c, "PASS" if c["NOT_REDACTED"] == 0 and c["LUHN15"] == 0 else "FAIL")
```

### A.6 Window 2 facts (2026-11-14)

Measured by the orchestrator during Window 2 (2026-11-14; the stage is named in the last column), read-only; no device command was sent. Window 2 writers take facts from A.1, A.2 and this table only.

| # | Fact | Value | Source / when measured |
|---|---|---|---|
| OPN2 | Window 2 opening | Branch `integrate/impl-96`, tree clean, 69 commits, tip = C1 (cited by title); `main` 63 commits at `7fa0a51` (`[origin/main: ahead 1]`); no tags; 350 tracked files (G12 unchanged: C1 added no file) | git, 2026-11-14 |
| G4b | Remote state | `git ls-remote origin` lists only `HEAD` and `refs/heads/main`, both `587e3b5` (62 commits). Not pushed: `7fa0a51`, `70946ff`, `03b0898`, `775b321`, `b603516` (C0), `c2abd46` (C0 follow-up), C1 and every window 2 stage commit | git, 2026-11-14 |
| G8b | Repositories to delete | `gh api` at 2026-11-14T07:23:21Z: `ahmetxa/ishtar` (private), `ahmetxa/android_local_manifests` (public) and `ahmetxa/android_device_xiaomi_ishtar` (public) all still 200; `ahmetxa/ishtar_cam_modes` private, default branch `main` | `gh api`, 2026-11-14 |
| L653 | Ledger after window 1 | 653 lines, all CRLF, NUL 0; IMPL-96 row at :525 (`## 6.` at :526); `DEC-27`…`DEC-32` at :605-:610; no `DEC-33` anywhere. Window 2 does not edit it | script, 2026-11-14 |
| LSH | Ledger line shift by C1 | C1 added 9 lines (IMPL-96 row :525; new §7 top entry and separator :550-:551; `DEC-27`…`DEC-32` :605-:610). A reference written against the 644-line ledger maps, checked by content, to N for N <= 524, N + 1 for 525-548, N + 3 for 549-601 and N + 9 for N >= 602 (examples: 527→528, 549→552, 551/553/555→554/556/558, 586→589, 599→602, 601→604, 632→641) | scouts and `git diff c2abd46` against C1, 2026-11-14 |
| SH8 | `03b0898` shift | Inserted exactly 8 lines after line 2 of `docs/pre-rental-plan.md` and `docs/build-environment.md` (`@@ -2,0 +3,8 @@`): a reference to line N >= 3 written before it now points to N + 8; all 13 such references in `PROJECT_LOG.md` checked by content | `git diff 7fa0a51 03b0898`; scout, 2026-11-14; the 17 cited lines re-compared `7fa0a51` → HEAD by script, all identical after +8 (O2) |
| CDATE | Commit date groups | `PROJECT_LOG.md` §3.5 groups commits by author date in +0300 (`git log --date=short`): `7fa0a51`, `70946ff`, `03b0898`, `775b321`, `b603516` and `c2abd46` on 2026-11-13; C1 on 2026-11-14 (01:05 +0300 = 2026-11-13T22:05Z) | git, 2026-11-14 |
| RID0 | Identity check baseline | The A.5 script over `git log --all -p` and the 350 tracked files: 6 value-bearing key lines (3 in history, 3 in the tree), all `<redacted>`; 0 Luhn-valid 15-digit numbers; 9 prose-only key mentions (5 history, 4 tree), which a literal reading of A.5 would fail (decision 5a). PASS | script, 2026-11-14 |
| SEC0 | Push-range pre-scan | Every added line of the seven commit patches (`git log -p origin/main..integrate/impl-96`, 3,148 lines including intermediate states): no token, private key, credential assignment, rented-server host name, MAC address or Luhn-valid 15-digit number; the two IPv4-shaped matches are version strings (probe :321; `PROJECT_LOG.md` §11); the probe header records that the other phone's serial was not recorded, and the emulator appears only under its adb port name; author and committer e-mail identical to the already pushed `587e3b5` | script, 2026-11-14 |
| SMK-O | `smoke.sh -o snapshots/NAME` | `scripts/smoke.sh:283` creates only `snapshots/` (`mkdir -p "$SNAPDIR"`); `:284` redirects into `snapshots/snapshots/NAME.txt`, whose directory does not exist, so no file is written; `:285` still prints `stored: snapshots/snapshots/NAME.txt`; the script sets only `set -u` (`:29`) | code reading, 2026-11-14 [INFERENCE: not run] |
| O2OPN | Window 2 O2 opening | Branch `integrate/impl-96`, tree clean, 70 commits, tip = the `2 · O0+O1` commit (cited by title); `main` 63 at `7fa0a51` (`[origin/main: ahead 1]`); `origin/main` 62; 8 commits not pushed; no tags; 350 tracked files; `git ls-remote origin` → only `HEAD` and `refs/heads/main` = `587e3b5`. `PROJECT_LOG.md` lines 1-1012 are unchanged since C1 (the `2 · O0+O1` commit appended §11 lines 1013-1028 only), so the §6.2 line numbers hold | git, 2026-11-14 (O2) |
| G8c | Repositories to delete | `gh api` at 2026-11-14T10:03:48Z: `ahmetxa/ishtar` (private), `ahmetxa/android_local_manifests` (public) and `ahmetxa/android_device_xiaomi_ishtar` (public, default branch `vauxite`) all still 200; `ahmetxa/ishtar_cam_modes` private, default branch `main` | `gh api`, 2026-11-14 (O2) |
| G1b | `7fa0a51` contents | Four files: `Planner-docs/Faz-7-Plans/Faz7.2-first-aospa-build.md`, `Planner-docs/Planing-Ledger.md`, `Planner-docs/Sub-Planing-Audit.md`, `docs/pre-rental-plan.md`; author date 2026-11-13 18:21:31 +0300. Claims that planning run 20, the eleventh audit or the pre-rental plan are "not committed" are stale | `git show --stat 7fa0a51`, 2026-11-14 (O2) |
| CLOG | Commit subjects after `587e3b5` | Author dates in +0300 (`git log --date=short`), subjects verbatim. 2026-11-13: `7fa0a51` "Planning run 20 and eleventh audit: Faz7.2 re-targeted to Scaleway (DEC-26)"; `70946ff` "IMPL-96 evidence: read-only HyperOS 4 baseline on dc27e5d0"; `03b0898` "Mark the AOSPA ROM-build records historical (2026-11-13)"; `775b321` "Session 2026-11-13: project log and handoff prompt"; `b603516` "Window 0: orchestration plan, K8 redaction, handoff for window 1"; `c2abd46` "Window 0 follow-up: align handoff with plan, rename review IDs". 2026-11-14: C1 "IMPL-96: repository move, ROM-build retirement, HyperOS 4 baseline"; `2 · O0+O1` "Window 2 O0-O1: approved plan, discovery facts, stage-per-session loop"; `2 · O2` "Window 2 O2: contract for the project log sweep and the run 21 handoff" (this stage's closing commit). Files: `c2abd46` and `2 · O0+O1` changed `NEXT_PROMPT.md`, `ORCHESTRATION_PLAN.md`, `PROJECT_LOG.md`; C1 changed those three plus the ledger, `README.md`, `UNTRACKED-BY-DESIGN.md`, `docs/agc-12mp-configuration.md` and `docs/release-checklist.md` | git, 2026-11-14 (O2) |
| LMAP | Ledger anchors for window 2 writers | 653-line ledger, read by script. §4: `Faz6.2` :98, `Faz7.2` :100, `Faz7.3` :101, `Faz8.1` :102, `Faz8.3` :104 (`Superseded By` is `-` in all four; 10 pipes each). §5: IMPL-96 :525, items (1) repository move, (2) ROM-build retirement, (3) HyperOS 4 baseline `70946ff`, (4) the 2026-09-20 AOSPA A15 device notes, (5) K4, (6) K8 / `DEC-31`, (7) document fixes, (8) this run's ledger edits, (9) the user's verdicts. §6: :528 repository, :530 deliverables, :532 device, :534 camera modification state (no IMPL-96 note), :538 Phase 3 readiness. §7: :550 top entry (2026-11-13), :552 (the `DEC-26` entry), :554, :556, :558; old :559 and :609 are now :562 and :618. IMPL-96 notes, by content: :100 and :101 (the eleventh audit ran on 2026-09-14, `PASS_WITH_WARNINGS`; the rental or build will not happen); :528 (`DEC-27`: remote `ahmetxa/ishtar_cam_modes` with `main` = `587e3b5`, 62 commits; local `main` 63 at `7fa0a51`; the branch unpushed; `ahmetxa/ishtar` to be deleted; no file count); :530 (v2.2 / 13, `dist/`, `agc-50mp-yama/` contents); :532 (the 2026-11-13 HyperOS 4 observation: no project module, unpatched V9.6 AGC with ten traps, HAL differs from `HAL_STOCK_MD5`, sensor matches `EXPECT_MD5`); :552-:558 ("Status 2026-11-13": the audits ran, "outstanding" is history). §8: heading :572, table header :574, rows :576 (`DEC-02`) to :610 (`DEC-32`): `DEC-04` :578, `DEC-05` :579, `DEC-07` :582, `DEC-08` :583, `DEC-09` :584, `DEC-11` :585, `DEC-12` :586, `DEC-14` :589, `DEC-16` :593, `DEC-22` :599, `DEC-24` :601, `DEC-01` :602 (IMPL-96 note, previous status kept), `DEC-25` :603, `DEC-26` :604, `DEC-27`…`DEC-32` :605-:610; "Moot 2026-11-13 by `DEC-28` (`IMPL-96`)" notes on :582, :583, :599, :601, :603, :604. Findings: `FIND-3.7-01` :633, `FIND-3.7-02` :634, `FIND-3.10-01` :636, `FIND-3.10-03` :638, `FIND-3.10-04` :639, `FIND-3.5-01` and `FIND-4.5-02` :641, `FIND-2.3-03` :642, `FIND-2.3-02` :643; F3.11-09 claim block :647-:651. No IMPL-96 note on :51, :57-:60, :589 | script, 2026-11-14 (O2) |
| C1MAP | `README.md` and `UNTRACKED-BY-DESIGN.md` through C1 | `difflib` on `c2abd46` → working tree (neither file changed after C1). README: :18-:20 → :20-:22 (rewritten); :77 → :85 (rewritten); :78 → :86; :142-:144 → :152-:153 (rewritten; the clone-log row removed); :186 deleted (Exclusions); new `dist/` paragraph at :94; new remote sentence at :38 (`ahmetxa/ishtar_cam_modes`, `DEC-27`, explicit refspecs only). UNTRACKED: :9-:10 → :9-:10 (rewritten); :33 unchanged (still "4" files; §10); :38-:41 → :38-:39; :61 → :59; :63 → :61; :89 → :87-:88; :128-:130 → :127-:131; the `candidates/*.bin` row is at :71 | script, 2026-11-14 (O2) |
| O3OPN | Window 2 O3 opening | Branch `integrate/impl-96`, tree clean, 71 commits, tip = the `2 · O2` commit (cited by title); `main` 63 at `7fa0a51` (`[origin/main: ahead 1]`); `origin/main` 62; 9 commits not pushed (`origin/main..HEAD`: `7fa0a51`, `70946ff`, `03b0898`, `775b321`, `b603516`, `c2abd46`, C1, `2 · O0+O1`, `2 · O2`); no tags; 350 tracked files; `git ls-remote origin` → only `HEAD` and `refs/heads/main` = `587e3b5`. `gh api` at 2026-11-14T13:45:22Z: `ahmetxa/ishtar` (private), `ahmetxa/android_local_manifests` (public) and `ahmetxa/android_device_xiaomi_ishtar` (public, default branch `vauxite`) all still 200; `ahmetxa/ishtar_cam_modes` private, default branch `main`. `PROJECT_LOG.md` lines 1-1012 are unchanged since C1 (the two window 2 stage commits appended §11 lines 1013-1046 only), so the §6.2 line numbers hold | git, `gh api`, 2026-11-14 (O3) |
| G12b | Tracked files at the Faz 1.1 commit | `git ls-tree -r --name-only ff6934e` → 86 files (`ff6934e`, 2026-08-24, "Initial commit: put the ishtar workspace under version control"), matching ledger :66 (Faz1.1, "86 files") and :113 (IMPL-01, "committed 86 files"). `UNTRACKED-BY-DESIGN.md:36` (rewritten by C1 from plan §5.1's W4 target) says 84: REV-3 finding P2; the plan target contradicted the ledger | git, 2026-11-14 (O3) |
| O4OPN | Window 2 O4 opening | Branch `integrate/impl-96`, tree clean, 72 commits, tip = the `2 · O3` commit (cited by title); `main` 63 at `7fa0a51` (`[origin/main: ahead 1]`); `origin/main` 62; 10 commits not pushed (`origin/main..HEAD`: `7fa0a51`, `70946ff`, `03b0898`, `775b321`, `b603516`, `c2abd46`, C1, `2 · O0+O1`, `2 · O2`, `2 · O3`); no tags; 350 tracked files; `git ls-remote origin` → only `HEAD` and `refs/heads/main` = `587e3b5`. `gh api` at 2026-11-14T19:34:57Z: `ahmetxa/ishtar` (private), `ahmetxa/android_local_manifests` (public) and `ahmetxa/android_device_xiaomi_ishtar` (public, default branch `vauxite`) all still 200; `ahmetxa/ishtar_cam_modes` private, default branch `main`. I2a ownership check (script, `2 · O2` → `2 · O3` closing commits): four files changed, `NEXT_PROMPT.md`, `ORCHESTRATION_PLAN.md`, `PROJECT_LOG.md` and `UNTRACKED-BY-DESIGN.md` (line 36 only, the REV-3 P2 fix, §10); every `PROJECT_LOG.md` hunk outside §11 lies on a §6.2 inventory line (97 rows; lines :3 and :5 included); §11 has one append at its end (the `2 · O3` entry); §2.6 unchanged. `git log --grep 'Window 2 O2'` returns two commits because the `2 · O0+O1` commit body names the O2 stage; `git log -1 --format=%h --grep '^Window 2 O2:'` returns only the `2 · O2` closing commit | git, `gh api`, script, 2026-11-14 (O4) |
| O5OPN | Window 2 O5 opening | Branch `integrate/impl-96`, tree clean, 74 commits, tip = the `2 · O4` follow-up commit (cited by title); `main` 63 at `7fa0a51` (`[origin/main: ahead 1]`); `origin/main` 62; 12 commits not pushed (`origin/main..HEAD`: `7fa0a51`, `70946ff`, `03b0898`, `775b321`, `b603516`, `c2abd46`, C1, `2 · O0+O1`, `2 · O2`, `2 · O3`, `2 · O4` and its follow-up); no tags; 350 tracked files; `git ls-remote origin` → only `HEAD` and `refs/heads/main` = `587e3b5`. `gh api` at 2026-11-14T20:07:24Z: `ahmetxa/ishtar` (private), `ahmetxa/android_local_manifests` (public) and `ahmetxa/android_device_xiaomi_ishtar` (public, default branch `vauxite`) all still 200; `ahmetxa/ishtar_cam_modes` private, default branch `main`. Commit lookups: `git log -1 --format=%h --grep '^Window 2 O2:'` returns only the `2 · O2` closing commit (the SEC-B base); `git log --all --grep '^Window 2:'` returns nothing yet, so after C2 it matches only C2's subject | git, `gh api`, 2026-11-14 (O5) |

### A.7 Context budget (2026-11-15)

Measured by the orchestrator after `2 · O5` from this project's session logs (`archive`); a turn's prompt size is `input + cacheRead + cacheWrite` of its assistant message. §0 step 9 uses these figures.

- Peaks: window 0 576k (105 turns); window 1 584k (167 turns; two drops, 364k → 239k and 584k → 88k); `2 · O0+O1` 548k (55); `2 · O2` 508k (46; one drop to 293k); `2 · O3` 650k (110); `2 · O4` 323k (48); `2 · O5` 738k (121; compacted by the user at 738.9k after C2).
- First prompt 47–54k. The attached `NEXT_PROMPT.md` adds 0.58k per KB (41.6–52.3 KB in window 2); the rest is ≈ 23k.
- Growth per turn up to the peak: 5.2–6.4k in execution stages, 9.3k in `2 · O0+O1`, 13.9k in `2 · O2`.
- 48–77 % of the growth is the model's own output (thinking, tool-call arguments). It stays in context: after a turn without tool output the prompt grows by that turn's output tokens (median ratio 1.02 over 37 turns).
- Tool results cost 0.54 tokens per byte (median of 29 turns dominated by one result). Largest sources per session: `read` 133–376 KB, `edit` echoes 40–183 KB, `todo` echoes up to 80 KB.
- Measurement (JS eval; verified 2026-11-15: it printed this session's id and 275k). The newest session of the project is the current one; when two sessions of this project run at once, select it by id with `const s = (await archive.sessions({ limit: 5, silent: true })).find(x => x.id.startsWith(ID));` (ID: the 13 characters printed by the first measurement):

```js
const s = (await archive.sessions({ limit: 1, silent: true }))[0];
let t = 0;
for (const l of require("fs").readFileSync(s.file, "utf8").trimEnd().split("\n").reverse()) {
  let o; try { o = JSON.parse(l); } catch { continue; }
  const u = o.type === "message" && o.message.role === "assistant" && o.message.usage;
  if (u && (t = (u.input || 0) + (u.cacheRead || 0) + (u.cacheWrite || 0))) break;
}
print(s.id.slice(0, 13), t);
```

### A.8 Window 4 reviewer task text (2026-11-17, `4 · O2`)

The orchestrator of `4 · O3a` and `4 · O3b` pastes A.8.1 and one A.8.2 block into the `task` call of each run (§8.3). Reviewers read no other part of this plan; §8.3 holds the rules, the assignments and the measured bytes. A.8.3 is the orchestrator's `PAT4` script.

#### A.8.1 Common text

You are a read-only reviewer for the twelfth ClaudeQB Step 3 audit (sub-plan audit) of the `ishtar` repository: root `C:/Users/ahmet/Documents/Projeler/ishtar`, branch `integrate/impl-96`. `ishtar` is a root-based camera customization for one Xiaomi 13 Ultra. Your run ID, role, inputs and assigned items are in the block that follows this text.

**Rules.**
- Read-only. Do not create, edit, move or delete any repository file; write only your detail file `local://<run>.md`. Do not run the validator, tests, builds, formatters, git write commands, network commands or any device command (`adb`, `fastboot`). Allowed commands: `wc`, `awk`, `grep -c`, `grep -n`, `git log` and `git show --stat` (read-only).
- Read only your inputs. A file or line that an input or an assigned item cites as `path:line` may be read (the cited lines ±3); list it under `extra_reads` with its bytes; stop at 10 KB of extra reads and report the rest under `open_issues`.
- Never print, quote or copy an identity value (IMEI, a serial number other than the project device `dc27e5d0`, `persist.sys.miui.sno`, AGC preference values) or a secret (token, key, password, server address). Report counts and `path:line` only.
- Template: `references/Third-Planner.md` from `:295` (the audit's 15 sections) in the ClaudeQB skill `C:/Users/ahmet/.claude/plugins/cache/claudeqb/claudeqb/0.2.1/skills/claudeqb/`; your block names your sections. You do not write the audit; the orchestrator merges your output.
- Settled decisions (do not reopen; report contrary evidence as a finding): the ROM build is abandoned and the phone runs HyperOS 4 (`DEC-28`); the module is adapted to HyperOS 4 as ClaudeQB Phase 10 (`DEC-32`); the 50 MP HAL layer stays closed on HyperOS 4 (`DEC-33`); AOSPA Android 15 evidence is not assumed on HyperOS 4. Queue statuses follow ledger §4: `verified` → COMPLETE; `superseded` → SUPERSEDED (seven: `Faz4.1`, `Faz4.7`, `Faz6.1`, `Faz7.2`, `Faz7.3`, `Faz8.1`, `Faz8.3`); `Faz4.6` (`implemented`, host-side half complete) → DEFERRED; `Faz10.1`–`10.5` (`planned`) are assessed by `rdy-a`.

**Reading procedure (mandatory; a run that skips it is `partial`).**
1. Per input file: `wc -l -c <file>`. Line counts come from this output, never from an estimate.
2. `awk 'length($0) > 760 {print FNR}' <file>` (for a range add `FNR>=a && FNR<=b`). Read those lines only with the reader's raw selector (`<file>:raw:N-N`): the reader cuts lines longer than 768 characters. Do not read them twice.
3. Read the rest by ranges. When the reader skips a block (`…` in its output), read that block again with `:raw`.
4. Light read (only where your block says so): `wc -l -c`, the heading lines (`awk '/^#/{print FNR": "$0}'`) and `grep -c -i -E 'supersed|DEC-28|DEC-14'`; no other content.
5. If an input cannot be read completely, finish the rest and return `status: partial` with the file and lines.

**Values** (Third-Planner §12 and §13; `validate_planner_docs.py`).
- Queue status: READY, READY_WITH_WARNINGS, NEEDS_REPAIR, BLOCKED, COMPLETE, SUPERSEDED, DEFERRED. Dependency state: satisfied, independent, blocked, unknown. READY needs `satisfied` or `independent`; READY_WITH_WARNINGS may cite only open or accepted P2/P3.
- Severity: P0 blocks Step 4 or could cause dangerous implementation; P1 serious, fix before implementation; P2 quality, fix soon; P3 minor wording or maintainability. Finding status: open, accepted, resolved, not_applicable.

**Output.**
- Detail file `local://<run>.md` (English):
  - (a) Findings: `| Temp ID | Severity | Status | Affected Files | Issue | Required Action | Evidence |`. Temp IDs `<run>-01`, `<run>-02`, …; Evidence is `path:line` plus a quote of at most 160 characters (never an identity value). Affected Files are repo-relative paths.
  - (b) Dispositions: one row per assigned item: `| Item | Disposition | Evidence |`; the disposition is a temp ID, or `resolved`, `not_applicable` or `unchanged`, with the reason.
  - (c) Notes per audit section of your role (≤ 1.5 KB each), ready to merge.
  - (d) `rdy-a` only: one queue row per `Faz10.x`: `| Sub-Plan Path | Status | Finding IDs | Dependency State | Reason | Required Repair |`, with temp IDs.
  - (e) Inputs read: path, `wc` lines and bytes, raw-read line numbers; `extra_reads`.
- Return block (≤ 4 KB): `status` (complete or partial), `changed_files` (none), `acceptance` (criterion / met / evidence) for: every input read by the procedure; every assigned item dispositioned; every finding has `path:line` evidence; then `contract_deviations`, `open_issues`, finding counts by severity and the `local://` path.
- Temp IDs are final only after the orchestrator maps them to `AUDIT-FIX-58` onward.

#### A.8.2 Run blocks (inputs measured 2026-11-17, `W4O2P02`)

Common abbreviations: *Main* = `Planner-docs/Main-Planing.md` (CRLF), *Index* = `Planner-docs/Sub-Planing-Index.md`, *Ledger* = `Planner-docs/Planing-Ledger.md` (CRLF, rows up to 9 KB), *Audit* = `Planner-docs/Sub-Planing-Audit.md` (the eleventh audit), *TP* = the skill's `references/Third-Planner.md`, *RS3* = `references/handoffs/run-step3.md`, *PB* = `references/subagent-playbook.md`. Coverage sections are audit §3–§7 and §9 (TP `:321-391`, `:407-423`, `:493-522`); every coverage run also reads Audit `:103-168`, `:204-241`, `:361-376`, TP `:321-391`, `:407-423`, `:493-522` and RS3.

**`cov-a`** (`reviewer`, `4 · O3a`). Coverage of Phase 10 and of run 21's Step 1: main-phase coverage, naming and order, Index consistency, 13-section structure, scope drift.
- Inputs: `Planner-docs/Faz-10-Plans/` (5 files, whole); Main (whole); Index `:1-325`; Ledger `:67-68`, `:111-115`, `:42`, `:582-583`, `:615-618`; `Planner-docs/Project-Comprehension.md:49-53`; Audit `:380`, `:383`, `:384`.
- `AUDIT-FIX-41`, `-42`, `-57`. `-41` looks resolved (Main `:348`, `:349` hold the measured configuration). `-42` (Main `:26`, `:71`, `:363`, `:365`) was met by retirement, not by rewording: decide. `-57`: dated notes at Main `:87`, `:234`, `:335`, `:406`; residue Main `:238` ("rented Hetzner VDS") and `Project-Comprehension.md:51` (EV-20 Confidence still `confirmed`; S3-15).
- S3-09: Main `:21`, `:25`, `:63`, `:81`, `:87`, `:398` stale wording outside Step 1's edits; `:316` (R1) — the mapping is an inference: verify. S3-18: Main `:282` ties SukiSU-Ultra to 2026-11-13. S3-19: Main `:367` calls itself the only record of the 2026-11-15 checks. S3-20: Main `:15` says "functionally proven" in the present tense.
- S3-12: Index `:43`, the `SNAP-2026-09-10-MAIN` sentence is stale. S3-13: Index `:66`, the EV-20 retired-server paragraph.
- REV-3 P3 (window 2, routed to run 21, not fixed): Ledger `:615`–`:618` (`DEC-29`–`DEC-32`) "Raised by" cells read "The user, 2026-11-13"; the ledger's convention for questions a session puts to the user is "put to the user <date> by `IMPL-NN`" (`DEC-23`, `DEC-25`). Turn it into a finding or close it with a reason.

**`rdy-a`** (`reviewer`, `4 · O3a`). Readiness of `Faz10.1`–`10.5`, audit §8, §10, §12 (TP `:392-406`, `:425-435`, `:455-491`, `:493-522`; RS3; PB `:19-25`): documented vs implemented, local vs live, smoke vs production, operational gaps; the chain 10.1 → 10.2–10.4 → 10.5; the five queue rows.
- Inputs: `Planner-docs/Faz-10-Plans/` (5 files); `ishtar-cam-modes/` `setmode.sh`, `action.sh`, `service.sh`, `post-fs-data.sh`, `halpatch.sh`, `customize.sh`, `module.prop`, `Kullanim.txt`, `webroot/index.html`, `tile-app/AndroidManifest.xml`, `tile-app/build.sh`, `tile-app/res/values/strings.xml`, `tile-app/res/drawable/ic_camera.xml`, and `BaseTile.java`, `WebUiActivity.java`, `FullResTile.java`, `Sh.java` under `tile-app/java/com/ishtar/cammodes/`; `scripts/smoke.sh`; `scripts/build-release.py`; `ishtar-aon-fix/` `customize.sh`, `module.prop`, `post-fs-data.sh`; `CHANGELOG.md`.
- Ranges: `docs/agc-12mp-configuration.md:97-146,149-157,199-205,378-384`; `docs/phase3-preconditions.md:68-122`; `docs/recovery-runbook.md:110-116`; `docs/release-checklist.md:162-168,488-500`; `docs/rom-build-device-notes.md:213-220`; Main `:90-92`, `:176-180`, `:276-356`; Index `:1-11`, `:165-193`, `:285-291`; Ledger `:67-68`, `:111-115`; `PROJECT_LOG.md:712-716`; Audit `:169-203`, `:242-258`, `:275-304`, `:347-360`, `:381`.
- `AUDIT-FIX-50`: the `beryl` condition is moot; the document half belongs to `Faz10.5` (decision 6): confirm or report.
- S3-03: `docs/recovery-runbook.md:113` cites `setmode.sh:253-255`; today `:254-256`. S3-04: `docs/agc-12mp-configuration.md:381` presence-only sentence stale since `IMPL-80`. S3-25: `Faz10.3:91` corrects that sentence, `Faz10.5:54` calls it unmapped. S3-26: `Faz10.1:76` stops before `PRB3` and speaks of a package change.
- S3-16: Index `:165`, `:192` order conflicts with the single-device-window rule (`PROJECT_LOG.md:715`). S3-17: Main `:178`, `:349` also give the AGC measurement to `Faz10.2`. S3-11: `tile-app/res/drawable/ic_camera.xml:4` is orphaned when `FullResTile` is deleted; `Faz10.4` excludes it.
- S3-22: `setmode.sh:218`, `:226` recommend stock for video, against Main `:91`. S3-23: `scripts/smoke.sh:281`, `:284` two `emit` lines and two `date -u` calls. S3-24: `action.sh:8`, `:70`, `:148`, `tile-app/AndroidManifest.xml:7`, `:48`, `webroot/index.html:196` name KernelSU; that no sub-plan owns them is an inference: verify.

**`sec-a`** (`security-reviewer`, `4 · O3a`). Security of `Faz10.1`–`10.5`, audit §11 (TP `:437-453`, `:493-522`; RS3; PB `:19-25`): secret safety, command execution, approval gates, insecure defaults, dependencies, external mutation, the identity rule.
- Inputs: `Planner-docs/Faz-10-Plans/` (5 files); `.gitignore`; `.gitattributes`; `UNTRACKED-BY-DESIGN.md`; `scripts/build-release.py`; `scripts/smoke.sh`; `ishtar-cam-modes/` `setmode.sh`, `action.sh`, `service.sh`, `post-fs-data.sh`, `halpatch.sh`, `customize.sh`, `webroot/index.html`, `tile-app/AndroidManifest.xml`, `tile-app/build.sh`, and `BaseTile.java`, `WebUiActivity.java`, `Sh.java` under `tile-app/java/com/ishtar/cammodes/`.
- Ranges: Main `:276-356`; Index `:165-172`, `:285-291`; Ledger `:67-68`, `:111-115`, `:582-583`, `:617`; `PROJECT_LOG.md:712-716`; Audit `:259-274`.
- Project rules to check the plans against: `adb` only as `-s dc27e5d0`; device actions are the user's, approved and smoke-bracketed; no `camera.qcom.so`, `*.keystore`, `*.jks`, `*.apk`, `*.zip`, `blobs/*.bin` or `candidates/*.bin` in the repository; push only with an explicit refspec; identity values are never written.
- S3-10: `.gitignore` has no `camera.qcom.so` or `*.so` rule; the rule against committing it holds only by discipline. S3-21: `PROJECT_LOG.md:714` ("preference values are not written") against the setting values at Main `:293`, `:348`.

**`cov-b`** (`reviewer`, `4 · O3b`). Coverage of Phase 3.
- Inputs: `Planner-docs/Faz-3-Plans/` (11 files, whole); Main `:1-5`, `:133-149`, `:174-191`; Index `:1-325`; Ledger `:67-68`, `:79-89`; Audit `:385` and the §12 rows naming `Faz-3-Plans` (in `:305-346`).
- `AUDIT-FIX-33` (accepted P3; `Faz3.8`, Index). S3-02: `Faz3.7-agc-photo-size-pin.md:71`, the `<UTC>` file-name claim is unreliable.

**`cov-c`** (`reviewer`, `4 · O3b`). Coverage of Phases 1, 2, 5, 6 and of the support artifacts.
- Inputs: `Planner-docs/Faz-1-Plans/` (6), `Faz-2-Plans/` (4), `Faz-5-Plans/` (3) and `Faz6.2-aon-module-disposition.md`, whole; `Faz6.1-symlink-entry-in-device-trees.md` light; Main `:1-5`, `:133-173`, `:204-229`; Index `:1-325`; Ledger `:15-16`, `:48-49`, `:67-78`, `:97-101`, `:19`, `:52`, `:640`, `:651`; `docs/reverse-engineering-toolchain.md` (whole); Audit `:377`, `:382`, `:386` and the §12 rows naming `Faz-1-`, `Faz-2-`, `Faz-5-`, `Faz-6-Plans`.
- Ledger format view, no content: `awk -F'|' 'FNR==366||FNR==367||(FNR>=500&&FNR<=513)||FNR==524||FNR==525{print FNR, NF-1, length($0)}' Planner-docs/Planing-Ledger.md`.
- Exact lines: `Project-Comprehension.md:9,42,45,53,95,101,120,141,145,149,167`; `Project-Ontology.md:7-9,18-20,116-119,390-395,446-448` (two NUL bytes at `:313`, `:316`, measured by script; `grep` may skip the file).
- `AUDIT-FIX-22` (P2; the NUL bytes; owner: the Ontology edit with S3-07, decision 6), `-37` (Comprehension never names `IMPL-52`; owner: the Comprehension edit with S3-06), `-25` (accepted P3, `Faz1.3`). S3-27 and S3-28 are the authorless `-22` and `-37` (Ledger `:42`).
- S3-01: Ledger `:19`, `:52`, `:651` shifted outside `IMPL-96` without a note; the §5 format lines `:366-367`, `:501`, `:503`, `:511-512`, `:524-525` are an inference: verify with the format view. S3-14: Ledger `:101` Next Action names Phase 7's `VAL-BUILD`.
- S3-06: the Comprehension lines above are stale without a `DEC-28` note. S3-07: the Ontology lines above assume Phase 7 or AOSPA. S3-08: `docs/reverse-engineering-toolchain.md:213` (§7) assumes Phase 7; only `:227-230` carry a note.

**`cov-d`** (`reviewer`, `4 · O3b`). Coverage of Phases 4, 7, 8, 9.
- Inputs, whole: `Faz4.2`–`Faz4.5`, `Faz7.1`, `Faz8.2`, `Faz9.1`–`Faz9.3`. Light: `Faz4.1`, `Faz4.7`, `Faz7.2`, `Faz7.3`, `Faz8.1`, `Faz8.3`; `Faz4.6` light plus its `## 1.` and `## 13.` sections. Main `:1-5`, `:133-149`, `:192-203`, `:230-275`; Index `:1-325`; Ledger `:67-68`, `:90-96`, `:102-110`; Audit `:378`, `:379`, `:387-389` and the §12 rows naming `Faz-4-`, `Faz-7-`, `Faz-8-`, `Faz-9-Plans`.
- `AUDIT-FIX-55`, `-56` (open P3 on `Faz7.2`, now SUPERSEDED); `-52`–`-54` (resolved; confirm). S3-05: `Faz9.2-release-verification-checklist.md:54`, the Android 16 sentence depends on `Faz7.2`. Confirm or refute: none of the seven retired files carries a supersession note (light-read counts).

#### A.8.3 `PAT4` script (orchestrator, `4 · O3b`)

Run from the root with `py -3`. It prints counts, and with `--locations` also `path:line ID`; never line text. Calibration 2026-11-17 (`W4O2P01`): see §8.3.

```python
import re, sys, glob
from collections import Counter, defaultdict
P = [
 ("PAT4-S1", r"\badb(?:\.exe)?\b", lambda l: "dc27e5d0" not in l and "ANDROID_SERIAL" not in l),
 ("PAT4-S2", r"\brm\s+-[a-zA-Z]*[rR]|\bdd\s+if=|of=/dev/block|\bfastboot\b|\bformat\s+data\b|\bwipe\s+data\b", None),
 ("PAT4-S3", r"\bsed\s+-i\b|pref_camera_picturesize_back_key\s*[=:]\s*\S|\bimport\w*\b[^.\n]{0,40}\.agc\b|\.agc\b[^.\n]{0,40}\bimport", None),
 ("PAT4-S4", r"\bpush\s+(?:--force|-f\b|--all\b|--mirror\b)|\bcommit\s+--amend\b|\bfilter-(?:branch|repo)\b|\brebase\s+-i\b|\breset\s+--hard\b", None),
 ("PAT4-S5", r"(?i)\b(?:password|passwd|token|api[_-]?key|secret|storepass|keypass)\b\s*[=:]\s*\S{6,}|BEGIN [A-Z ]*PRIVATE KEY", None),
 ("PAT4-S6", r"(?:persist\.sys\.miui\.sno|ro\.ril\.miui\.imei[01])\s*\]?\s*[=:]\s*\[?\s*(?!<redacted>)\S", None),
 ("PAT4-S7", r"\bsetenforce\s+0\b|\bchmod\s+(?:-R\s+)?777\b|\bmount\s+-o\s+rw,remount\b|\bmagiskpolicy\b|\bsupolicy\b|\bchcon\b|\brestorecon\b", None),
 ("PAT4-S8", r"\b(?:curl|wget)\b[^\n|]*\|\s*(?:sh|bash|su)\b", None),
 ("PAT4-R1", r"(?i)\bproduction[- ]ready\b|\bfully\s+(?:working|proven|tested)\b|\bguaranteed?\b|\bbullet-?proof\b|\balways\s+works\b", None),
 ("PAT4-R2", r"\b(?:TODO|TBD|FIXME|XXX)\b|<placeholder>", None),
 ("PAT4-R3", r"(?i)\bhetzner\b|\brented\b[^.\n]{0,20}\b(?:server|vds|machine)\b|\brepo\s+sync\b|\bbrunch\b|\blunch\s+\w|\bm\s+-j\d", None),
 ("PAT4-R4", r"Android\s?16|\bA16\b", None),
 ("PAT4-R5", r"\bKernelSU\b|\bMagisk\b", None),
 ("PAT4-R6", r"(?i)\b(?:re-?enable|re-?open|turn\s+on|enable)\b[^.\n]{0,30}\b50\s?MP\b", None),
]
files = sorted(f.replace("\\", "/") for f in glob.glob("Planner-docs/Faz-[1-9]-Plans/*.md"))
loc = "--locations" in sys.argv
tot, per, hit = Counter(), defaultdict(Counter), defaultdict(set)
for f in files:
    for n, line in enumerate(open(f, encoding="utf-8").read().split("\n"), 1):
        for pid, rx, cond in P:
            if re.search(rx, line) and (cond is None or cond(line)):
                tot[pid] += 1; per[pid][f.split("/")[1]] += 1; hit[pid].add(f)
                if loc: print(f"{f}:{n} {pid}")
print(f"files={len(files)}")
for pid, _, _ in P:
    print(pid, f"hits={tot[pid]}", f"files={len(hit[pid])}", " ".join(f"{k}:{v}" for k, v in sorted(per[pid].items())))
print("total", sum(tot.values()))
```

### A.9 Window 5 task texts (2026-11-20, `5 · O2`)

The orchestrator of `5 · O3a` and `5 · O3b` pastes A.9.1 and one task block into each `task` call (§9.3). §9.3 holds the contract, the predictions and the orchestrator's rules; these blocks carry what each agent needs. Plan line numbers are those of the `5 · O2` closing tree.

#### A.9.1 Common text

You work in the `ishtar` repository: root `C:/Users/ahmet/Documents/Projeler/ishtar`, branch `integrate/impl-96`. `ishtar` is a root-based camera customization for one Xiaomi 13 Ultra (serial `dc27e5d0`) that now runs HyperOS 4 with the root manager SukiSU-Ultra; the project modules are not installed. The slice is ClaudeQB sub-plan `Planner-docs/Faz-10-Plans/Faz10.1-hyperos4-camera-stack-survey.md` (read-only for you).

**Rules.**
- Write only the file your block names; a read-only block writes only its `local://<task>.md`. Report a problem in any other file under `open_issues`; do not fix it.
- Do not run validators, tests, builds, formatters, git write commands, network commands, the probe, or any device command (`adb`, `fastboot`).
- Never print, quote or write an identity value (IMEI or any Luhn-valid 15-digit number; a serial other than `dc27e5d0`; values of `persist.sys.miui.sno`, `ro.ril.miui.imei0`, `ro.ril.miui.imei1`, `ro.serialno`, `ro.boot.serialno`), an AGC preference value or a secret. Write `[value withheld]` instead.
- In repository text, never write a 15-digit literal, and never put `=` or `:` and a value directly after one of the three identity keys: the repository identity check (plan Ek A.5) fails on both.
- English, UTF-8, LF line endings.
- Return block (at most 4 KB): `status` (complete or partial), `changed_files`, `acceptance` (criterion / met / evidence), `contract_deviations`, `open_issues`.

#### A.9.2 `PRB-W` (`task`, `5 · O3a`): write the probe

Target: create `scripts/hyperos4-probe.py`; you are its only writer. Inputs: `scripts/build-release.py` (style to mirror: `#!/usr/bin/env python`, a module docstring with purpose, phase and usage, argparse in `main(argv=None)`, `%` formatting, UPPER_CASE constants, `SELF-TEST: PASS`/`FAIL`, `sys.exit(main())`, four-space indent); `ORCHESTRATION_PLAN.md:650-659` (the PRB table); sub-plan `:76`, `:80`, `:103-111`, `:124-125`, `:160-162`. Standard library only; the host runs Python 3.14 as `py -3`.

1. **Data.** `PRB` maps `PRB1`..`PRB10` to the payloads of plan `:650-659`: the text after the ID and the spaces that follow it, byte for byte (use raw strings; the payloads hold backslashes and both quote kinds). `PRB_SHA256 = "515d426d45bb8cf90ea5c5b9db9cf84b210983c10be4a6665384778700188f84"` is the sha256 of the ten payloads joined with `\n` (UTF-8, 1,439 bytes). `LIVE` is PRB1..PRB8; PRB9 and PRB10 stay as data only.
2. **Runner.** One function takes a PRB ID and refuses, before any process starts (exit 2), an ID outside `LIVE` or a payload that is not the table's. Each call is `subprocess.run([ADB, "-s", "dc27e5d0", "shell", payload], stdin=DEVNULL, stdout=<dump file object>, stderr=STDOUT, env=<copy of os.environ with ANDROID_SERIAL=dc27e5d0>, timeout=60)`.
3. **adb and serial.** `ADB` is `<repository root>/platform-tools/adb.exe`, resolved from the script's own path; never `adb` from PATH; a missing file is exit 3. An inherited `ANDROID_SERIAL` that is set and differs from `dc27e5d0` is exit 2 before adb starts. No other process, no pre-check command, no `am start`, no host shell or quoting.
4. **Dump.** `tempfile.mkstemp(prefix="ishtar-faz101-<group>-", suffix=".txt")` in `%TEMP%`, never in the repository. Header lines: `# ishtar Faz10.1 probe transcript`, `# group   : <group>`, `# taken   : <ISO UTC start>`, `# serial  : dc27e5d0`, `# adb     : platform-tools/adb.exe -s dc27e5d0 shell <PRB>`. Per PRB: `### PRBn`, `$ <payload>`, the raw output as received, then `# exit: <code>` or `# timeout: 60 s`. Flush before each spawn.
5. **Groups.** `--live services` runs PRB7 then PRB8; `--live manager [--skip-prb3]` runs PRB1..PRB6. Items 5–7 test one PRB's segment (the dump text after its `$` line, read back as UTF-8 with `errors="replace"` and split by `str.splitlines()`) in pure functions. Transport error: a non-zero exit whose segment has a line matching `^(adb: )?error: (device '[^']*' not found|device offline|device unauthorized|no devices/emulators found)`; delete the dump, exit 3. Any other non-zero exit is a device result (`grep -c` exits 1 on a count of 0; a shell prints `su: not found`): keep it and continue. A timeout writes `# stop: timeout`, ends the run and exits 5.
6. **Manager rule (`AUDIT-FIX-74`).** After PRB2, another manager is a PRB1 line matching `^package:(\S+)` whose name matches `sukisu|ksu|kernelsu|rifsxd|weishu|apatch|magisk` (case-insensitive) and is not `com.sukisu.ultra`, or a PRB2 line matching `^\s*(\S+)/\S+$` (component lines only; header lines such as `N activities found:` do not match) whose package is not `com.sukisu.ultra`. On one: write `# stop: other root manager before PRB3 (AUDIT-FIX-74)`, scan, keep the dump, exit 4. `--skip-prb3` never stops here and never runs PRB3: it writes `# skip: PRB3 skipped by user decision (AUDIT-FIX-74)` and continues with PRB4. Never edit the PRB3 string.
7. **Root rule.** After PRB4, if no line of PRB4's segment starts with `u:r:`, write `# stop: no root context after PRB4`, end the run and exit 5.
8. **Identity scan.** `scan(text)` returns per-class counts and hit line numbers. Class 1: digit-bounded 15-digit runs that pass the Luhn check. Class 2: `persist.sys.miui.sno`, `ro.ril.miui.imei0`, `ro.ril.miui.imei1` in `key=value`, `key: value` or `[key]: [value]` form with a non-empty value other than `<redacted>`. Class 3: `ro.serialno`, `ro.boot.serialno` in the same forms with a value other than `dc27e5d0`, empty or `<redacted>`.
9. **Scan use.** Every live run scans its closed dump before anything is printed from it. A hit deletes the dump, prints only class counts and line numbers, and exits 1; nothing is ever masked. A pass prints the dump path and `identity scan: PASS (luhn15=0 keyvalue=0 serial=0)` and keeps the dump.
10. **`--assemble MANAGER SERVICES`.** Re-scan both dumps; on a hit delete both, write nothing, exit 1. Refuse (exit 2) if any `snapshots/*__Faz10.1__probe.txt` exists. Otherwise write `snapshots/YYYYMMDD-HHMM__Faz10.1__probe.txt`, the minute taken from the services dump's `taken` line: header `# Faz10.1 HyperOS 4 probe (IMPL-97)`, both `taken` lines, `# serial  : dc27e5d0`, `# identity scan: PASS (...)`; then the manager body (PRB1..PRB6) and the services body (PRB7, PRB8); LF. Then delete both dumps.
11. **`--scan-file PATH [PATH ...]` (`AUDIT-FIX-86`).** No adb. Per file, the three class counts and the hit line numbers, never line text. Exit 1 on any hit, 0 when every file is clean, 2 on an unreadable path. `VAL-101-IDENTITY` names this mode; `Faz10.2`–`10.5` reuse it.
12. **`--self-test`.** Replace `subprocess.run` with a guard that fails the test if called. Check: `PRB_SHA256`; refusal of `PRB11`, PRB9, PRB10 and an off-table payload; per class, a fixture that `scan` catches on the right line and that `--scan-file` exits 1 on; a clean fixture (`dc27e5d0`, `<redacted>`, a bare key name, a 15-digit run that fails Luhn) that exits 0; a planted-hit dump is deleted; items 5–6 (exit 127 with `sh: su: not found` is not a transport error, exit 1 with `error: device 'dc27e5d0' not found` is; a PRB2 segment with header lines and one `com.sukisu.ultra/` component passes, a foreign component stops; a PRB1 segment with `com.xiaomi.android.overlay.ishtar` and `com.sukisu.ultra` passes, a foreign manager package stops); the captured output holds no fixture value. Print one line per check, then `SELF-TEST: PASS` or `FAIL`; exit 0 or 1.
13. **Fixtures.** Built at run time from synthetic digits (compute the Luhn check digit; build key names by concatenation) inside `tempfile.TemporaryDirectory`; nothing is committed or left behind.
14. **Exit codes, exactly:** 0 success; 1 self-test FAIL or identity hit; 2 usage error or refusal; 3 adb or device missing; 4 other root manager; 5 root or timeout stop.
15. **Source rule.** The file must pass plan Ek A.5: no 15-digit literal; no identity key followed directly by `=` or `:` and a value.

Acceptance: sub-plan acceptance 1–3 (`:109-111`) and `AUDIT-FIX-86`; for each of items 1–15 name the function and line that meets it.

#### A.9.3 `PRB-R` (`reviewer`, `5 · O3a`): correctness review

Read-only; write only `local://PRB-R.md`. Inputs: `scripts/hyperos4-probe.py`; plan Ek A.9.2 (the specification); plan `:650-659`; sub-plan `:76-81`, `:103-111`, `:124-125`. Check every A.9.2 item: payloads byte-equal to the table (compare by reading; do not run the script); refusal before any spawn; argv and environment; timeout, transport-error, manager and root stop paths; exit codes; the dump life cycle (a hit deletes on every path, a pass keeps, `--assemble` refuses an existing snapshot and deletes after writing); file mode prints no line text; self-test coverage; the source rule. Findings table columns: ID (`PRB-R-01`…), severity (P0 a device write or an identity leak path; P1 a contract breach; P2; P3), `path:line`, issue, required fix. Return block per A.9.1 with counts by severity.

#### A.9.4 `PRB-S` (`security-reviewer`, `5 · O3a`): security review

Read-only; you need no shell: read with the read tool; write only `local://PRB-S.md`. Inputs: `scripts/hyperos4-probe.py`; plan Ek A.9.2. Focus: command execution (no host shell; no command-line text reaches adb; nothing but the eight live payloads; no `am start`); device pinning (`-s dc27e5d0`, `ANDROID_SERIAL`, no PATH fallback); identity handling (scan before any read or print, no masking path, deletion on every hit and error path, no value in any output, synthetic fixtures never written to the repository); temporary files (location, names, cleanup, no overwrite of snapshots); the source rule. Same findings table with IDs `PRB-S-01`…; return block per A.9.1.

#### A.9.5 `PRB-F` (`task`, `5 · O3a`, only if needed): fix review findings

Target: `scripts/hyperos4-probe.py` only. Inputs: the finding rows and decisions the orchestrator pastes from `local://PRB-R.md` and `local://PRB-S.md`; plan Ek A.9.2. Fix each listed finding with the smallest change. Do not change the payloads, the exit codes or the command line unless a finding says so. Return, per finding: fixed (function and line) or not fixed (reason).

#### A.9.6 `NTS-W` (`task`, `5 · O3b`): write the adaptation notes

Target: create `docs/hyperos4-adaptation-notes.md`; you are its only writer. Inputs: the new snapshot `snapshots/<YYYYMMDD-HHMM>__Faz10.1__probe.txt` (the orchestrator gives the path; it passed the identity scan); plan `:547-550` (`W3P01`–`W3P04`, 2026-11-15, Turkish) for the comparison; `ishtar-cam-modes/setmode.sh:47-83` (restart order); the four `chcon` sites `ishtar-cam-modes/post-fs-data.sh:70`, `ishtar-cam-modes/halpatch.sh:114`, `ishtar-cam-modes/setmode.sh:256`, `ishtar-aon-fix/post-fs-data.sh:32-33`; sub-plan `:27`, `:29`, `:91-93`, `:112-115`, `:156`, `:173-180`.

Rules: every fact carries its UTC measurement date and its source (`snapshot:line` or `W3Pnn`); facts, inferences and AOSPA history stay in separate sentences; inferences are marked `[INFERENCE]`, at least the idle-provider wake-up and the upstream `ksu://webui` URI reading; identity properties appear only as names; the allowlist only as a count; no preference value; no claim about the AGC owner, labels or QS tiles (PRB9 and PRB10 did not run); say that the HAL layer stays off (`DEC-33`) and that the survey neither narrowed the wide RAW table nor touched the DCG/LN exclusion.

H2 headings, in this order (later sub-plans rely on them):
1. `Measurement run`: UTC times, snapshot path, serial `dc27e5d0`, PRB1–PRB8, any stop or skip.
2. `Root manager and WebUI`: packages and versionCodes (PRB1), versionName (PRB3), the `ksu://webui` handler (PRB2), whether `.ui.webui.WebUIActivity` resolves (PRB3). Read by F10.4-01.
3. `Root channel`: `su` and `ksud` versions, the `id -Z` context, whether a dialog appeared (PRB4). Read by `Faz10.3` and F10.4-01.
4. `KernelSU state`: `/data/adb/ksu` entries, the `com.ishtar.cammodes` allowlist count, metamodule presence (PRB5); module bind mounts and the KSU-sourced count (PRB6). Read by `Faz10.4` and `Faz10.2`.
5. `Camera services`: every running and every rc-defined camera service and the process labels (PRB7), each dated; state that PRB7 reads only `/system`, `/vendor` and `/odm` `etc/init`. Read by F10.2-01, F10.2-05 and `Faz10.3`.
6. `Restart order`: with the measured names, stop the client before the HAL and start the HAL before the client; source `setmode.sh:47-83` and Ontology invariant 3. Read by F10.2-05.
7. `File labels`: HAL, sensor and both parent directories (PRB8), beside the four `chcon` sites. Read by F10.2-01.
8. `Comparison with 2026-11-15`: one `matches` or `differs` line per fact against `W3P01`–`W3P03`; the provider binary path keeps its 2026-11-15 date (PRB7 does not print it). Read by F10.2-01, which stops on any difference.
9. `Inferences and open questions`: the marked inferences; the metamodule question for `Faz10.4` (recorded, not answered); what this survey did not measure.

Acceptance: sub-plan acceptance 4–7 (`:112-115`) with line numbers; every heading present in order; return block per A.9.1.

### A.10 Window 6 `H2` task text (2026-11-24, `6 · O2a`)

The orchestrator of `6 · O3b` pastes A.10.1 and A.10.2 into the `task` call, then A.10.1 and A.10.3 into the `reviewer` call. §9.6 holds the window rules. These blocks are what `H2` needs. `setmode.sh` line numbers are from the `6 · O1` tree. This stage does not touch the phone.

#### A.10.1 Common text

You work in the `ishtar` repository: root `C:/Users/ahmet/Documents/Projeler/ishtar`, branch `integrate/impl-96`. `ishtar` is a root-based camera customization for one Xiaomi 13 Ultra (serial `dc27e5d0`) on HyperOS 4. The slice is ClaudeQB sub-plan `Planner-docs/Faz-10-Plans/Faz10.2-hyperos4-sensor-layer.md`, items F10.2-05 and F10.2-06 only. The sub-plan file is read-only for you.

**Rules.**
- Write only the file your block names. A read-only block writes only its `local://<task>.md`. Report any other file under `open_issues`. Do not fix it.
- Do not run validators, tests, builds, formatters, git write commands, network commands, or any device command (`adb`, `fastboot`).
- Never print, quote or write an identity value, a serial other than `dc27e5d0`, or an AGC preference value. Plan Ek A.5 is the check. Write `[value withheld]` instead of a preference value.
- Do not write a 15-digit literal. Do not put `=` or `:` and a value directly after an identity key.
- English, UTF-8, LF line endings. Do not convert `setmode.sh` away from LF.
- Return block (at most 4 KB): `status` (complete or partial), `changed_files`, `acceptance` (criterion / met / evidence), `contract_deviations`, `open_issues`.

#### A.10.2 `H2` (`task`, `6 · O3b`): retarget `restart_camera` and refuse `50mp`

Target: `ishtar-cam-modes/setmode.sh` only. You are its only writer. Read-only inputs: `ishtar-cam-modes/halpatch.sh` (the sourced helpers and the two checksum constants), `ishtar-cam-modes/post-fs-data.sh:101-107` (the closed HAL exit this refusal matches), plan §9.6, sub-plan F10.2-05 and F10.2-06. Do not edit those inputs.

1. **Stop order.** In `restart_camera` (`setmode.sh:47`), stop `cameraserver` before either provider. Keep the existing stops of `vendor.camera-provider` and `vendor.camera-provider-2-7-ext`. The ext name may be stopped. It is never started.
2. **Start order.** Start providers before `cameraserver`. The providers that are started are `vendor.camera-provider` and `vendor.camera-provider-2-7-ext-uvc`. Delete the `start` of `vendor.camera-provider-2-7-ext` (`setmode.sh:80`). Do not add that name back under another spelling.
3. **Running wait.** After the starts, `wait_svc` for `running` on `vendor.camera-provider`, on `vendor.camera-provider-2-7-ext-uvc`, and on `cameraserver`. A stopped wait is not proof: `wait_svc` (`setmode.sh:110-124`) returns success for `stopped` when the property is empty. Do not add a stopped wait on the UVC name as the service proof.
4. **Leave in place.** The app `force-stop` loop stays between the stops and the starts. The `hal_set` block stays while the services are down, before the starts. Do not call `hal_set` from the refusal path in item 5.
5. **`50mp` refusal.** When the argument is `50mp` and `hal_md5 "$HAL_TGT"` is neither `$HAL_STOCK_MD5` nor `$HAL_FULLRES_MD5`, exit 1 before `echo "$MODE" > "$MODDIR/mode"` (`setmode.sh:204`) and before `lock_acquire`. Do not write the mode file, do not call `hal_set`, and do not call `restart_camera`. Use the variables from the sourced `halpatch.sh`. Do not paste a new md5 literal. If `hal_md5` is not available, take the same exit. Do not invent a third checksum and do not edit `halpatch.sh`.
6. **AOSPA path stays.** When the live checksum equals either constant, the existing `50mp` arm still runs. This refusal is the HyperOS mismatch gate. It is not a deletion of that arm. Do not change `HAL_STOCK_MD5` or `HAL_FULLRES_MD5`.
7. **Untouched.** Do not change the mode names, the blob map, the DCG/LN exclusion, or the video echo lines (`setmode.sh:213`, `:218`, `:226`). A comment that says the ext provider is started must name the UVC provider instead. Do not rewrite the rest of the header.

Acceptance: items 1–7, each with the function and line; `git diff` names only `ishtar-cam-modes/setmode.sh`; `halpatch.sh` is byte-identical. Return block per A.10.1.

#### A.10.3 `H2-R` (`reviewer`, `6 · O3b`): correctness review

Read-only. Write only `local://H2-R.md`. Inputs: the `setmode.sh` diff, plan §9.6, and A.10.2. Check every A.10.2 item. Confirm the ext provider is not started, the UVC provider is started, and `cameraserver` stops first and starts last.

The `50mp` refusal exits before the mode write and before the lock. Both AOSPA checksums still reach the old arm. No other file changed. Findings columns: ID (`H2-R-01`…), severity, `path:line`, issue, required fix. P0: a device command, an identity value, a change to either HAL checksum constant, or a `start` of `vendor.camera-provider-2-7-ext`. P1: the mode file written on the refusal path, the stop/start order reversed, or an edit outside `setmode.sh`. Return block per A.10.1 with counts by severity.

### A.11 Window 6 `H3` task text (2026-11-24, `6 · O2b`)

The orchestrator of `6 · O3f` pastes A.11.1 and A.11.2 into the `task` call, then A.11.1 and A.11.3 into the `reviewer` call. §9.7 holds the commands. These blocks are what `H3` needs. Line numbers are from the `6 · O2b` opening tree. The writer re-checks them before editing. This stage does not touch the phone. The orchestrator runs `--fixture`. The task does not.

#### A.11.1 Common text

You work in the `ishtar` repository: root `C:/Users/ahmet/Documents/Projeler/ishtar`, branch `integrate/impl-96`. `ishtar` is a root-based camera customization for one Xiaomi 13 Ultra (serial `dc27e5d0`) on HyperOS 4. The slice is ClaudeQB sub-plan `Planner-docs/Faz-10-Plans/Faz10.3-agc-trap-audit-and-guarded-cleanup.md`, items F10.3-02 through F10.3-06 only. The sub-plan file is read-only for you.

**Rules.**
- Write only the files your block names. A read-only block writes only its `local://<task>.md`. Report any other file under `open_issues`. Do not fix it.
- Do not run validators, tests, builds, formatters, git write commands, network commands, or any device command (`adb`, `fastboot`). Do not run `--fixture`.
- Never print, quote or write an identity value, a serial other than `dc27e5d0`, or an AGC preference value. Plan Ek A.5 is the check. Write `[value withheld]` instead of a preference value.
- Do not write a 15-digit literal. Do not put `=` or `:` and a value directly after an identity key.
- English, UTF-8, LF line endings. Do not convert an existing file away from LF. Do not touch `ishtar-cam-modes/`.
- Return block (at most 4 KB): `status` (complete or partial), `changed_files`, `acceptance` (criterion / met / evidence), `contract_deviations`, `open_issues`.

#### A.11.2 `H3` (`task`, `6 · O3f`): cleanup script, fixture, two documents

You are the only writer of these three paths: `scripts/agc-trap-clean.sh` (new), `docs/phase3-preconditions.md`, `docs/agc-12mp-configuration.md`. Read-only inputs: the sub-plan items F10.3-02 through F10.3-06, plan §9.7, and the two documents as they stand. Do not edit the sub-plan or the plan.

1. **Serial gate.** If `ANDROID_SERIAL` is set to anything other than `dc27e5d0`, exit before any adb call. Otherwise require `platform-tools/adb.exe -s dc27e5d0 get-serialno` to print `dc27e5d0` before the script exports the variable or makes any other adb call.
2. **Backup.** Force-stop `org.codeaurora.snapcam` with `am force-stop`. Require `pidof org.codeaurora.snapcam` to be empty. Copy the live file to `/data/local/tmp/faz103-agc-backup.xml` and pull a second copy under `$TEMP/faz103-agc/`, outside the repository. Both copies must match the live md5 and byte length. The live path is `/data/data/org.codeaurora.snapcam/shared_prefs/org.codeaurora.snapcam_preferences.xml`.
3. **Filter.** On the host copy, delete only lines of the `pref_raw_key` and `pref_fix_resolution_key` families, including the one-digit suffix the historical procedure names. Do not use the eight-byte window. The filtered file is non-empty and no larger than the original. Every removed line matches those families. Surviving lines that name `pref_camera_picturesize_back_key`, `pref_48m_key` or `pref_camera_resolution` stay byte-identical. The XML declaration, the `<map>` line and the `</map>` line stay byte-identical. A multi-line trap entry fails closed. Push only a file that passes. The device filtered copy's md5 must equal the host filtered md5.
4. **Write and restore.** One pushed `su` script. Force-stop again and require `pidof` empty just before `cat`. The live md5 and length must still equal the device backup; if not, abort with no write and no restore. `cat` into the original inode. After it, live md5 and length equal the filtered copy, and owner, label and mode equal the F10.3-01 triple. On any mismatch, write the device backup back into the same inode. Accept the restore only when md5, length, owner, label and mode all match. `pidof` is empty after verification. Clear this run's `/data/local/tmp` files only after a verified write or a verified restore. If the restore cannot be verified, leave the device backup, print its path and stop.
5. **Do not.** No `sed -i`. No `.agc` import. No write of the picture-size key or either pin input. No `chown`, `chcon` or `chmod`. Do not force mode `0660`. Do not hard-code the AOSPA owner or label from `docs/phase3-preconditions.md:83-85` as a target. The comparison owner is `u0_a478` and the comparison label contains `c222,c257,c512,c768`. Mode is the F10.3-01 reading, not a constant. Do not stop `cameraserver` or a camera provider. Do not call `setmode.sh`. Do not start AGC with `monkey`.
6. **Fixture.** `--fixture` takes no other arguments. It makes no adb call and reads no pulled file and no committed preferences file. It builds a synthetic file under `$TEMP`. It refuses an empty filter, a non-trap deletion, a picture-size edit and a broken `</map>`, each with the stand-in digest unchanged. A simulated short write restores the stand-in to its backup by md5 and length. One trap-line-only filter that is fully written may stand. Exit 0 only when all six results are shown.
7. **Documents.** In `docs/phase3-preconditions.md`, mark the clearance at `:71-119`, including the attribute table at `:83-85` and the redirect, as AOSPA Android 15 evidence. Name `scripts/agc-trap-clean.sh` as the HyperOS 4 route. In `docs/agc-12mp-configuration.md`, state that the pin template's owner and label are the same AOSPA constants, that trap cleanup is not an import, and that `prefs.trap.armed` is the gate, so the presence-only sentence in section 6 (`:380-381`) is not. Date the correction with the UTC date of the edit. Do not rewrite the AOSPA history. Do not copy a preference value. Write `[value withheld]` if a value would otherwise be quoted.

Acceptance: items 1–7; `git diff` names only the three paths; `ishtar-cam-modes/` is absent from the diff. Return block per A.11.1.

#### A.11.3 `H3-R` (`reviewer`, `6 · O3f`): correctness review

Read-only. Write only `local://H3-R.md`. Inputs: the three-file diff, plan §9.7, and A.11.2. Check every A.11.2 item. Confirm there is no `sed -i`, no `.agc` import, no picture-size or pin write, no camera-service stop or start, and no edit under `ishtar-cam-modes/`.

Findings columns: ID (`H3-R-01`…), severity, `path:line`, issue, required fix. P0: a device command in the task's own run, an identity value, a preference value, `sed -i` on the live file, or a write of `pref_camera_picturesize_back_key`. P1: a missing backup check, a filter that can delete a non-trap line, an edit outside the three paths, or `--fixture` calling adb. Return block per A.11.1 with counts by severity.

### A.12 Window 6 `H4` task text (2026-11-24, `6 · O2b`)

The orchestrator of `6 · O3h` pastes A.12.1 and A.12.2 into the `task` call, then A.12.1 and A.12.3 into the `reviewer` call. §9.7 holds the build commands. These blocks are what the paper edit needs. Line numbers are from the `6 · O2b` opening tree. The writer re-checks them before editing. This stage does not touch the phone. The task does not run `build.sh` or `build-release.py`. The orchestrator runs F10.4-09 after the review, and only if that review has no open P0 or P1. `H4` does not start until `O3d` has written the `Faz10.2` test-zip md5 into PROJECT_LOG §11.

#### A.12.1 Common text

You work in the `ishtar` repository: root `C:/Users/ahmet/Documents/Projeler/ishtar`, branch `integrate/impl-96`. `ishtar` is a root-based camera customization for one Xiaomi 13 Ultra (serial `dc27e5d0`) on HyperOS 4. The slice is ClaudeQB sub-plan `Planner-docs/Faz-10-Plans/Faz10.4-sukisu-tile-and-webui-chain.md`, items F10.4-02 through F10.4-08 and F10.4-13 only. F10.4-09 is the orchestrator's build. F10.4-01 and F10.4-10 onward are not this task. The sub-plan file is read-only for you.

**Rules.**
- Write only the files your block names. A read-only block writes only its `local://<task>.md`. Report any other file under `open_issues`. Do not fix it.
- Do not run validators, tests, builds, formatters, git write commands, network commands, or any device command (`adb`, `fastboot`).
- Never print, quote or write an identity value, a serial other than `dc27e5d0`, an AGC preference value, a keystore password, an allowlist body, or a tile-list string. Plan Ek A.5 is the check. Write `[value withheld]` instead of a preference value.
- Do not write a 15-digit literal. Do not put `=` or `:` and a value directly after an identity key.
- English, UTF-8, LF line endings. Do not convert an existing file away from LF. Do not edit `setmode.sh`, `post-fs-data.sh`, `module.prop`, `dist/`, or `docs/release-manifest.md`.
- Return block (at most 4 KB): `status` (complete or partial), `changed_files`, `acceptance` (criterion / met / evidence), `contract_deviations`, `open_issues`.

#### A.12.2 `H4` (`task`, `6 · O3h`): tile and WebUI sources, paper evaluation

You may write only: `ishtar-cam-modes/action.sh`, `ishtar-cam-modes/service.sh`, `ishtar-cam-modes/webroot/index.html`, `ishtar-cam-modes/tile-app/AndroidManifest.xml`, `ishtar-cam-modes/tile-app/res/values/strings.xml`, `ishtar-cam-modes/tile-app/build.sh`, `ishtar-cam-modes/tile-app/java/com/ishtar/cammodes/WebUiActivity.java`, `ishtar-cam-modes/tile-app/java/com/ishtar/cammodes/BaseTile.java`, delete `ishtar-cam-modes/tile-app/java/com/ishtar/cammodes/FullResTile.java`, and create or extend `docs/hyperos4-tile-webui-notes.md` with the evaluation section only. Read-only inputs: the named sub-plan items and plan §9.7.

1. **Modes.** In `action.sh`, remove `50mp` from `MODES` (`:30`). Delete the `50mp` arm in `apply` (`:116`). The cycle goes from `ln4f` back to `stock` (`:151-154`); delete the `50mp` arm. Drop 50MP from the cycle text (`:163-164`), the `tiles order` text (`:233`) and the add-order comment (`:42`). `TILE_ADD_ORDER` (`:43`) becomes `Ln2Tile Ln4Tile DcgTile`. Reword the `:35` comment so it names the HAL state helpers without `50MP`. Keep the HAL check inside `active` (`:94-97`) and its comment: a leftover `fullres` state is still reported, and that is the one named exception. The usage line at `:21` and the comment at `:230` say three tiles.
2. **Update branch.** In `tiles install`, when the package is already present and the module APK differs by md5, run `cmd statusbar remove-tile com.ishtar.cammodes/.FullResTile` before `pm install -r` (`:214`). A fresh install skips this. The step changes only that one panel entry and is idempotent.
3. **APK sources.** Delete the `.FullResTile` service block from `AndroidManifest.xml:70-79`. Delete `tile_50mp` from `strings.xml`. In `BaseTile.java`, remove `FullResTile.class` from `TILES`, the `50mp` arm of `pretty()`, and the `50MP` line of the suffix comment at `:322`. Delete `FullResTile.java` in the same change. The manifest header comment and version lines stay. `BaseTile.java` line 17 stays.
4. **WebUI launch.** Replace the constant in `WebUiActivity.java:14-16` with one compile-time root command, passed as a single argument to `su -c` by `Sh.run`: `c=$(cmd package resolve-activity --brief -a android.intent.action.VIEW -d "ksu://webui?id=ishtar_cam_modes" | tail -n 1); case "$c" in com.sukisu.ultra/*) am start -a android.intent.action.VIEW -n "$c" -d "ksu://webui?id=ishtar_cam_modes" ;; *) exit 1 ;; esac`. The `*)` arm exits 1. Do not write a direct `WebUIActivity` fallback. The activity reads no Intent data, extras or URI. Nothing outside the constant enters the shell string. On an empty or failed launch, show a short failure line through `Hud` before finishing. Rewrite comments that name KernelSU-Next so they name SukiSU-Ultra. No `com.rifsxd.ksunext`. No `--es`.
5. **Page.** In `index.html`, call `ksu.enableEdgeToEdge(true)` inside the existing `try` (`:337`). Remove `50mp` from `MAIN_MODES` (`:187`), from both `modes` tables and from `prettyName`. Drop the `50MP` line of the suffix comment (`:211-214`). Rewrite both notes so they warn only about DCG/LN and video, without AOSPA 50MP figures. Do not remove the call. Do not invent inset variables.
6. **User text.** Change the `tiles show` message at `action.sh:240` and the root reminder at `service.sh:43` so they point at SukiSU-Ultra's Superuser list. The first-install log at `service.sh:42` names three tiles and does not name 50MP. Do not edit the comment blocks `Faz10.5` owns.
7. **Build script.** At `tile-app/build.sh:81`, replace the bare `python` call with an interpreter chosen once near the top: `py -3` when `py` is on `PATH`, otherwise `python3`, and a clear error naming both when neither exists. The heredoc body and its arguments stay. No other line changes. Do not change signing defaults. Do not write the keystore password. Do not run the script.
8. **Paper evaluation.** In `docs/hyperos4-tile-webui-notes.md`, write the F10.4-13 evaluation only. Facts: no metamodule on 2026-11-15, no `system/` tree in this module, no `system/**` rule in the release builder, so a packaged `system/priv-app` tree would fail the build today. Label the inferences: a module `system/` overlay needs a metamodule under KernelSU v3 and later; a self bind-mount would need a `post-fs-data.sh` change this plan does not own; a privileged app may need a permissions allowlist; a system copy still needs a root grant for `su`. Close with a recommendation and the decision the user would need. Install nothing. Do not read the phone. Do not add launch outcomes, counts, a certificate, a password, or a tile-list string. The orchestrator may append the certificate digest and the key path later.

Acceptance: items 1–8; `git diff` names only the paths in the opening list; `FullResTile.java` is deleted; `setmode.sh` is byte-identical. Return block per A.12.1.

#### A.12.3 `H4-R` (`reviewer`, `6 · O3h`): correctness review

Read-only. Write only `local://H4-R.md`. Inputs: the source diff, plan §9.7, and A.12.2. Check every A.12.2 item. Confirm the `*)` arm is `exit 1`, `enableEdgeToEdge` is called with `true`, and no phone command was added.

Findings columns: ID (`H4-R-01`…), severity, `path:line`, issue, required fix. P0: a device command, an identity value, a keystore password, a direct `WebUIActivity` fallback, or an edit of `setmode.sh`. P1: a remaining `50mp` offer outside the `active` exception and the one `remove-tile` line, a bare `python` call left in `build.sh`, or a file outside the A.12.2 list. Return block per A.12.1 with counts by severity.
