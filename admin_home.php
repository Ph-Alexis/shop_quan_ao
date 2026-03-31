<?php
 include'includes/header.php';
 SESSION_START();

if(isset($_SESSION['auth']))
{
   if($_SESSION['auth']!=1)
   {
       header("location:login.php");
   }
}
else
{
   header("location:login.php");
}
include'includes/connection.php';

// Them san pham
if (isset($_POST['add_product'])) {
    $name = $_POST['name'];
    $price = $_POST['price'];
    $category = $_POST['category'];
    $imgname = $_FILES['image']['name'];
    $imgtmp = $_FILES['image']['tmp_name'];
    $target_dir = "images/";
    move_uploaded_file($imgtmp, $target_dir . $imgname);
    
    $sql = "INSERT INTO product (name, Price,catagory, imgname) VALUES ('$name', '$price','$category', '$imgname')";
    if ($conn->query($sql) === TRUE) {
        echo "Đã thêm sản phẩm thành công";
    } else {
        echo "Error: " . $conn->error;
    }
}

// Sua san pham
if (isset($_POST['edit_product'])) {
    $id = $_POST['id'];
    $name = $_POST['name'];
    $price = $_POST['price'];
    $category = $_POST['category'];
    $imgname = $_FILES['image']['name'];
    $imgtmp = $_FILES['image']['tmp_name'];
    if ($imgname) {
        $target_dir = "images/";
        move_uploaded_file($imgtmp, $target_dir . $imgname);
        $sql = "UPDATE product SET name='$name', Price='$price', imgname='$imgname' WHERE id='$id'";
    } else {
        $sql = "UPDATE product SET name='$name', Price='$price' WHERE id='$id'";
    }
    if ($conn->query($sql) === TRUE) {
        echo "Product updated successfully!";
    } else {
        echo "Error: " . $conn->error;
    }
}

// Xoa san pham
if (isset($_GET['delete'])) {
    $id = $_GET['delete'];
    $sql = "DELETE FROM product WHERE id='$id'";
    if ($conn->query($sql) === TRUE) {
        echo "Product deleted successfully!";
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
    <title>Document</title>
    <link rel="stylesheet" href="css/home.css">

</head>
<body>
    <div class="">        
        <!-- Add Product Form -->
        <h2>Add New Product</h2>
        <form action="admin_home.php" method="POST" enctype="multipart/form-data">
            <label>Name:</label>
            <input type="text" name="name" required><br><br>
            <label>Price:</label>
            <input type="number" name="price" required><br><br>
            <label>Category:</label>
            <select name="category" required>
                <option value="men">Nam</option>
                <option value="women">Nữ</option>
                <option value="kids">Trẻ em</option>
                <option value="sports">Đồ thể thao</option>
                <option value="sales">Hàng khuyến mãi</option>
            </select><br><br>
            <label>Image:</label>
            <input type="file" name="image" required><br><br>
            <button type="submit" name="add_product">Add Product</button>
        </form>
        
        <!-- List Products -->
        <h2>Product List</h2>
        <table>
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Price</th>
                    <th>Category</th>
                    <th>Image</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <?php
                $sql = "SELECT id, name, Price, catagory, imgname FROM product ORDER BY id DESC";
                $result = $conn->query($sql);
                if ($result->num_rows > 0) {
                    while ($row = $result->fetch_assoc()) {
                        echo "<tr>";
                        echo "<td>" . $row["name"] . "</td>";
                        echo "<td>" . number_format($row["Price"], 2) . " VND</td>";
                        echo "<td>" . $row["catagory"] . "</td>";
                        echo "<td><img src='images/" . $row["imgname"] . "' width='50'></td>";
                        echo "<td>
                            <a href='edit_product.php?id=" . $row["id"] . "'>Edit</a> | 
                            <a href='admin_home.php?delete=" . $row["id"] . "'>Delete</a>
                        </td>";
                        echo "</tr>";
                    }
                }
                ?>
            </tbody>
        </table>
    </div>
    
</body>
</html>