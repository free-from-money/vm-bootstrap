#!/bin/bash
echo 'net.ipv4.conf.default.rp_filter = 2' >> /etc/sysctl.conf
echo 'net.ipv4.conf.all.rp_filter = 2' >> /etc/sysctl.conf
echo 'net.ipv4.ip_local_port_range=9500 65000' >> /etc/sysctl.conf
echo 'net.ipv4.tcp_fin_timeout=1' >> /etc/sysctl.conf
echo 'net.ipv4.tcp_syncookies=1' >> /etc/sysctl.conf
echo 'net.ipv4.tcp_syn_retries=1' >> /etc/sysctl.conf
echo 'net.ipv4.tcp_timestamps=1' >> /etc/sysctl.conf
echo 'net.ipv4.tcp_tw_reuse=1' >> /etc/sysctl.conf
sysctl -p
fallocate -l 2G /swapfile
chmod 600 /swapfile
mkswap /swapfile
swapon /swapfile
echo '/swapfile    none    swap    sw    0 0' >> /etc/fstab
dnf update -y
dnf upgrade -y
dnf install epel-release -y
dnf config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo && dnf makecache && dnf update -y
dnf install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin fail2ban git-core
systemctl start docker
systemctl enable docker
systemctl enable fail2ban
systemctl start fail2ban
iptables -F
systemctl stop firewalld
systemctl disable firewalld
