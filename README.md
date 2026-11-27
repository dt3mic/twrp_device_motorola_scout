# TWRP device tree for Motorola Edge 60 Fusion (scout)

<img width="160" height="212" alt="image" src="https://github.com/user-attachments/assets/f74504cf-3435-4d33-b9d4-b96b1195f2b3" />

# Device Specifications

| Basic                        | Spec Sheet                                                                    |
| ---------------------------: | :-----------------------------------------------------------------------------|
| Chipset                      | Mediatek Dimensity 7300 (MT6878b)                                             |
| CPU                          | Octa-core (4x 2.5 GHz Cortex-A78 and 4x 2.0 GHz Cortex-A55)                   |
| GPU                          | Mali-G615 MC2                                                                 |
| Memory                       | 8/12 GB RAM (LPDDR4X)                                                         |
| Shipped OS                   | Android 15                                                                    |
| Storage                      | 128/256/512 GB (UFS 2.2)                                                      |
| SIM                          | 1 Nano-SIM + eSIM                                                             |
| MicroSD                      | Yes                                                                           |
| Battery                      | 5500mAh Li-ion (non-removable), 68W fast charge                               |
| Dimensions                   | 161.2 x 73.08 x 8.25 mm                                                       |
| Display                      | 6.67" 2712x1220 pixels, 20:9 ratio, 120Hz (446 PPI)                           |
| Rear Camera 1                | 50 MP, f/1.88 OIS                                                             |
| Rear Camera 2                | 13 MP, f/2.2, (macro)                                                         |
| Front Camera                 | 32 MP, f/2.2                                                                  |
| Fingerprint                  | under display, optical                                                        |
| Sensors                      | accelerometer, gyroscope, light sensor, proximity sensor, compass, SAR sensor |
| Extras                       | Dual speakers, NFC, HDR10+ support, Always on Display                         |

# Checks
Blocking checks
- [✔] Correct screen/recovery size
- [✔] Working Touch, screen
- [✖] Backup to internal/microSD (No SD card slot)
- [✖] Restore from internal/microSD (No SD card slot)
- [✔] reboot to system
- [✔] ADB

Medium checks
- [✔] update.zip sideload
- [✔] UI colors (red/blue inversions)
- [✔] Screen goes off and on
- [✔] F2FS/EXT4 Support, exFAT/NTFS where supported
- [✔] all important partitions listed in mount/backup lists
- [✖] backup/restore to/from external (USB-OTG) storage
- [✔] decrypt /data
- [✔] Correct time
- [✖] USB-OTG (flash drive) (W.I.P)

Minor checks
- [✔] reboot to bootloader
- [✔] reboot to recovery
- [✔] poweroff
- [✔] battery level
- [✖] temperature (thermal zone not available during recovery)
- [✖] encrypted backups
- [✖] input devices via USB (USB-OTG) - keyboard and mouse
- [✖] USB mass storage export
- [✔] set brightness
- [✔] vibrate
- [✔] screenshot
- [✖] partition SD card (No SD card slot)
- [✔] Fastbootd

## To Build with OrangeFox manifest
**Clone manifest ofrp-14.1**
```bash
sudo apt install git
sudo apt install repo
sudo apt install git aria2 -y
git clone https://gitlab.com/OrangeFox/misc/scripts
cd scripts
sudo bash setup/android_build_env.sh
sudo bash setup/install_android_sdk.sh
```
**Sync manifest ofrp-14.1**
```bash
mkdir ~/OrangeFox_sync
cd ~/OrangeFox_sync
git clone https://gitlab.com/OrangeFox/sync.git
cd ~/OrangeFox_sync/sync/
./orangefox_sync.sh --branch 14.1 --path ~/fox_14.1
```
**Cloning the device tree**
```bash
cd ~/fox_14.1
git clone https://github.com/dt3mic/twrp_device_motorola_scout -b twrp-14.1 device/motorola/scout
```
**Build**
```bash
build/envsetup.sh; lunch twrp_scout-ap2a-eng && mka adbd vendorbootimage
```
## To Build with TeamWin manifest (Not Reccomended/Broken)
**Clone manifest twrp-12.1**
```bash
sudo apt install git
sudo apt install repo
mkdir ~/twrp_12.1
cd ~/twrp_12.1
repo init -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp -b twrp-14.1
```
**Sync manifest twrp-12.1**
```bash
repo sync
```
**Cloning the device tree**
```bash
cd ~/twrp_12.1
git clone https://github.com/dt3mic/twrp_device_motorola_scout -b twrp-14.1 device/motorola/scout
```
**Build**
```bash
export ALLOW_MISSING_DEPENDENCIES=true; . build/envsetup.sh; lunch twrp_scout-eng
mka vendorbootimage
```
## Common Fixes
- Terminal Closing after 2 Minutes: run this command to disable systemd-oomd which causes Terminal to close if high memory usage (Ubuntu 22.04 and Later)
```bash
systemctl disable --now systemd-oomd
```
To check if it worked run this command
```bash
systemctl is-enabled systemd-oomd
```
The output should be
```bash
disabled
```
