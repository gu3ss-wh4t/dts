# Netis NX31

WRT router page - <https://openwrt.org/toh/netis/nx31>
Local WRT files route: */home/asc11/Documents/NetisNX31/*

1. Login to a router via ssh and create a backup.
2. Create a */backup* dir inside the */tmp* just in case.
3. Load WRT files to a router's /tmp:*uboot, preloader and sysupgrade*
4. Download tftp server like *dnsmasq*
5. Connect a router directly and set a static IP
6.

**Router:**

    ```sh
    # Web Interface credentials
    ssh admin@192.168.1.1 

    # Backup
    cat /dev/mtd0 | gzip -1 -c > /tmp/backup/mtd0_spi0.0.bin.gz
    cat /dev/mtd1 | gzip -1 -c > /tmp/backup/mtd1_BL2.bin.gz
    cat /dev/mtd2 | gzip -1 -c > /tmp/backup/mtd2_u-boot-env.bin.gz
    cat /dev/mtd3 | gzip -1 -c > /tmp/backup/mtd3_Factory.bin.gz
    cat /dev/mtd4 | gzip -1 -c > /tmp/backup/mtd4_FIP.bin.gz
    cat /dev/mtd5 | gzip -1 -c > /tmp/backup/mtd5_ubi.bin.gz
    ```

**All host(CachyOS):**

-O is needed as there is no sftp server installed on a router.
Also, u need to download each file separately.

    ```sh
    # Download backup files
    scp -O admin@192.168.1.1:/tmp/backup/mtd0_spi0.0.bin.gz /home/asc11/Documents/NetisNX31/backup/
    scp -O admin@192.168.1.1:/tmp/backup/mtd1_BL2.bin.gz /home/asc11/Documents/NetisNX31/backup/
    scp -O admin@192.168.1.1:/tmp/backup/mtd2_u-boot-env.bin.gz /home/asc11/Documents/NetisNX31/backup/
    scp -O admin@192.168.1.1:/tmp/backup/mtd3_Factory.bin.gz /home/asc11/Documents/NetisNX31/backup/
    scp -O admin@192.168.1.1:/tmp/backup/mtd4_FIP.bin.gz /home/asc11/Documents/NetisNX31/backup/
    scp -O admin@192.168.1.1:/tmp/backup/mtd5_ubi.bin.gz /home/asc11/Documents/NetisNX31/backup/

    # Load WRT files to a router
    scp -O ./bl31-uboot.fip admin@192.168.1.1:/tmp/
    scp -O ./preloader.bin admin@192.168.1.1:/tmp/
    scp -O ./squashfs-sysupgrade.itb admin@192.168.1.1:/tmp/

    # Get TFTP server
    sudo pacman -S dnsmasq

    # Set static IP
    nmcli connection show
    # Set the IP and Netmask
    sudo nmcli connection modify "Wired connection 1" ipv4.addresses 192.168.1.254/24
    # Set the method to manual so it doesn't try to use DHCP
    sudo nmcli connection modify "Wired connection 1" ipv4.method manual
    # Apply the changes by restarting the connection
    sudo nmcli connection up "Wired connection 1"
    ip addr show # should now show inet 192.168.1.254/24

    ip link # identify an interface name for the next command
    # Start TFTP server
    sudo dnsmasq --no-daemon --port=0 --interface=eno1 --bind-interfaces --enable-tftp --tftp-root=/home/asc11/Documents/NetisNX31/

    # Revert static IP
    sudo nmcli connection modify "Wired connection 1" ipv4.method auto ipv4.addresses ""
    sudo nmcli connection down "Wired connection 1"
    sudo nmcli connection up "Wired connection 1"

    ```
