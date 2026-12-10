-- Tambahkan nomor WhatsApp admin kedua untuk setiap unit pendidikan.
ALTER TABLE tb_cms_unit_profiles
    ADD COLUMN phone_2 VARCHAR(30) NULL AFTER phone;
