<?php
include "../koneksi.php";

if (isset($_GET['id'])) {
    $id = $_GET['id'];

    // Ambil data kegiatan (buat hapus fotonya juga)
    $result = mysqli_query($koneksi, "SELECT * FROM kegiatan WHERE id='$id'");
    $data = mysqli_fetch_assoc($result);

    if ($data) {
        $folder = "../assets/img/kegiatan/";
        if ($data['foto'] != "" && file_exists($folder.$data['foto'])) {
            unlink($folder.$data['foto']); // hapus file foto
        }

        // Hapus data dari database
        $delete = mysqli_query($koneksi, "DELETE FROM kegiatan WHERE id='$id'");

        if ($delete) {
            echo "<script>alert('Data berhasil dihapus!'); window.location='kegiatan_index.php';</script>";
        } else {
            echo "<script>alert('Gagal hapus data!'); window.location='kegiatan_index.php';</script>";
        }
    } else {
        echo "<script>alert('Data tidak ditemukan!'); window.location='kegiatan_index.php';</script>";
    }
} else {
    echo "<script>alert('ID tidak ditemukan!'); window.location='kegiatan_index.php';</script>";
}
?>
