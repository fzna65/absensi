<?php

namespace App\Controllers\Admin;

use App\Controllers\BaseController;
use App\Models\KelasModel;
use App\Models\SiswaModel;
use Endroid\QrCode\Color\Color;
use Endroid\QrCode\Encoding\Encoding;
use Endroid\QrCode\ErrorCorrectionLevel\ErrorCorrectionLevelHigh;
use Endroid\QrCode\Label\Font\Font;
use Endroid\QrCode\QrCode;
use Endroid\QrCode\Label\Label;
use Endroid\QrCode\Logo\Logo;
use Endroid\QrCode\RoundBlockSizeMode\RoundBlockSizeModeMargin;
use Endroid\QrCode\Writer\PngWriter;
use Endroid\QrCode\Writer\SvgWriter;
use Endroid\QrCode\Writer\WriterInterface;

class QRGenerator extends BaseController
{
   protected QrCode $qrCode;
   protected WriterInterface $writer;
   protected ?Logo $logo = null;
   protected Label $label;
   protected Font $labelFont;
   protected Color $foregroundColor;
   protected Color $foregroundColor2;
   protected Color $backgroundColor;

   protected string $qrCodeFilePath;

   const UPLOADS_PATH = FCPATH . 'uploads' . DIRECTORY_SEPARATOR;

   public function __construct()
   {
      $this->setQrCodeFilePath(self::UPLOADS_PATH);

      $this->writer = new PngWriter();

      $this->labelFont = new Font(FCPATH . 'assets/fonts/Roboto-Medium.ttf', 14);

      $this->foregroundColor = new Color(44, 73, 162);
      $this->foregroundColor2 = new Color(28, 101, 90);
      $this->backgroundColor = new Color(255, 255, 255);

      if (boolval(env('QR_LOGO'))) {
         // Create logo
         $logo = (new \Config\School)::$generalSettings->logo;
         if (empty($logo) || !file_exists(FCPATH . $logo)) {
            $logo = 'assets/img/logo_sekolah.jpg';
         }
         if (file_exists(FCPATH . $logo)) {
            $fileExtension = pathinfo(FCPATH . $logo, PATHINFO_EXTENSION);
            if ($fileExtension === 'svg') {
               $this->writer = new SvgWriter();
               $this->logo = Logo::create(FCPATH . $logo)
                  ->setResizeToWidth(75)
                  ->setResizeToHeight(75);
            } else {
               $this->logo = Logo::create(FCPATH . $logo)
                  ->setResizeToWidth(75);
            }
         }
      }

      $this->label = Label::create('')
         ->setFont($this->labelFont)
         ->setTextColor($this->foregroundColor);

      // Create QR code
      $this->qrCode = QrCode::create('')
         ->setEncoding(new Encoding('UTF-8'))
         ->setErrorCorrectionLevel(new ErrorCorrectionLevelHigh())
         ->setSize(300)
         ->setMargin(10)
         ->setRoundBlockSizeMode(new RoundBlockSizeModeMargin())
         ->setForegroundColor($this->foregroundColor)
         ->setBackgroundColor($this->backgroundColor);
   }

   public function setQrCodeFilePath(string $qrCodeFilePath)
   {
      $this->qrCodeFilePath = $qrCodeFilePath;
      if (!file_exists($this->qrCodeFilePath)) mkdir($this->qrCodeFilePath, recursive: true);
   }

   public function generateQrSiswa()
   {
      $kelas = $this->getKelasJurusanSlug($this->request->getVar('id_kelas'));
      if ($kelas === false) { // Explicitly check for false
      return $this->response->setJSON(false);
   }
      // Set the full path for QR code generation for this specific class
      $path = self::UPLOADS_PATH . "qr-siswa" . DIRECTORY_SEPARATOR . $kelas . DIRECTORY_SEPARATOR;
      $this->setQrCodeFilePath($path); // This method also creates the directory if it doesn't exist

      $this->generate(
         unique_code: $this->request->getVar('unique_code'),
         nama: $this->request->getVar('nama'),
         nomor: $this->request->getVar('nomor')
      );

      return $this->response->setJSON(true);
   }
   public function generate($nama, $nomor, $unique_code)
   {
      $fileExt = $this->writer instanceof SvgWriter ? 'svg' : 'png';
      $filename = url_title($nama, '-', true) . "_" . url_title($nomor, '-', true) . ".$fileExt";

      // set qr code data
      $this->qrCode->setData($unique_code);

      $this->label->setText($nama);

      // Save it to a file
      $this->writer
         ->write(
            qrCode: $this->qrCode,
            logo: $this->logo,
            label: $this->label
         )
         ->saveToFile(
            path: $this->qrCodeFilePath . $filename
         );

      return $this->qrCodeFilePath . $filename;
   }

