// Danh sách ảnh nền
const images = [
    'images/tiem1.jpg',
    'images/cafe.jpg',
    'images/menu.jpg',
    'images/cf2.jpg',
    'images/banh.jpg',
    'images/cf3.jpg',
    'images/cf4.jpg',
    'images/cafe.jpg',
    'images/cafee.jpg',
    'images/cf7.jpg',
];

let index = 0;
let showingBg1 = true;

const bg1 = document.getElementById('bg1');
const bg2 = document.getElementById('bg2');

function changeBackgroundSmoothly() {
    const nextImg = images[index];
    if (showingBg1) {
        bg2.style.backgroundImage = `url('${nextImg}')`;
        bg2.classList.remove('hidden');
        bg2.classList.add('visible');
        bg1.classList.remove('visible');
        bg1.classList.add('hidden');
    } else {
        bg1.style.backgroundImage = `url('${nextImg}')`;
        bg1.classList.remove('hidden');
        bg1.classList.add('visible');
        bg2.classList.remove('visible');
        bg2.classList.add('hidden');
    }
    showingBg1 = !showingBg1;
    index = (index + 1) % images.length;
}

//chuyển ảnh nền mỗi 10 giây
setInterval(changeBackgroundSmoothly, 10000);
changeBackgroundSmoothly();


//đổi ngôn ngữ giao diện
function switchLanguage(lang) {
    const isVietnamese = lang === 'vi';

    // Cập nhật giá trị cho input hidden lang
    const langInput = document.getElementById('lang');
    if (langInput) {
        langInput.value = lang;
    }

    // Cập nhật nội dung giao diện
    document.getElementById('title-text').innerText = isVietnamese ? 'QUẢN LÝ QUÁN CAFE' : 'CAFE MANAGER';
    document.getElementById('brand-text').innerText = isVietnamese ? 'Quán cafe uống là mê' : 'Cafe you love to sip';
    document.getElementById('tagline-text').innerText = isVietnamese ? 'Đăng nhập để bắt đầu trải nghiệm' : 'Login to start your journey';

    document.getElementById('username').placeholder = isVietnamese ? 'Tên đăng nhập / Số điện thoại' : 'Username / Phone';
    document.getElementById('password').placeholder = isVietnamese ? 'Mật khẩu' : 'Password';

    document.getElementById('submit-btn').innerText = isVietnamese ? 'ĐĂNG NHẬP' : 'LOGIN';
    document.getElementById('forgot-link').innerText = isVietnamese ? 'Quên mật khẩu?' : 'Forgot password?';
    document.getElementById('create-link').innerText = isVietnamese ? 'Tạo tài khoản mới' : 'Create new account';
}

document.getElementById("submit-btn").addEventListener("click", function () {
    this.disabled = true;
    this.innerText = "Đang đăng nhập...";
    this.form.submit();
});