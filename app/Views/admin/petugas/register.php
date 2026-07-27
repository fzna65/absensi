<?= $this->extend('templates/admin_page_layout') ?>
<?= $this->section('content') ?>
<div class="content">
    <div class="container-fluid">
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header card-header-info mb-48">
                        <h4 class="card-title"><?= lang('Auth.register') ?></h4>
                        <p class="card-category">Buat akun petugas</p>
                    </div>
                    <div class="card-body mx-5 my-3">

                        <?= view('Myth\Auth\Views\_message_block') ?>

                        <form action="<?= base_url('admin/petugas/register') ?>" method="post">
                            <?= csrf_field() ?>

                            <div class="form-group mt-4">
                                <label for="email"><?= lang('Auth.email') ?></label>
                                <input type="email" id="email" class="form-control <?php if (session('errors.email')) : ?>is-invalid<?php endif ?>" name="email" aria-describedby="emailHelp" placeholder="example@email.com" value="<?= old('email') ?>">
                                <?php if (session('errors.email')) : ?>
                                    <div class="invalid-feedback">
                                        <?= session('errors.email') ?>
                                    </div>
                                <?php endif ?>
                            </div>

                            <div class="form-group mt-4">
                                <label for="nip">NIP</label>
                                <input type="text" id="nip" class="form-control <?php if (session('errors.nip')) : ?>is-invalid<?php endif ?>" name="nip" placeholder="Masukkan NIP" value="<?= old('nip') ?>" pattern="\d+" maxlength="20" inputmode="numeric" oninput="this.value=this.value.replace(/[^0-9]/g,'')">
                                <div class="invalid-feedback">
                                    <?= session('errors.nip') ?>
                                </div>
                            </div>
                            <input type="hidden" id="username" name="username" value="<?= old('nip') ?>">

                            <div class="form-group mt-4">
                                <label for="password">password</label>
                                <input type="text" id="password" name="password" class="form-control <?php if (session('errors.password')) : ?>is-invalid<?php endif ?>" autocomplete="off" placeholder="yyyy-mm-dd">
                                <div class="invalid-feedback">
                                    <?= session('errors.password') ?>
                                </div>
                            </div>

                            <div class="form-group mt-4">
                                <label for="pass_confirm">Ulangi password</label>
                                <input type="text" id="pass_confirm" name="pass_confirm" class="form-control <?php if (session('errors.pass_confirm')) : ?>is-invalid<?php endif ?>" autocomplete="off" placeholder="yyyy-mm-dd">
                                <div class="invalid-feedback">
                                    <?= session('errors.pass_confirm') ?>
                                </div>
                            </div>

                            <div class="form-group mt-4">
                                <label for="role">Role</label>
                                <select name="role" id="role" class="form-control <?php if (session('errors.role')) : ?>is-invalid<?php endif ?>">
                                    <option value="0" <?= (old('role') == '0') ? 'selected' : '' ?>>Petugas</option>
                                    <option value="1" <?= (old('role') == '1') ? 'selected' : '' ?>>Superadmin</option>
                                </select>
                                <div class="invalid-feedback">
                                    <?= session('errors.role') ?>
                                </div>
                            </div>

                            <button type="submit" class="btn btn-info btn-block"><?= lang('Auth.register') ?></button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<link rel="stylesheet" href="https://code.jquery.com/ui/1.13.2/themes/base/jquery-ui.css">
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://code.jquery.com/ui/1.13.2/jquery-ui.min.js"></script>
<script>
$(function() {
  $("#password, #pass_confirm").datepicker({
    dateFormat: "yy-mm-dd",
    changeMonth: true,
    changeYear: true,
    yearRange: "1950:2025"
  });
  // Sinkronkan username dengan nip
  $('#nip').on('input', function() {
    $('#username').val($(this).val());
  });
});
</script>
<?= $this->endSection() ?>