   public function downloadQrSiswa($idSiswa = null)
   {
      $siswa = (new SiswaModel)->find($idSiswa);
      if (!$siswa) {
         session()->setFlashdata([
            'msg' => 'Siswa tidak ditemukan',
            'error' => true
         ]);
         return redirect()->back();
      }
      
      try {
       $kelasSlug = $this->getKelasJurusanSlug($siswa['id_kelas']);
         // Use 'tmp' or handle as an error if class slug is not found
         $effectiveSlug = ($kelasSlug === false) ? 'tmp' : $kelasSlug;

         $path = self::UPLOADS_PATH . "qr-siswa" . DIRECTORY_SEPARATOR . $effectiveSlug . DIRECTORY_SEPARATOR;
         $this->setQrCodeFilePath($path);  
         return $this->response->download(
            $this->generate(
               nama: $siswa['nama_siswa'],
               nomor: $siswa['nis'],
               unique_code: $siswa['unique_code'],
            ),
            null,
            true,
         );
      } catch (\Throwable $th) {
         session()->setFlashdata([
            'msg' => $th->getMessage(),
            'error' => true
         ]);
         return redirect()->back();
      }
   }

   public function downloadAllQrSiswa()
   {
     $siswaModel = new SiswaModel();
      $allStudentsToProcess = [];
      $requestedKelasSlug = null; // Slug of the class if one was specified in the request
      $baseQrDir = self::UPLOADS_PATH . 'qr-siswa' . DIRECTORY_SEPARATOR;

      // Ensure the base QR directory exists
      if (!file_exists($baseQrDir)) {
         mkdir($baseQrDir, 0777, true);
      }
      if ($idKelas = $this->request->getVar('id_kelas')) {
       $kelasData = (new KelasModel())->getKelas($idKelas); // Assuming getKelas returns object or array
         if (!$kelasData) {
            session()->setFlashdata(['msg' => 'Kelas tidak ditemukan', 'error' => true]);
            return redirect()->back();
         }
         $requestedKelasSlug = $this->getKelasJurusanSlug($idKelas);
         if ($requestedKelasSlug === false) {
            session()->setFlashdata(['msg' => 'Gagal mendapatkan slug untuk kelas yang diminta.', 'error' => true]);
            return redirect()->back();
         }
         $allStudentsToProcess = $siswaModel->where('id_kelas', $idKelas)->findAll();
         if (empty($allStudentsToProcess)) {
            session()->setFlashdata(['msg' => 'Tidak ada siswa di kelas ini untuk generate QR code.', 'error' => true]);
            return redirect()->back();
         }
         // Hapus isi folder kelas sebelum generate baru
         $kelasDir = $baseQrDir . $requestedKelasSlug . DIRECTORY_SEPARATOR;
         $this->deleteFolderContents($kelasDir);
      } else {
         // No specific class requested, so process all students
         $allStudentsToProcess = $siswaModel->findAll();
         if (empty($allStudentsToProcess)) {
            session()->setFlashdata(['msg' => 'Tidak ada data siswa untuk generate QR code.', 'error' => true]);
            return redirect()->back();
         }
         // Hapus isi seluruh folder qr-siswa sebelum generate baru
         $this->deleteFolderContents($baseQrDir);
      }

      // Generate/Update QR codes for all targeted students
      if (!empty($allStudentsToProcess)) {
         foreach ($allStudentsToProcess as $siswa) {
            $siswaKelasSlug = $this->getKelasJurusanSlug($siswa['id_kelas']);
            if ($siswaKelasSlug === false) {
               log_message('error', "QRGenerator: Tidak dapat menemukan slug kelas untuk siswa ID {$siswa['id_siswa']} (id_kelas: {$siswa['id_kelas']}). QR tidak digenerate.");
               continue; // Skip this student
            }
            $studentSpecificQrDir = $baseQrDir . $siswaKelasSlug . DIRECTORY_SEPARATOR;
            $this->setQrCodeFilePath($studentSpecificQrDir); // Sets $this->qrCodeFilePath and creates dir

            try {
               $this->generate(
                  nama: $siswa['nama_siswa'],
                  nomor: $siswa['nis'],
                  unique_code: $siswa['unique_code']
               );
            } catch (\Throwable $th) {
               log_message('error', "QRGenerator: Gagal generate QR untuk siswa {$siswa['nama_siswa']} (NIS: {$siswa['nis']}): " . $th->getMessage());
            }
         }
      }

    

      // Determine the path to zip
      $pathForZipping = $baseQrDir; // Default: zip the entire 'qr-siswa' folder
      $zipFileSuffix = ''; // Suffix for the zip file name

      if ($requestedKelasSlug) {
         // A specific class was requested, so zip only that class's folder
         $pathForZipping = $baseQrDir . $requestedKelasSlug . DIRECTORY_SEPARATOR;
         $zipFileSuffix = "_{$requestedKelasSlug}";
      }

      $filesInPath = glob($pathForZipping . '*'); // Check for any files/folders
      if (!file_exists($pathForZipping) || empty($filesInPath)) {
         $message = $requestedKelasSlug ?
            "Tidak ada QR Code yang berhasil digenerate untuk kelas '{$requestedKelasSlug}'. Pastikan ada siswa di kelas tersebut." :
            "Tidak ada QR Code yang berhasil digenerate. Pastikan ada data siswa.";
         session()->setFlashdata(['msg' => $message, 'error' => true]);
         return redirect()->back();
      }


      try {
        $outputZipFileName = 'qrcode-siswa' . $zipFileSuffix . '.zip';
         $fullOutputZipPath = self::UPLOADS_PATH . $outputZipFileName;
         $this->zipFolder($pathForZipping, $fullOutputZipPath);
         return $this->response->download($fullOutputZipPath, null, true);
      } catch (\Throwable $th) {
         session()->setFlashdata([
            'msg' => $th->getMessage(),
            'error' => true,
         ]);
         return redirect()->back();
      }
   }
   private function zipFolder(string $folder, string $output)
   {
      $zip = new \ZipArchive;
      $zip->open($output, \ZipArchive::CREATE | \ZipArchive::OVERWRITE);

      // Create recursive directory iterator
      /** @var \SplFileInfo[] $files */
      $files = new \RecursiveIteratorIterator(
         new \RecursiveDirectoryIterator($folder),
         \RecursiveIteratorIterator::LEAVES_ONLY
      );

      foreach ($files as $file) {
         // Skip directories (they would be added automatically)
         if (!$file->isDir()) {
            // Get real and relative path for current file
            $filePath = $file->getRealPath();
            $folderLength = strlen($folder);
            if ($folder[$folderLength - 1] === DIRECTORY_SEPARATOR) {
               $relativePath = substr($filePath, $folderLength);
            } else {
               $relativePath = substr($filePath, $folderLength + 1);
            }

            // Add current file to archive
            $zip->addFile($filePath, $relativePath);
         }
      }
      $zip->close();
   }

