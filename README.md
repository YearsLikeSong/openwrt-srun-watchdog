杭电寝室 SRun 自动认证 · ARM64 离线安装包

适用范围
本包仅含寝室版。实测系统为 ImmortalWrt 24.10 SNAPSHOT，架构 aarch64，认证站点为 https://portal.hdu.edu.cn，接入编号为 1。没有工位模式，也不会自动切换站点。
当前路由器已安装并验证，无需重复安装。这个包适合备份、恢复或部署到同环境的 ARM64 路由器。

安装条件
校园网墙口接 WAN，电脑接 LAN 或路由器 Wi-Fi。WAN 应先通过 DHCP 拿到地址。路由器系统时间应准确。
需要 OpenWrt 的 procd、dnsmasq、GNU Wget（wget-ssl）、ca-bundle、sha256sum、tar 和 SSH。仅有 BusyBox wget 时请先安装 wget-ssl。路由器 /root 建议空余 8 MiB 以上，/tmp 建议空余 12 MiB 以上。
包内不含真实账号密码。首次安装时请在终端按提示输入，密码不会显示。请勿把已配置的 srun.conf 发给他人。

Windows 安装
1. 将 ZIP 完整解压到同一个目录。不要直接在压缩包里运行。
2. 默认设备为 192.168.6.1，用户名 root。若设备地址不同，使用下方手动步骤，替换地址。
3. 双击 Install.cmd。首次连接请核对 SSH 主机指纹。上传、安装分两次连接，可能需要输入两次路由器管理密码。
4. 首次安装再按提示输入校园网账号、密码。已存在的配置会保留。若程序文件与本包不同，脚本会停止，避免覆盖已有版本。
5. 新安装会将 portal.hdu.edu.cn 加入 dnsmasq 的 DNS 重绑定例外并重启 dnsmasq，DNS 可能短时中断。其他域名继续受全局保护。

手动安装
使用 WinSCP 的 SCP 模式或其他方式把 HDU-SRun-Dorm-ARM64.tar.gz 上传至路由器 /tmp/ 目录。也可以在解压目录的 Windows 终端运行
scp -O HDU-SRun-Dorm-ARM64.tar.gz root@192.168.6.1:/tmp/
ssh root@192.168.6.1

进入路由器后依次执行
cd /tmp
mkdir -m 700 hdu-install && cd hdu-install
tar -xzf /tmp/HDU-SRun-Dorm-ARM64.tar.gz
sh hdu-dorm/install.sh

如果目录已经存在，请使用新的空目录。Windows 脚本在 /tmp 下使用随机临时目录，重启后系统会回收临时文件。

验证与日常维护
通过 ssh root@192.168.6.1 登录路由器，执行
/etc/init.d/srun status
/etc/init.d/srun enabled && echo enabled
tail -n 10 /tmp/srun-login.log

running 表示服务正在运行。Network OK 表示联网检测通过。首次运行请等约 30 秒再查看日志。
服务每分钟检查一次网络。检测到杭电 302 跳转或原版的认证提示时尝试登录。登录后仍未检测到外网时，约 5 分钟后再检查。
更改校园网密码时，请同步更新 /root/srun/srun.conf。它是仅 root 可读写的明文 Shell 配置文件。修改后执行
/etc/init.d/srun restart

卸载
Windows 用户双击 Uninstall.cmd，并在提示时输入大写 YES。手动卸载请按手动安装步骤解压，最后一条命令改为
sh hdu-dorm/uninstall.sh
卸载仅处理带本包安装标记且内容相符的服务文件，并移除安装脚本自己添加的域名例外。保留 /root/srun/srun.conf。路由器已有相同服务且无需改动时，安装器不会接管原服务，卸载器也不会删除它。

文件与构建
tar.gz 内的 hdu-dorm/src 是 Go 客户端源码。srun 是 /etc/init.d/srun 启动脚本。srun-watchdog 和 srun-login 安装到 /root/srun/。srun.conf.example 为空模板。SHA256SUMS 用于校验文件。
客户端使用 Go 1.26.12，在 src 目录执行以下 Linux 命令构建
GOOS=linux GOARCH=arm64 CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o ../srun-login ./cmd/hdu.go

项目来源与许可
https://github.com/YearsLikeSong/openwrt-srun-watchdog-  80cfbfbbcdc1ffa22f2a9dad0c49ee8677fd27ea
https://github.com/vidar-team/srun-login  5a453c5343c0cade8633b0c89607c2d2daa478b8
两个项目的 MIT 许可分别保存在 hdu-dorm/LICENSE 和 hdu-dorm/src/LICENSE。
