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
