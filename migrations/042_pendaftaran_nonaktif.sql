-- Menonaktifkan pendaftaran tanpa menghapus data dan tanpa melepas token internal.
ALTER TABLE tb_pendaftaran
  MODIFY COLUMN status_ppdb ENUM('menunggu_kontak','menunggu_pembayaran','pembayaran_diperiksa','pembayaran_terverifikasi','menunggu_formulir','formulir_terisi','diterima','daftar_tunggu','ditolak','nonaktif','data_lama') NOT NULL DEFAULT 'data_lama',
  ADD COLUMN status_ppdb_sebelumnya VARCHAR(32) DEFAULT NULL AFTER status_ppdb;
