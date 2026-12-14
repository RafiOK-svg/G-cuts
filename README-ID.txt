GENTLEMAN'S CUT — VERSI MYSQL + PHPMYADMIN

1. Install/jalankan XAMPP.
2. Start Apache dan MySQL.
3. Copy folder "gentlemans-cut-mysql" ke C:\xampp\htdocs\
4. Buka http://localhost/phpmyadmin/
5. Klik Import, pilih file schema.sql dari folder ini, lalu klik Go/Kirim.
   File schema.sql membuat database gentlemans_cut beserta tabel dan data awal.
6. Buka website di http://localhost/gentlemans-cut-mysql/
   Jangan membuka index.html dengan double-click/file:// karena PHP harus berjalan melalui Apache.
7. Login Admin: username admin, password admin123. Ganti password sebelum dipakai sungguhan.

Jika username/password MySQL XAMPP kamu berbeda, ubah DB_USER dan DB_PASS di config.php.
Database dikelola melalui http://localhost/phpmyadmin/ -> gentlemans_cut.

Catatan:
- File ini menggunakan PHP + MySQL; tidak lagi memakai SQLite/barbershop.db atau folder picker Chrome.
- Reminder WhatsApp tetap membuka WhatsApp dan perlu konfirmasi admin secara manual; bukan pengiriman otomatis.
- Ini paket pengembangan lokal. Sebelum dipublikasikan ke internet, tambahkan autentikasi/sesi server untuk endpoint API, CSRF protection, dan konfigurasi keamanan produksi.
