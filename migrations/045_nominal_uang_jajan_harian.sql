-- Simpan nominal uang jajan harian peserta didik.
ALTER TABLE tb_detail_dapodik
    ADD COLUMN nominal_uang_jajan_harian VARCHAR(15) NOT NULL DEFAULT '';
