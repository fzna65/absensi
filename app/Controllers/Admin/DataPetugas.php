<?php

namespace App\Controllers\Admin;

use App\Controllers\BaseController;

use App\Models\PetugasModel;
use CodeIgniter\Exceptions\PageNotFoundException;
use Myth\Auth\Password;

class DataPetugas extends BaseController
{
   protected PetugasModel $petugasModel;

   protected $petugasValidationRules = [
      'email' => [
         'rules' => 'required',
         'errors' => [
            'required' => 'Email harus diisi.',
            'is_unique' => 'Email ini telah terdaftar.'
         ]
      ],
      'nip' => [
         'rules' => 'required|numeric|is_unique[users.nip]',
         'errors' => [
            'required' => 'NIP harus diisi',
            'numeric' => 'NIP hanya boleh angka',
            'is_unique' => 'NIP ini telah terdaftar.'
         ]
      ],
      'password' => [
         'rules' => 'required|valid_date[Y-m-d]',
         'errors' => [
            'required' => 'Tanggal lahir harus diisi',
            'valid_date' => 'Format tanggal tidak valid (YYYY-MM-DD)'
         ]
      ],
      'role' => [
         'rules' => 'required',
         'errors' => [
            'required' => 'Role wajib diisi'
         ]
      ]
   ];


   public function __construct()
   {
      $this->petugasModel = new PetugasModel();
   }

   public function index()
   {
      if (user()->toArray()['is_superadmin'] != '1') {
         return redirect()->to('admin');
      }

      $data = [
         'title' => 'Data Petugas',
         'ctx' => 'petugas'
      ];

      return view('admin/petugas/data-petugas', $data);
   }

   public function ambilDataPetugas()
   {
      $petugas = $this->petugasModel->getAllPetugas();

      $data = [
         'data' => $petugas,
         'empty' => empty($petugas)
      ];

      return view('admin/petugas/list-data-petugas', $data);
   }

   public function registerPetugas()
   {
      if (user()->toArray()['is_superadmin'] != '1') {
         return redirect()->to('admin');
      }

      $data = [
         'title' => 'Register Petugas',
         'ctx' => 'petugas'
      ];

      return view('admin/petugas/register', $data);
   }

   public function formEditPetugas($id)
   {
      $petugas = $this->petugasModel->getPetugasById($id);

      if (empty($petugas)) {
         throw new PageNotFoundException('Data petugas dengan id ' . $id . ' tidak ditemukan');
      }

      $data = [
         'data' => $petugas,
         'ctx' => 'petugas',
         'title' => 'Edit Data Petugas',
      ];

      return view('admin/petugas/edit-data-petugas', $data);
   }

   public function updatePetugas()
   {
      $idPetugas = $this->request->getVar('id');

      $petugasLama = $this->petugasModel->getPetugasById($idPetugas);

      if ($petugasLama['nip'] != $this->request->getVar('nip')) {
         $this->petugasValidationRules['nip']['rules'] = 'required|numeric|is_unique[users.nip]';
      }

      if ($petugasLama['email'] != $this->request->getVar('email')) {
         $this->petugasValidationRules['email']['rules'] = 'required|is_unique[users.email]';
      }

      // validasi
      if (!$this->validate($this->petugasValidationRules)) {
         $data = [
            'data' => $this->petugasModel->getPetugasById($idPetugas),
            'ctx' => 'petugas',
            'title' => 'Edit Data Petugas',
            'validation' => $this->validator,
            'oldInput' => $this->request->getVar()
         ];
         return view('admin/petugas/edit-data-petugas', $data);
      }

      $password = $this->request->getVar('password') ?? false;

      $email = $this->request->getVar('email');
      $nip = $this->request->getVar('nip');
      $passwordHash = $password ? Password::hash($password) : $petugasLama['password_hash'];
      $role = $this->request->getVar('role');

      $result = $this->petugasModel->savePetugas($idPetugas, $email, $nip, $passwordHash, $role);

      if ($result) {
         session()->setFlashdata([
            'msg' => 'Edit data berhasil',
            'error' => false
         ]);
         return redirect()->to('/admin/petugas');
      }

      session()->setFlashdata([
         'msg' => 'Gagal mengubah data',
         'error' => true
      ]);
      return redirect()->to('/admin/petugas/edit/' . $idPetugas);
   }

   public function delete($id)
   {
      $result = $this->petugasModel->delete($id);

      if ($result) {
         session()->setFlashdata([
            'msg' => 'Data berhasil dihapus',
            'error' => false
         ]);
         return redirect()->to('/admin/petugas');
      }

      session()->setFlashdata([
         'msg' => 'Gagal menghapus data',
         'error' => true
      ]);
      return redirect()->to('/admin/petugas');
   }

   public function saveRegisterPetugas()
   {
      // Validasi
      $validationRules = $this->petugasValidationRules;
      if (!$this->validate($validationRules)) {
         $data = [
            'title' => 'Register Petugas',
            'ctx' => 'petugas',
            'validation' => $this->validator,
            'oldInput' => $this->request->getVar()
         ];
         return view('admin/petugas/register', $data);
      }

      $nip = $this->request->getVar('nip');
      $email = $this->request->getVar('email');
      $password = $this->request->getVar('password');
      $role = $this->request->getVar('role');
      $passwordHash = Password::hash($password);

      // Simpan ke database (nip dan username diisi sama)
      // Menggunakan fungsi savePetugas dari PetugasModel
      $result = $this->petugasModel->savePetugas(
         null,  // null untuk id karena ini adalah data baru
         $email,
         $nip,
         $passwordHash,
         $role
      );

      if ($result) {
         session()->setFlashdata([
            'msg' => 'Petugas berhasil ditambahkan',
            'error' => false
         ]);
         return redirect()->to('/admin/petugas');
      }

      session()->setFlashdata([
         'msg' => 'Gagal menambah petugas',
         'error' => true
      ]);
      return redirect()->to('/admin/petugas/register');
   }
}
