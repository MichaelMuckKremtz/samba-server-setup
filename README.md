# Raspberry Pi Samba Server Setup

A simple bash script to set up a Samba file server on any Raspberry Pi. It shares the home folder (`/home/pi`) with read/write access for the `pi` user.

## What the Script Does

1. **Updates package list** — Runs `apt-get update` to ensure latest packages are available
2. **Installs Samba** — Installs `samba` and `samba-common-bin`
3. **Configures Samba** — Comments out the default `[pi]` share and adds a new `[pihome]` share pointing to `/home/pi` with read/write access
4. **Restarts services** — Restarts `smbd` and `nmbd` to apply the configuration
5. **Sets Samba password** — Prompts you to set a password for the `pi` user (used when connecting from other devices)

## Prerequisites

- Raspberry Pi running Raspberry Pi OS (Debian-based)
- `sudo` access on the Pi
- Network connectivity (Ethernet or Wi-Fi)

## Usage

### 1. Download the script

Clone this repository or download the script directly:

```bash
git clone https://github.com/YOUR_USERNAME/samba-server-setup.git
cd samba-server-setup
```

Or download just the script:

```bash
wget https://raw.githubusercontent.com/YOUR_USERNAME/samba-server-setup/main/setup_samba.sh
```

### 2. Make it executable

```bash
chmod +x setup_samba.sh
```

### 3. Run the script

```bash
sudo ./setup_samba.sh
```

The script will ask you to set a Samba password for the `pi` user at the end. This is the password you'll use to connect from other devices.

## Connecting to the Share

After running the script, you can access the share from any device on the same network.

### Windows

Open File Explorer and enter in the address bar:

```
\\<PI_IP_ADDRESS>\pihome
```

You'll be prompted for credentials. Use `pi` as the username and the password you set during setup.

### Mac

In Finder, press **Cmd + K** or go to **Go > Connect to Server** and enter:

```
smb://<PI_IP_ADDRESS>/pihome
```

### Linux

In your file manager, enter in the address bar:

```
smb://<PI_IP_ADDRESS>/pihome
```

Or from the terminal:

```bash
smbclient //<PI_IP_ADDRESS>/pihome -U pi
```

### Find Your Pi's IP Address

Run the following on your Raspberry Pi:

```bash
hostname -I
```

The script will also display the IP address and connection URLs when it finishes.

## Share Configuration

The script creates the following Samba share:

| Setting         | Value          |
|-----------------|----------------|
| Share name      | `pihome`       |
| Path            | `/home/pi`     |
| Browseable      | Yes            |
| Writable        | Yes            |
| Guest access    | No             |
| Valid users     | `pi`           |
| Create mask     | `0644`         |
| Directory mask  | `0755`         |

## Troubleshooting

### Cannot connect to the share

- Make sure the Pi and your computer are on the same network
- Verify the Pi's IP address with `hostname -I`
- Check that Samba services are running: `systemctl status smbd`

### Wrong password

Reset the Samba password with:

```bash
sudo smbpasswd pi
```

### Samba not starting

Check the Samba configuration for errors:

```bash
testparm
```

## License

MIT