   protected function kelas(string $unique_code)
   {
      return self::UPLOADS_PATH . DIRECTORY_SEPARATOR . "qr-siswa/{$unique_code}.png";
   }

   protected function getKelasJurusanSlug(string $idKelas)
   {
      if (empty($idKelas)) {
         log_message('info', "QRGenerator: getKelasJurusanSlug called with empty idKelas.");
         return false;
      }
      $kelasModel = new KelasModel();
      $kelas = $kelasModel->getKelas($idKelas); // Assuming getKelas returns an object or array

      // Check if $kelas is an object with properties, or an array with keys
      if ($kelas && ((is_object($kelas) && isset($kelas->kelas) && isset($kelas->jurusan)) || 
                   (is_array($kelas) && isset($kelas['kelas']) && isset($kelas['jurusan'])))) {
         $namaKelas = is_object($kelas) ? $kelas->kelas : $kelas['kelas'];
         $namaJurusan = is_object($kelas) ? $kelas->jurusan : $kelas['jurusan'];
         return url_title($namaKelas . ' ' . $namaJurusan, '-', true); // separator '-', lowercase true
      } else {
         log_message('warning', "QRGenerator: Kelas data not found or incomplete for id_kelas: {$idKelas}.");
          return false;
       }
    }

    // Tambahkan fungsi hapus isi folder
    private function deleteFolderContents($dir)
    {
      if (!file_exists($dir)) return;
      $files = glob($dir . '*');
      foreach ($files as $file) {
         if (is_dir($file)) {
            $this->deleteFolderContents($file . DIRECTORY_SEPARATOR);
            @rmdir($file);
         } else {
            @unlink($file);
         }
      }
   }
}