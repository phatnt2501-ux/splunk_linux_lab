# Dựng lab

## Máy ảo (VirtualBox)
| Máy | RAM | IP Host-only |
|---|---|---|
| Ubuntu Server 24.04 | 6-8 GB | 192.168.56.10 |
| Kali (bản VirtualBox) | 2-4 GB | 192.168.56.20 |

Mỗi máy: Adapter 1 NAT, Adapter 2 Host-only.

## Cài Splunk trên Ubuntu
Tải Splunk Enterprise (.deb) trên máy thật, chép sang bằng `scp splunk-*.deb user@192.168.56.10:~`.
```bash
sudo dpkg -i splunk-*.deb
sudo chown -R splunk:splunk /opt/splunk
sudo -u splunk /opt/splunk/bin/splunk start --accept-license
```
Alert cần bản dùng thử 60 ngày, bản Free không có alert.

## Cài lab
```bash
git clone <URL repo của bạn> splunk-linux-lab && cd splunk-linux-lab
sudo bash scripts/setup/setup-ubuntu.sh
```
Mở http://192.168.56.10:8000, chọn app **Linux Detection Lab**.

Kiểm tra (đăng nhập SSH và mở trang web một lần trước):
```spl
index=linux OR index=web | stats count BY index source
```

## Lỗi thường gặp
- Không có log: kiểm tra `id splunk` có nhóm `adm`, rồi restart Splunk.
- Không có alert: chạy thử truy vấn trong `detections/` với Last 60 minutes.
