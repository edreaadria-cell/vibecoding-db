1\. AI tidak membuat CHECK constraint maupun trigger, jadi data bisa tidak masuk akal. Tahu dari query: hasilnya 0 trigger dan 0 CHECK. Diubah: ALTER TABLE detail\_pesanan tambah CHECK subtotal = jumlah \* harga\_satuan dan CHECK harga\_satuan > 0.

2\. Pembayaran pending/gagal tetap tercatat nominalnya. Tahu dari pesanan 9: total semua pembayaran 34.000, padahal tagihan 22.000 dan yang berhasil cuma 10.000. Belum diubah, hanya dicatat.

3\. Pesanan 10 berstatus dibatalkan tapi total\_tagihan masih 20.000. Tahu dari query SUM: 557.500 vs 537.500 kalau yang batal dikeluarkan. Belum diubah, laporan harus memfilter status dibatalkan.

4\. Pesanan 8 sudah lunas (23.500, berhasil) tapi statusnya masih baru. Tahu dari query sebelum/sesudah. Diubah: UPDATE status jadi diproses WHERE id\_pesanan = 8.

5\. Pesanan 6 dan 7 berstatus diproses 286 dan 268 hari, dan pelanggan 9 (nonaktif) masih punya pesanan 9 berstatus baru. Tahu dari query umur\_hari. Belum diubah, perlu dicek manual.

