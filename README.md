# wPassport+ (WD Passport Security for Linux)

เครื่องมือและแอป GUI สำหรับจัดการการเข้ารหัสฮาร์ดแวร์ (Hardware Encryption) ของไดรฟ์ **Western Digital My Passport** บน Linux (ทดสอบบน Fedora / GNOME)

## ฟีเจอร์หลัก

- **Unlock & Mount**: ปลดล็อกไดรฟ์ WD My Passport ที่ใส่รหัสผ่านไว้ และสั่ง rescan SCSI อัตโนมัติเพื่อให้ระบบ mount พาร์ติชันใช้งานได้ทันที
- **Check Drive Status**: ตรวจสอบสถานะการล็อกและรูปแบบการเข้ารหัสของไดรฟ์ (เช่น AES-256-XTS)
- **Set / Change / Remove Password**: ตั้ง เปลี่ยน หรือลบรหัสผ่านของไดรฟ์ผ่านหน้าต่าง Terminal (`ptyxis`, `gnome-terminal`, หรือ `xterm`)
- **ข้าม Virtual CD อัตโนมัติ**: แก้ปัญหาไดรฟ์รุ่นที่แสดงทั้งฮาร์ดดิสก์ (`/dev/sdX`) และซีดีจำลอง (`Virtual CD` `/dev/sr0`) จนขึ้นข้อความ `Multiple Western Digital Passport devices found`

## โครงสร้างโปรเจกต์

```text
wPassport+/
├── bin/
│   ├── wdpassport-utils.py       # สคริปต์ Python หลักสำหรับสื่อสาร SCSI กับไดรฟ์ WD
│   └── wdpassport-security-gui   # หน้าต่าง GUI (Zenity) สำหรับเปิดจากเมนูแอป
├── desktop/
│   └── wdpassport-security.desktop
├── install.sh                    # สคริปต์ติดตั้งลง /usr/local/bin และเมนูแอป
├── uninstall.sh                  # สคริปต์ถอนการติดตั้ง
└── README.md
```

## ความต้องการของระบบ (Dependencies)

- `python3`
- `python3-pyudev` (`pyudev`)
- `py3_sg` (สำหรับส่งคำสั่ง SCSI generic)
- `zenity` (สำหรับหน้าต่าง GUI)
- `polkit` (`pkexec`)
- `ptyxis` / `gnome-terminal` / `xterm` (สำหรับเมนูเปลี่ยนรหัสผ่าน)

## วิธีติดตั้ง

```bash
chmod +x install.sh uninstall.sh
./install.sh
```

ระบบจะขอสิทธิ์ผู้ดูแลผ่าน `pkexec` และติดตั้งไฟล์ไปยัง:
- `/usr/local/bin/wdpassport-utils.py`
- `/usr/local/bin/wdpassport-utils` (symlink)
- `/usr/local/bin/wdpassport-security-gui`
- `/usr/share/applications/wdpassport-security.desktop`

## วิธีใช้งาน

### 1. ใช้งานผ่านหน้าต่าง GUI
เปิดเมนูแอปแล้วค้นหา **WD Passport Security** แล้วเลือกคำสั่งที่ต้องการ:
- **unlock**: ใส่รหัสผ่านเพื่อปลดล็อกและ mount ไดรฟ์
- **status**: ดูสถานะการล็อกและประเภทการเข้ารหัส
- **change**: เปิด Terminal เพื่อตั้ง เปลี่ยน หรือลบรหัสผ่าน

### 2. ใช้งานผ่าน Terminal (CLI)

```bash
# ตรวจสอบสถานะไดรฟ์
sudo /usr/local/bin/wdpassport-utils

# ปลดล็อกและ rescan เพื่อ mount
sudo /usr/local/bin/wdpassport-utils -u -m

# เปลี่ยนหรือลบรหัสผ่าน (ไดรฟ์ต้องปลดล็อกอยู่ก่อน)
sudo /usr/local/bin/wdpassport-utils -c

# ระบุอุปกรณ์เอง (กรณีเสียบหลายลูก)
sudo /usr/local/bin/wdpassport-utils -d /dev/sdb -u -m
```

## บันทึกการแก้ไขล่าสุด

- กรองอุปกรณ์ CD-ROM / Virtual CD (`/dev/sr*`, `ID_TYPE=cd`, `ID_CDROM=1`, และ SCSI device type ที่ไม่ใช่ `0`) ออกจากขั้นตอนค้นหาไดรฟ์ เพื่อแก้ปัญหา `Multiple Western Digital Passport devices found`
- ปิด file handle ของอุปกรณ์ก่อนสั่ง delete/rescan SCSI ใน `enable_mount`
- ใช้ path เต็ม `/usr/local/bin/wdpassport-utils.py` และ `/usr/bin/python3` กับ `pkexec` และ `sudo`
- เพิ่ม `--no-markup` ในคำสั่ง `zenity` เพื่อป้องกันข้อความ error ที่มี `<` `>` `&` แสดงผลผิดพลาด
- รองรับ `ptyxis` ซึ่งเป็น Terminal หลักของ Fedora GNOME

## ถอนการติดตั้ง

```bash
./uninstall.sh
```
