<?php
include 'includes/connection.php';

if (isset($_GET['id'])) {
    $id = $_GET['id'];
    $sql = "SELECT * FROM product WHERE id='$id'";
    $result = $conn->query($sql);
    $product = $result->fetch_assoc();
} else {
    header("location: admin_home.php");
}

if (isset($_POST['edit_product'])) {
    $name = $_POST['name'];
    $price = $_POST['price'];
    $category = $_POST['category'];
    $imgname = $_FILES['image']['name'];
    $imgtmp = $_FILES['image']['tmp_name'];
    if ($imgname) {
        $target_dir = "images/";
        move_uploaded_file($imgtmp, $target_dir . $imgname);
        $sql = "UPDATE product SET name='$name', Price='$price', catagory='$category', imgname='$imgname' WHERE id='$id'";
    } else {
        $sql = "UPDATE product SET name='$name', Price='$price' , catagory='$category' WHERE id='$id'";
    }
    if ($conn->query($sql) === TRUE) {
        header("location: admin_home.php");
    } else {
        echo "Error: " . $conn->error;
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Product</title>
</head>
<body>

    <h2>Edit Product</h2>
    <form action="edit_product.php?id=<?php echo $id; ?>" method="POST" enctype="multipart/form-data">
        <label>Name:</label>
        <input type="text" name="name" value="<?php echo $product['name']; ?>" required><br><br>
        <label>Price:</label>
        <input type="number" name="price" value="<?php echo $product['Price']; ?>" required><br><br>
        <label>Category:</label>
        <select name="category" required>
            <option value="men" <?php echo ($product['catagory'] == 'men') ? 'selected' : ''; ?>>Nam</option>
            <option value="women" <?php echo ($product['catagory'] == 'women') ? 'selected' : ''; ?>>Nữ</option>
            <option value="kids" <?php echo ($product['catagory'] == 'kids') ? 'selected' : ''; ?>>Trẻ em</option>
            <option value="sports" <?php echo ($product['catagory'] == 'sports') ? 'selected' : ''; ?>>Đồ thể thao</option>
            <option value="sales" <?php echo ($product['catagory'] == 'sales') ? 'selected' : ''; ?>>Hàng khuyến mãi</option>
        </select><br><br>
        <label>Image:</label>
        <input type="file" name="image"><br><br>
        <button type="submit" name="edit_product">Save Changes</button>
    </form>

</body>
</html>
