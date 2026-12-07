# ImmortalWrt 24.10 Custom Build — STB ZTE B860H V1 (Amlogic S905X)

Build otomatis via **GitHub Actions** (`ophub/amlogic-s9xxx-openwrt` + ImmortalWrt `24.10` `armsr/armv8`).

## Fitur Terintegrasi
1. **OpenClash + Mihomo Core (Ringan & Powerful)**
   - Core `mihomo-linux-arm64` di `/etc/openclash/core/clash_meta`.
   - Profil ringan [b860h-lite.yaml](files/etc/openclash/config/b860h-lite.yaml): mode `Fake-IP (TUN)`, `log-level: error`, `ipv6: false`, auto-update GeoIP/GeoSite dinonaktifkan secara default agar hemat RAM (1GB pada B860H V1).
2. **AdGuard Home + Integrasi DNS OpenClash**
   - `dnsmasq` diset `port=0` (hanya handle DHCP).
   - AdGuard Home ([AdGuardHome.yaml](files/etc/AdGuardHome/AdGuardHome.yaml)) listen di `0.0.0.0:53`, Web UI di `http://192.168.1.1:3000`, upstream mengarah ke OpenClash `127.0.0.1:7874`.
3. **Auto Detection Modem Rakitan**
   - Driver lengkap (`RNDIS`, `NCM`, `QMI`, `MBIM`, `usb-modeswitch`, `uqmi`, `umbim`).
   - Hotplug [30-modem-autodetect](files/etc/hotplug.d/net/30-modem-autodetect) otomatis mendaftarkan & menaikkan interface `wan_modem`.
4. **Network USB 1 (Input) & USB 2 (Output) + `mactodong`**
   - [20-usb-port-map](files/etc/hotplug.d/net/20-usb-port-map) memetakan USB 1 ke `eth1` (`wan` / Input) dan USB 2 ke `eth2` (`br-lan` / Output).
   - Tool `mactodong` ([/usr/bin/mactodong](files/usr/bin/mactodong)) untuk mengunci MAC Address USB-to-LAN & modem agar tidak berubah/tertukar saat reboot:
     ```sh
     mactodong show
     mactodong lock eth1 AA:BB:CC:DD:EE:01
     mactodong lock eth2 AA:BB:CC:DD:EE:02
     ```
5. **Theme Modern Argon**
   - `luci-theme-argon` + `luci-app-argon-config` aktif sebagai tema default.

## Cara Build via GitHub Actions
1. Buat repository baru di GitHub, lalu push seluruh isi folder ini:
   ```bash
   git init
   git add .
   git commit -m "Initial B860H V1 ImmortalWrt 24.10 build"
   git branch -M main
   git remote add origin https://github.com/<USERNAME>/<REPO>.git
   git push -u origin main
   ```
2. Di GitHub: buka **Settings → Actions → General → Workflow permissions**, pilih **Read and write permissions**, lalu **Save**.
3. Buka tab **Actions → Build ImmortalWrt 24.10 for ZTE B860H V1 → Run workflow**.
4. Setelah selesai, download file `.img.gz` dari **Artifacts** (atau **Releases**).

## Cara Flashing ke B860H V1
1. Ekstrak `.img.gz` lalu tulis ke MicroSD / Flashdisk menggunakan **Rufus** atau **BalenaEtcher**.
2. Pastikan di partisi `BOOT` (`uEnv.txt` / `extlinux/extlinux.conf`) memakai DTB B860H: `meson-gxl-s905x-p212.dtb`.
3. Colok ke STB B860H V1 dan boot ke OpenWrt (`http://192.168.1.1`).
4. Untuk cek `DEVPATH` fisik USB 1 & USB 2 jika perlu penyesuaian:
   ```sh
   logread | grep USB-MAP
   ```
