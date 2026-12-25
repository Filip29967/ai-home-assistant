# 2. Wake up on lan

Configuring wake-on-lan

PC1 is running on arch linux and macbook on macOS

## Arch linux
Enabling WOL

```bash
sudo ethtool -s <NIC name> wol g
```
Setting that WOL will be enabled after reboot

```bash
sudo nmcli con mod "Wired connection 1" 802-3-ethernet.wake-on-lan magic
```
In uefi settings I enabled option „PCIE Devices Power On”, so I can wake up
PC when it is turned off not only in sleep mode

After checking if WOL is working I added MAC addresses to secret env file and 
wrote a script that wakes up device and checks if ssh connection is established

## macbook

I didn't set up WOL on mac, beacuse is not that necessary. 
Macbook is always in sleep mode and I am mainly working on it.
