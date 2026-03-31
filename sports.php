<!-- Trang quan ao the thao -->

<?php include('includes/header.php'); ?>

<div class="product-section">
    <h2>Sản phẩm thời trang thể thao</h2>
    <div class="product-grid">
        <?php
        // Kết nối tới cơ sở dữ liệu
        $host = "localhost";
        $user = "root";
        $pass = "";
        $db   = "ClothingShopProject";

        $conn = new mysqli($host, $user, $pass, $db);

        if ($conn->connect_error) {
            die("Lỗi kết nối: " . $conn->connect_error);
        }

        // Câu truy vấn SQL để lọc sản phẩm theo category = 'sports'
        $sql = "SELECT id, name, imgname, Price FROM product WHERE catagory = 'sports' ORDER BY id DESC";
        $result = $conn->query($sql);

        // Kiểm tra có sản phẩm không
        if ($result->num_rows > 0) {
            // Hiển thị các sản phẩm
            while ($row = $result->fetch_assoc()) {
                echo "<div class='product-card'>";
                echo "<img src='images/" . $row['imgname'] . "' alt='" . $row['name'] . "' width='150'>";
                echo "<div class='product-info'>";
                echo "<h3>" . $row['name'] . "</h3>";
                echo "<p>" . number_format($row['Price'], 2) . " VND</p>";
                echo "<button>Thêm vào giỏ hàng</button>";
                echo "</div>"; // Đóng product-info div
                echo "</div>"; // Đóng product-card div
            }
        } else {
            echo "<p>Hiện tại không có sản phẩm nào trong danh mục thời trang thể thao</p>";
        }

        // Đóng kết nối cơ sở dữ liệu
        $conn->close();
        ?>
    </div> <!-- Đóng product-grid -->
</div> <!-- Đóng product-section -->

<?php include('includes/footer.php'); ?>
