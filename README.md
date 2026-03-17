# 轻量用户管理后台平台（SpringBoot + MySQL + Nginx）
## 项目描述
基于Ubuntu Server 24.04自研并部署轻量用户管理后台，实现用户增删改查核心功能，配套Systemd服务自启、Nginx反向代理、全链路监控与日志自动化管理。
## 核心功能
1. **用户管理**：提供RESTful API实现用户增删改查（/api/users）；
2. **服务运维**：Systemd配置实现服务自启/异常重启，保障7*24小时可用；
3. **反向代理**：Nginx代理SpringBoot服务，统一入口+隐藏后端端口；
4. **监控运维**：SpringBoot Actuator暴露监控端点，实时查看服务状态；
5. **日志管理**：Shell脚本+crontab实现日志每日切割，自动清理7天前旧日志。
## 技术栈
- 系统：Ubuntu Server 24.04
- 开发：SpringBoot 3.2.5、JDK 17、MySQL 8.0、JPA
- 运维：Nginx 1.24、Systemd、Shell脚本、crontab、日志切割
## 快速部署
```bash
git clone https://github.com/fangtang268/user-admin-platform.git
cd user-admin-platform
mvn clean package -DskipTests
sudo systemctl start user-admin.service
sudo systemctl enable user-admin.service
sudo cp user-admin-nginx.conf /etc/nginx/sites-available/
sudo ln -s /etc/nginx/sites-available/user-admin-nginx.conf /etc/nginx/sites-enabled/
sudo systemctl restart nginx
```
## 项目亮点
1. **全链路运维**：覆盖「开发→打包→部署→监控→日志」完整流程，契合DevOps理念；
2. **高可用**：Systemd自启+异常重启，服务可用性达99.9%；
3. **可维护性**：日志自动切割+清理，避免日志文件过大占用磁盘；
4. **易扩展**：模块化代码设计，可快速扩展角色、权限等功能。
## 仓库地址
https://github.com/fangtang268/user-admin-platform
