<?php

namespace App\Models;

use CodeIgniter\Model;

class PetugasModel extends Model
{
   protected function initialize()
   {
      $this->allowedFields = [
         'email',
         'username',
         'nip',
         'password_hash',
         'is_superadmin'
      ];
   }

   protected $table = 'users';

   protected $primaryKey = 'id';

   public function getAllPetugas()
   {
      return $this->findAll();
   }

   public function getPetugasById($id)
   {
      return $this->where([$this->primaryKey => $id])->first();
   }

   public function savePetugas($idPetugas, $email, $nip, $passwordHash, $role)
   {
      return $this->save([
         $this->primaryKey => $idPetugas,
         'email' => $email,
         'nip' => $nip,
         'username' => $nip, // username diisi dengan NIP
         'password_hash' => $passwordHash,
         'is_superadmin' => $role ?? '0',
      ]);
   }
}
