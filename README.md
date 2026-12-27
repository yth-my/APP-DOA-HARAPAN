# Doa dan Harapan

Dokumentasi diperbarui 28 Desember 2026.

Doa dan Harapan adalah kumpulan bacaan doa, sholawat, wirid, dan panduan
praktis untuk dibaca di HP. Isinya sama di versi link hanya-baca dan aplikasi
Android (APK), ditambah Kalkulator Syariah (zakat dan faraid/waris).

## Keadaan terbaru

- **161 bagian** bacaan (sebelumnya 164).
- **Sholawat Muabbad menjadi 1 bacaan utuh** dari basmalah sampai penutup;
  keterangan pembukanya tetap tampil di daftar isi. Inilah sebab total turun
  dari 164 menjadi 161.
- **Font Arab semua bacaan: LPMQ Isep Misbah** tersemat
  (`assets/LPMQ-IsepMisbah.woff2`, file yang sama dengan versi link).
  Amiri Quran tetap menjadi font cadangan.
- **Nun iwadh/washal otomatis di semua bacaan**: tanwin yang bertemu hamzah
  washal dalam baris yang sama diberi nun kecil berharakat kasrah di bawah
  (U+08D9, didukung font LPMQ) saat tampil, seperti mushaf standar Indonesia.
  Jeda baris/paragraf tidak diberi tanda karena dibaca waqaf. Teks data dan
  backup tidak diubah; tanda hanya ditambahkan fungsi tampil `nunIwadh()` di
  `assets/index.html`.
- Total **42 titik nun iwadh** pada teks saat ini: Basyairul Khoirot 30
  (pada lafaz مُحَمَّدٍ الْبَشِيْرِ), Kitab Al-Hikam 5, Al-Barzanji 4,
  Fasholatan 1, Istighotsah Ahad Legi 1, Ziarah 1.
- Default ukuran font Arab **30** di semua bacaan; tombol A−/A+ tetap ada dan
  pilihan ukuran tersimpan di perangkat.
- Khusus Al-Barzanji bab 1–18: tiap ayat diberi tanda akhir lingkaran
  **kuning emas** sesuai tema aplikasi, dan terjemahan tampil **per 1 ayat**
  tepat di bawah ayatnya (319 potongan ayat; basmalah, pembuka, dan shalawat
  penutup tanpa lingkaran).
- Keterangan pengantar hanya tampil di daftar isi tiap kelompok, tidak di
  dalam bacaan.
- Mahalul Qiyam berada setelah bab Kandungan Aminah dan Kelahiran Nabi;
  menu Mahalul Qiyam berisi pilihan versi Al-Barzanji, Diba', dan
  Simtudduror, dengan Thola'al Badru sebagai pilihan terpisah di dalamnya.

## Isi 161 bagian

| Kelompok | Bagian |
|---|---:|
| Al-Barzanji | 26 |
| Basyairul Khoirot | 32 |
| Fasholatan | 25 |
| Fiqih Praktis | 6 |
| Istighotsah Ahad Legi | 8 |
| Istighotsah Musabbi'at | 13 |
| Khulashoh | 7 |
| Kitab Al-Hikam | 28 |
| Sholawat Muabbad | 1 |
| Tarekat Syathariyah | 5 |
| Ziarah | 10 |
| **Total** | **161** |

Catatan isi yang masih terbuka:

- Basyairul Khoirot hanya memuat sanad ke-2.
- Khulashoh adalah ringkasan, bukan teks utuh kitabnya.
- Surat-surat dan munajat lampiran Al-Hikam belum masuk.
- Redaksi Sholawat Muabbad yang dipakai adalah redaksi masyhur berawal
  *Allahumma inni as'aluka bismikal a'zham*; ganti bila Kang mengirim redaksi
  ijazah lain.
- Tarekat Syathariyah adalah rangkaian ijazah Kang sendiri (5 bagian),
  termasuk foto Guru KH. Ahmad Nawawi bin H. Kustana pada bagian Tashowwur.

## Tampilan dan fitur

- Layar pertama hanya menu ringkas satu kartu per kelompok, urut abjad A–Z;
  isi tiap kelompok tetap urutan bacaan.
- Bacaan dibuka satu-satu, tidak disambung; pindah dengan tombol
  Sebelumnya/Berikutnya.
- Tombol Kembali selalu terlihat di bilah bawah.
- Toolbar simetris lima kolom sama lebar: A−, ukuran px, A+, ikon terjemahan,
  ikon salin.
- Terjemahan Bahasa Indonesia tersembunyi secara default dan dipisah per
  potongan tepat di bawah Arabnya (Al-Barzanji per ayat).
- Pencarian toleran ejaan, mode gelap/terang, penanda terakhir dibaca,
  salin teks.
- Kalkulator Syariah: zakat (mal, penghasilan, perdagangan, pertanian,
  peternakan, fitrah, rikaz) dan faraid/waris (siapa mendapat, berapa
  pecahan dan rupiahnya, serta siapa tidak mendapat beserta alasannya).

## Salinan dan sumber kebenaran

Isi yang sama hidup di beberapa salinan; tidak ada yang sinkron otomatis,
jadi setiap perubahan harus disamakan ke semuanya:

1. **Versi link hanya-baca** `doa-dan-harapan-2`. Link publik masih
   menampilkan versi sebelumnya sampai Kang membuka **Share link →
   Sync updates**; jangan disebar sebagai versi terbaru sebelum sync.
2. **Backup spreadsheet** “Backup Doa dan Harapan” (161 baris data).
3. **APK Android** dari proyek ini.
4. **Repo GitHub** `yth-my/APP-DOA-HARAPAN` (teks proyek).

