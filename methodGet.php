<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Belajar Method GET dan POST</title>
</head>
<body>
    <form method="post">
        Masukkan username : <br>
        <input type="text" name="username"> <br>
        Masukkan Password : <br>
        <input type="password" name="password"> <br>
        <button type="simpan">Simpan</button>
        <button type="reset">Reset</button>
    </form>
    <hr>
    <?php
    if (isset($_POST['username']) && isset($_POST['password'])) {
        echo $_POST['username'] . "<br>";
        echo $_POST['password'] . "<br>";
    }
    ?>
</body>
</html>