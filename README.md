# Doa dan Harapan — Aplikasi Android (APK)

APK final: `~/workspace/your_files/doa-dan-harapan.apk`
Package `id.edunusa.doaharapan`, versionName 1.10 (versionCode 11), minSdk 24, targetSdk 34.
Offline penuh, tanpa izin apa pun (tidak ada izin INTERNET).

## Isi proyek
- `assets/index.html` — seluruh UI + logika (menu abjad, bacaan per bagian, pencarian
  toleran ejaan, mode gelap/terang, penanda terakhir dibaca, kalkulator zakat & faraid).
- `assets/data.js` — 164 bagian dari space doa-dan-harapan (sumber mentah:
  `sections-raw.json` di folder ini).
- `src/id/edunusa/doaharapan/MainActivity.java` — satu Activity + WebView,
  tombol Back bertingkat lewat `window.handleBack()`, jembatan salin teks.
- `AndroidManifest.xml`, `res/` — ikon dua tangan menengadah embos keemasan di hijau tua pola geometris (v1.5)
  (PNG mdpi–xxxhdpi + adaptive icon).
- `tools/` — JDK 17 Temurin + Android build-tools 34.0.0 + platform android-34
  (diunduh langsung sebagai zip karena sdkmanager terhalang proxy VM).
- `keystore.jks` — kunci tanda tangan pribadi Kang untuk sideload.
  Alias `doaharapan`; password tidak ditulis di repo, berikan lewat variabel lingkungan `KS_PASS` saat build.
  PENTING: update APK berikutnya WAJIB memakai keystore ini supaya bisa
  dipasang menimpa versi lama tanpa hapus data. Jangan bagikan file ini.

## Build ulang
```
cd ~/workspace/doa-harapan-apk
KS_PASS=<password-keystore> ./build.sh
```
Hasil disalin otomatis ke `~/workspace/your_files/doa-dan-harapan.apk`.
Build manual tanpa Gradle: aapt2 compile/link → javac → d8 → zipalign → apksigner.

## Catatan
- Font LPMQ Isep Misbah tidak berhasil diunduh dari sumber resmi yang dicoba
  (lajnah.kemenag.go.id, quran.kemenag.go.id, static.republika.co.id semuanya
  mengembalikan HTML/404), jadi teks Arab memakai font Arab sistem Android
  (Noto Naskh Arabic) dengan line-height longgar. CSS sudah menyebut
  "LPMQ Isep Misbah" pertama: bila file font ditaruh di assets dan @font-face
  ditambahkan, langsung terpakai.
- Belum diuji di HP fisik; verifikasi dilakukan lewat aapt2 dump badging,
  apksigner verify, pemeriksaan isi assets, node --check, uji pencarian,
  dan 15 contoh faraid klasik (total bagian selalu tepat 1).
