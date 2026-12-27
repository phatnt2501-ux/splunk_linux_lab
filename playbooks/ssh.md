# Playbook: SSH (rule 1-3)
1. Phân loại: IP nguồn, tài khoản bị thử, số lần sai. Có đăng nhập thành công sau đó không?
2. Ngăn chặn: chặn IP tấn công bằng tường lửa (`sudo ufw insert 1 deny from <IP>`, khi ufw đã bật và đã cho phép SSH quản trị); nếu đã đăng nhập được thì khóa tài khoản (`sudo usermod -L <user>`) và ngắt phiên.
3. Điều tra: `last`, `~/.ssh/authorized_keys`, crontab, lịch sử lệnh.
4. Phòng ngừa: dùng SSH key, tắt đăng nhập mật khẩu, fail2ban.
