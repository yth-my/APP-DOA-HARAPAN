# APP DOA HARAPAN — Doa dan Harapan (Android)

Aplikasi Android offline berisi kumpulan doa dan bacaan: ziarah, sholawat,
istighotsah, Al-Barzanji, Fasholatan, Kitab Al-Hikam, fiqih praktis, serta
kalkulator zakat dan waris (faraid). Total 158 bagian (termasuk Tarekat Syathariyah 5 bagian rangkaian ijazah).

- Package: `id.edunusa.doaharapan`
- Versi: 1.6 (versionCode 7) — ikon baru dua tangan menengadah embos keemasan
- minSdk 24, targetSdk 34
- Offline penuh, tanpa izin apa pun (tidak ada izin INTERNET)

## Isi proyek
- `assets/index.html` — seluruh UI + logika (menu kelompok urut abjad A–Z,
  bacaan dipisah per bagian, pencarian toleran ejaan, mode gelap/terang,
  penanda terakhir dibaca, salin teks, kalkulator zakat & faraid).
- `assets/data.js` — data 158 bagian yang disematkan ke aplikasi.
- `sections-raw.json` — data mentah sumber `assets/data.js`.
- `src/id/edunusa/doaharapan/MainActivity.java` — satu Activity + WebView,
  tombol Back bertingkat, jembatan salin teks.
- `AndroidManifest.xml`, `res/` — ikon dan sumber daya.
- `build.sh` — skrip build manual tanpa Gradle:
  aapt2 compile/link → javac → d8 → zipalign → apksigner.

## Catatan repo
- File biner (font `assets/AmiriQuran.ttf` dan ikon PNG di `res/mipmap-*`, termasuk ikon tangan berdoa v1.5)
  belum ikut terunggah ke repo ini; salinan lengkap proyek ada di komputer
  pengembang. Font Arab memakai Amiri Quran yang disematkan.
- Keystore penandatangan TIDAK disimpan di repo ini demi keamanan.
  Update aplikasi wajib memakai keystore yang sama agar bisa dipasang
  menimpa versi lama.

## Build ulang
Butuh JDK 17 dan Android build-tools 34.0.0 + platform android-34.
Sesuaikan path di `build.sh`, lalu jalankan `./build.sh`.
Naikkan `versionCode` di `AndroidManifest.xml` dan `build.sh` setiap rilis.
