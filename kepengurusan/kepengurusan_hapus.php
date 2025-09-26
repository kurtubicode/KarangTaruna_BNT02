<?php
include "../koneksi.php";
$id = intval($_GET['id']);
mysqli_query($koneksi,"DELETE FROM kepengurusan WHERE id='$id'");
header("Location: kepengurusan_index.php");
