# Koperasi Kampus — UAP PMI 1326
NPM 25781102. Studi kasus 3. PHP native, MySQL, PDO, JavaScript.
## Instalasi
1. Ekstrak folder koperasi ke C:/xampp/htdocs/. Jalankan Apache dan MySQL.
2. Import database.sql melalui phpMyAdmin (database baru bernama koperasi).
3. Salin .env.example menjadi .env; isi OMNI_API_KEY dari konfigurasi kelas. Sesuaikan DB jika perlu.
4. Buka http://localhost/koperasi/. Login pengurus atau penjaga, password demo Koperasi123! (ganti untuk penggunaan nyata).
5. Jangan commit .env. Periksa git status sebelum push.
## Penjelasan
api.php menerima JSON, memakai PDO prepared statements dan session. Penjualan serta pembatalan memakai transaksi DB dan row lock. Harga dihitung server. AI hanya memberi saran; server memvalidasi ID, kuantitas, stok dan anggaran. Jika gagal, kasir tetap manual. Kedua peran memiliki akses sama sesuai rekaman yang tidak membedakan izin.
## Uji manual (belum dijalankan)
Login salah/benar; tambah/edit/cari barang; tambah stok; jual 1 pulpen; jual melebihi stok (ditolak); batalkan transaksi (stok kembali); batalkan ulang (ditolak); cek barang habis tetap tampil; cek batas minimum per barang; lihat riwayat; AI anggaran 30000; edit saran; kosongkan key dan pastikan kasir tetap berfungsi.
