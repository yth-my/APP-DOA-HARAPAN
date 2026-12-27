# Doa dan Harapan — Aplikasi Android (APK)

APK final: `~/workspace/your_files/doa-dan-harapan.apk`
Package `id.edunusa.doaharapan`, versionName 1.11 (versionCode 12), minSdk 24, targetSdk 34.
Offline penuh, tanpa izin apa pun (tidak ada izin INTERNET).

## Isi proyek
- `assets/index.html` — seluruh UI + logika (menu abjad, bacaan per bagian, pencarian
  toleran ejaan, mode gelap/terang, penanda terakhir dibaca, kalkulator zakat & faraid).
- `assets/data.js` — 161 bagian dari space doa-dan-harapan (sumber mentah:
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
- Semua teks Arab memakai font LPMQ Isep Misbah tersemat
  (`assets/LPMQ-IsepMisbah.woff2`, file yang sama dengan versi link;
  Amiri Quran tetap jadi cadangan) plus nun iwadh/washal otomatis di
  semua bacaan (sejak v1.11, permintaan Kang 2026-12-28): tanwin yang
  bertemu hamzah washal diberi nun kecil berharakat kasrah di bawah
  (U+08D9) saat tampil, seperti mushaf standar Indonesia; jeda
  baris/paragraf tidak diberi tanda. Di teks saat ini ada 42 titik
  (Basyairul Khoirot 30 pada lafaz مُحَمَّدٍ الْبَشِيْرِ, Al-Barzanji 4,
  Kitab Al-Hikam 5, Fasholatan 1, Istighotsah Ahad Legi 1, Ziarah 1).
  Teks data/backup tidak diubah; tanda hanya ditambahkan fungsi tampil
  `nunIwadh()` di index.html. Sholawat Muabbad sejak v1.11 digabung
  menjadi 1 bacaan utuh (total 161 bagian), keterangan pembukanya tetap
  tampil di daftar isi.
- Belum diuji di HP fisik; verifikasi dilakukan lewat aapt2 dump badging,
  apksigner verify, pemeriksaan isi assets, node --check, uji pencarian,
  dan 15 contoh faraid klasik (total bagian selalu tepat 1).
