-- Simpan tenggat pembayaran sampai menit, memakai waktu WIB.
-- Tenggat yang sebelumnya hanya berisi tanggal tetap berlaku sampai akhir hari itu.
ALTER TABLE tb_pengaturan_ppdb
    MODIFY COLUMN batas_pembayaran DATETIME NULL DEFAULT NULL;

UPDATE tb_pengaturan_ppdb
SET batas_pembayaran=CONCAT(DATE(batas_pembayaran),' 23:59:59')
WHERE batas_pembayaran IS NOT NULL AND TIME(batas_pembayaran)='00:00:00';

ALTER TABLE tb_pendaftaran
    MODIFY COLUMN tanggal_batas_bayar DATETIME DEFAULT NULL;

UPDATE tb_pendaftaran
SET tanggal_batas_bayar=CONCAT(DATE(tanggal_batas_bayar),' 23:59:59')
WHERE tanggal_batas_bayar IS NOT NULL AND TIME(tanggal_batas_bayar)='00:00:00';
