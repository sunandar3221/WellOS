# 🌌 WellOS Linux

**WellOS** adalah distribusi Linux independen berbasis **Arch Linux** yang dirancang siap pakai (*Plug and Play*) untuk gaming, performa tinggi, dan stabilitas hardware laptop (terutama chipset Intel Gemini Lake / Apollo Lake / Everest ES8336 & modern hardware) dengan lingkungan desktop **KDE Plasma 6**.

---

## 📸 Screenshots

### 1. Calamares Graphical Installer
Tampilan installer visual Calamares ber-branding WellOS untuk memudahkan partisi, pemilihan user, dan proses instalasi sistem:

![Calamares Installer](docs/screenshots/calamares-installer.png)

---

### 2. Desktop Siap Pakai (Pas Selesai Install)
Lingkungan desktop KDE Plasma 6 setelah selesai diinstall, lengkap dengan Fastfetch WellOS ASCII, driver hardware, audio PipeWire latensi rendah, CPU Performance governor, dan Wine gaming environment:

![WellOS Desktop Fastfetch](docs/screenshots/desktop-installed.png)

---

## 🚀 Fitur Utama WellOS

1. **Pre-configured Audio System (Anti-Bug ES8336):**
   - Terintegrasi daemon watchdog [`audio-guardian`](airootfs/usr/local/bin/audio-guardian) untuk mencegah suara hilang setelah boot/CSE timeout.
   - Buffer suara PipeWire dikunci pada 1024 sampel (48 kHz) untuk latensi rendah tanpa beban CPU.
   - Idle suspension WirePlumber dinonaktifkan otomatis.

2. **Gaming & Wine Siap Pakai (Out of the Box):**
   - **Wine Staging**, DXVK, Wine-Mono, Wine-Gecko, dan Winetricks terpasang langsung.
   - Pustaka grafis 32-bit & 64-bit lengkap (Vulkan Intel, Radeon, Mesa, PulseAudio 32-bit).
   - Pengaturan registry Direct3D otomatis (`csmt=1`, `VideoMemorySize=2048 MB`, `AlwaysOffscreen=enabled`).
   - Variabel lingkungan global (`WINE_LARGE_ADDRESS_AWARE=1` untuk RAM 4 GB pada game 32-bit, NTSync/FSync aktif, dan log debugging dimatikan).

3. **Performa CPU & Kernel Maksimal:**
   - CPU Governor otomatis terkunci di mode **Performance** (hingga turbo clock 2.69+ GHz) via `cpupower.service`.
   - Modul kernel Intel HuC hardware acceleration diaktifkan (`options i915 enable_guc=2`).
   - Pengaturan storage & scheduler low-latency (`vm.dirty_ratio = 10`, `kernel.sched_cfs_bandwidth_slice_us = 3000`).
   - Touchpad fix: *Disable While Typing* dimatikan sehingga bisa berjalan dengan tombol WASD sambil menggeser touchpad/mouse.

4. **Tampilan & Identitas Eksklusif:**
   - Lingkungan desktop **KDE Plasma 6** dengan tema gelap bersih, akselerasi mulus, dan tearing aktif untuk zero display lag.
   - **Custom Fastfetch ASCII Art:** Menampilkan logo dan identitas **WellOS Linux** saat membuka terminal.
   - `/etc/os-release` dan identitas distro berbasis WellOS Linux.

5. **Installer Grafis Calamares:**
   - Dilengkapi installer visual **Calamares** dengan branding WellOS untuk memudahkan partisi, pemilihan user, dan instalasi sistem ke SSD/HDD.

---

## 🛠️ Cara Membangun ISO lewat GitHub Actions

Distro ini telah dikonfigurasi untuk di-build secara otomatis di cloud menggunakan **GitHub Actions**:

1. Buat repositori baru di akun GitHub Anda (misalnya bernama `WellOS`).
2. Masuk ke folder projek dan lakukan git push:
   ```bash
   cd ~/WellOS
   git add .
   git commit -m "Update WellOS: Fix ASCII art and add release screenshots"
   git branch -M main
   git remote add origin https://github.com/USERNAME_ANDA/WellOS.git
   git push -u origin main
   ```
3. Buat Tag Release untuk memicu pembuatan GitHub Release otomatis:
   ```bash
   git tag -a v1.0.0 -m "Release WellOS Linux v1.0.0"
   git push origin v1.0.0
   ```
4. Buka tab **Actions** di repositori GitHub Anda.
5. Workflow **Build WellOS ISO** akan otomatis berjalan membangun file ISO menggunakan container resmi `archiso`.
6. Setelah build selesai, file ISO (`wellos-<tanggal>-x86_64.iso`), checksum `sha256sum.txt`, dan screenshot visual akan otomatis dipublish ke halaman **Releases** GitHub!

---

## 💻 Cara Build ISO secara Lokal (Opsional)

Jika ingin mengompilasi ISO langsung di laptop Anda:
```bash
cd ~/WellOS
sudo ./build.sh
```
File ISO akan dihasilkan di dalam folder `./out/`.
