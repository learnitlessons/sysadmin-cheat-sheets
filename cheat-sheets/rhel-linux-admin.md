# RHEL / Linux admin cheat sheet

```bash
# Users and sudo
useradd -m -s /bin/bash alice && passwd alice
usermod -aG wheel alice            # RHEL: wheel group = sudo
visudo -f /etc/sudoers.d/alice     # never edit sudoers directly
id alice; last -n 10

# Swap file
fallocate -l 2G /swapfile && chmod 600 /swapfile
mkswap /swapfile && swapon /swapfile
echo '/swapfile none swap sw 0 0' >> /etc/fstab
swapon --show; free -h

# Firewall (firewalld)
firewall-cmd --state
firewall-cmd --permanent --add-service=https
firewall-cmd --permanent --add-port=8080/tcp
firewall-cmd --reload && firewall-cmd --list-all

# SSH hardening (/etc/ssh/sshd_config) - keep a second session open while testing
#   PermitRootLogin no
#   PasswordAuthentication no     # only after keys work
sshd -t && systemctl reload sshd

# fail2ban
dnf install -y epel-release fail2ban
printf '[sshd]\nenabled = true\nmaxretry = 5\nbantime = 1h\n' > /etc/fail2ban/jail.d/sshd.local
systemctl enable --now fail2ban && fail2ban-client status sshd

# Services, logs, disks
systemctl status sshd; journalctl -u sshd --since "1 hour ago"
df -hT; du -xh / --max-depth=1 2>/dev/null | sort -h | tail
getenforce; ausearch -m avc -ts recent       # SELinux denials
```
