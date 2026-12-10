-- Simpan jawaban penerapan 3 kata ajaib di lingkungan keluarga.
ALTER TABLE tb_detail_dapodik
    ADD COLUMN penerapan_tiga_kata_ajaib VARCHAR(30) NOT NULL DEFAULT '';
