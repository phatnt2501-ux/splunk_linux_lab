# Splunk Linux Detection Lab

Phát hiện tấn công SSH và web trên Linux bằng Splunk.

> **Trạng thái:** chưa kiểm thử trên lab. Cập nhật bảng dưới sau khi chạy.

```mermaid
flowchart LR
    K[Kali 192.168.56.20] -->|SSH, HTTP| U[Ubuntu 192.168.56.10<br/>sshd + Nginx + Splunk]
```

## Bắt đầu
1. [Dựng lab](docs/setup.md)
2. Trên Kali, chạy lần lượt `bash scripts/attack/<tên>.sh`, mỗi kịch bản cách nhau hơn 5 phút.
3. Chờ 6-10 phút, xem **Activity > Triggered Alerts** và dashboard.

## Kết quả kiểm thử
| Rule | MITRE ATT&CK | Script | Phát hiện? | Ảnh |
|---|---|---|---|---|
| SSH brute force | T1110.001 | 1 | | |
| Nhiều username | T1110 / T1087 | 2 | | |
| Thành công sau nhiều lần sai | T1110 / T1078 | 1 | | |
| Quét thư mục web | T1595.003 | 3 | | |
| Injection / traversal | T1190 | 4 | | |

## Hạn chế
- Splunk nằm cùng máy bị tấn công, thực tế nên tách SIEM.
- Ngưỡng chỉ phù hợp cho lab.
- Đợt tấn công kéo dài qua hai lần chạy alert có thể bị chia nhỏ; tấn công chậm sẽ lọt.
- Rule web chỉ đọc URL, không thấy nội dung POST.

Chỉ chạy script trong lab của bạn.
"# splunk_linux_lab" 