Ruang utama tanpa link sudah dihapus permanen atas perintah Kang; jangan
dibuat ulang tanpa diminta.

## Aplikasi Android (APK)

- Package `id.edunusa.doaharapan`, versionName **1.11** (versionCode 12),
  minSdk 24, targetSdk 34.
- Offline penuh, tanpa izin apa pun (tidak ada izin INTERNET).
- Satu Activity + WebView (`src/id/edunusa/doaharapan/MainActivity.java`),
  tombol Back HP bertingkat lewat `window.handleBack()`, jembatan salin teks.
- Ikon dua tangan menengadah embos keemasan di hijau tua.

### Status APK v1.11

Paket v1.11 sudah di-build sampai tahap **siap tanda tangan**
(`build/aligned.apk`, terverifikasi package, versionCode, dan assets
LPMQ/data.js/index.html terbaru di dalamnya), tetapi **belum ditandatangani
dan belum dikirim** karena password keystore lokal yang aman belum tersedia:
proyek ini belum punya file `.keystore-pass` dan variabel `KS_PASS` tidak ada
di lingkungan build.

Dulu password tertulis di script build sehingga APK bisa langsung
ditandatangani; pada 26 Desember 2026 password itu ditemukan ikut masuk
riwayat repo, lalu dihapus dari script demi keamanan. Password tidak diambil
kembali dari riwayat repo dan tidak boleh dikirim lewat chat.

Begitu password tersedia lewat jalur aman (file `.keystore-pass` lokal atau
variabel lingkungan `KS_PASS`), jalankan `./build.sh` dan APK v1.11
tertandatangani dengan keystore yang sama sehingga bisa dipasang menimpa
v1.10 tanpa menghapus data. Membuat keystore baru bukan pilihan karena APK
hasilnya tidak akan bisa menimpa versi lama.

APK v1.11 belum teruji di HP fisik Kang.

## Isi proyek

- `assets/index.html` — seluruh UI + logika (menu abjad, bacaan per bagian,
  pencarian, mode gelap/terang, penanda terakhir dibaca, nun iwadh otomatis,
  kalkulator zakat & faraid).
- `assets/data.js` — data 161 bagian yang dimuat aplikasi.
- `sections-raw.json` — sumber mentah 161 bagian.
- `assets/LPMQ-IsepMisbah.woff2` — font Arab utama semua bacaan.
- `assets/AmiriQuran.ttf` — font Arab cadangan.
- `assets/foto-guru-tashowwur.jpg` — foto Guru pada bagian Tashowwur.
- `src/id/edunusa/doaharapan/MainActivity.java` — shell Android.
- `AndroidManifest.xml`, `res/` — manifest dan ikon (PNG mdpi–xxxhdpi +
  adaptive icon).
- `build.sh` — build manual tanpa Gradle:
  aapt2 compile/link → javac → d8 → zipalign → apksigner.
- `.gitignore` — mengecualikan `.keystore-pass`, `keystore.jks`, dan `build/`.
- `keystore.jks` — kunci tanda tangan pribadi Kang untuk sideload, alias
  `doaharapan`. Update APK berikutnya **wajib** memakai keystore ini supaya
  bisa dipasang menimpa versi lama. Jangan dibagikan dan jangan dimasukkan
  ke repo.
- `tools/` — JDK 17 Temurin + Android build-tools 34.0.0 + platform
  android-34 di workspace lokal.

## Build ulang

Password diberikan lewat variabel lingkungan atau file lokal, tidak pernah
ditulis di script, README, repo, atau chat:

```bash
cd ~/workspace/doa-harapan-apk
KS_PASS=<password-keystore> ./build.sh
```

atau simpan password di file `.keystore-pass` lokal (sudah masuk
`.gitignore`), lalu:

```bash
./build.sh
```

Hasil tertandatangani disalin otomatis ke
`~/workspace/your_files/doa-dan-harapan.apk`.

Lampiran APK tidak bisa diunduh Kang dari WhatsApp, jadi APK dikirim lewat
link unduhan langsung yang kedaluwarsa ±2 hari; siapa pun yang memegang link
bisa mengunduhnya.

## Keamanan repo

- Repo `yth-my/APP-DOA-HARAPAN` **jangan dibuat publik dan jangan disebar**:
  riwayat commit lama pernah memuat password keystore APK (sudah dihapus dari
  file saat ini sejak 26 Desember 2026, tetapi riwayat lama masih
  menyimpannya). File keystore sendiri tidak pernah masuk repo.
- Jalur push teks tidak membawa file biner, jadi repo tidak memuat
  `assets/LPMQ-IsepMisbah.woff2`, `assets/AmiriQuran.ttf`,
  `assets/foto-guru-tashowwur.jpg`, ikon PNG di `res/`, `keystore.jks`, dan
  `tools/`. Salinan lengkap proyek ada di workspace lokal; repo adalah
  cadangan teks, bukan proyek yang bisa langsung di-build dari clone bersih.
- Pindai setiap file sebelum push/ZIP agar tidak ada password, token, atau
  file kunci yang ikut.

## Verifikasi terakhir

- `sections-raw.json` terbaca 161 bagian; hitungan per kelompok di atas
  cocok dan jumlahnya tepat 161, Sholawat Muabbad tepat 1 bagian.
- Hitungan nun iwadh 42 titik sama di versi link dan APK; render visual
  nun kecil tampil di bawah antar kata seperti mushaf.
- Paket v1.11 siap tanda tangan terverifikasi package/versionCode/assets.
- Belum teruji sentuh di HP fisik Kang; yang hanya bisa dipastikan di HP
  Kang adalah tampilan font LPMQ, nun iwadh, tombol Back, dan pasang
  menimpa v1.10 setelah APK tertandatangani.
