// Kiểm tra form đăng nhập
document.querySelector("form").addEventListener("submit", function (e) {
    const email = document.querySelector("input[name='email']").value.trim();
    const password = document.querySelector("input[name='password']").value.trim();

    if (!email || !password) {
        e.preventDefault();
        alert("Vui lòng nhập đầy đủ thông tin đăng nhập.");
    }
});

// Hiệu ứng khi hover trên các button
document.querySelectorAll(".btn-primary").forEach((btn) => {
    btn.addEventListener("mouseenter", () => {
        btn.style.backgroundColor = "#0056b3";
    });
    btn.addEventListener("mouseleave", () => {
        btn.style.backgroundColor = "#007bff";
    });
});
