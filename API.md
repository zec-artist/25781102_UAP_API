# Dokumentasi API
Base: http://localhost/koperasi/api.php?action=
Gunakan Content-Type: application/json, cookie PHPSESSID dari login dan X-CSRF-Token dari respons login untuk request selain GET. Contoh respons ilustratif, bukan bukti uji. Status: 200 sukses, 201 penjualan, 401 login, 403 CSRF, 422 validasi, 503 AI gagal, 500 server.

## POST /api.php?action=login — Login
Request: `{"username": "pengurus", "password": "Koperasi123!"}`

Response: `{"csrf": "token"}`

## POST /api.php?action=logout — Keluar
Request: `{}`

Response: `{"ok": true}`

## GET /api.php?action=session — Sesi aktif
Request: `tanpa body`

Response: `{"csrf": "token"}`

## GET /api.php?action=products&q=Pulpen&category=Alat — Cari barang
Request: `tanpa body`

Response: `[{"id": 1, "name": "Pulpen", "category": "Alat tulis", "price": 3000, "stock": 20, "min_stock": 5}]`

## POST /api.php?action=products — Tambah barang
Request: `{"name": "Pensil", "category": "Alat tulis", "price": 2000, "stock": 10, "min_stock": 2}`

Response: `{"ok": true}`

## PUT /api.php?action=products&id=1 — Edit barang
Request: `{"name": "Pulpen", "category": "Alat tulis", "price": 3000, "min_stock": 5}`

Response: `{"ok": true}`

## POST /api.php?action=stock&id=1 — Tambah stok
Request: `{"quantity": 5}`

Response: `{"ok": true}`

## GET /api.php?action=low-stock — Stok minimum
Request: `tanpa body`

Response: `[{"id": 4, "name": "Masker", "stock": 0, "min_stock": 5, "price": 2000, "category": "Perlengkapan praktikum"}]`

## GET /api.php?action=history&id=1 — Riwayat barang
Request: `tanpa body`

Response: `{"sales": [], "stock": []}`

## GET /api.php?action=sales — Daftar transaksi
Request: `tanpa body`

Response: `[{"id": 1, "user_id": 1, "total": 3000, "status": "active", "created_at": "2026-12-20 15:00:00", "cancelled_at": null}]`

## POST /api.php?action=sales — Jual barang
Request: `{"items": [{"product_id": 1, "quantity": 1}]}`

Response: `{"id": 1, "total": 3000}`

## POST /api.php?action=cancel&id=1 — Batalkan
Request: `{}`

Response: `{"ok": true}`

## POST /api.php?action=recommend — Saran AI
Request: `{"need": "alat tulis", "budget": 30000}`

Response: `{"items": [{"product_id": 1, "quantity": 1, "unit_price": 3000, "name": "Pulpen"}], "total": 3000}`
