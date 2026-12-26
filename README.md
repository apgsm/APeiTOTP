# 🔐 APei Authenticator

<p align="center">
  <strong>轻量、简洁、注重隐私的 TOTP 双因素身份验证器</strong>
  <br>
  基于 HTML、CSS 和 JavaScript 构建的纯前端动态验证码管理工具。
</p>

<p align="center">
  <img src="https://img.shields.io/badge/平台-Web-blue?style=flat-square">
  <img src="https://img.shields.io/badge/语言-HTML%20%2B%20JavaScript-orange?style=flat-square">
  <img src="https://img.shields.io/badge/存储-IndexedDB-green?style=flat-square">
  <img src="https://img.shields.io/badge/算法-HMAC--SHA1-purple?style=flat-square">
  <img src="https://img.shields.io/badge/后端-无需后端-success?style=flat-square">
</p>

<p align="center">
  🌐 <a href="https://apgsm.qzz.io" target="_blank">访问阿裴官网</a>
</p>

---

## 📖 项目简介

**APei Authenticator** 是一款基于浏览器运行的 TOTP（基于时间的一次性密码）双因素身份验证工具。

用户可以通过它管理多个账户的 2FA 密钥，并实时生成六位动态验证码。

本项目采用纯前端架构，无需服务器、无需数据库服务，也无需注册账户。

所有账户数据均保存在浏览器本地。

## ✨ 功能特色

- 🔐 **动态验证码生成**：基于 HMAC-SHA1 算法生成六位 TOTP 验证码。
- 💾 **本地持久化存储**：使用 IndexedDB 保存账户信息。
- ➕ **多账户管理**：支持添加、编辑和删除账户。
- ⏱️ **自动刷新**：每隔 30 秒自动更新验证码。
- 📋 **一键复制**：点击验证码即可复制到剪贴板。
- 🔍 **账户搜索**：快速搜索账户名称和发行方。
- 📦 **数据备份**：支持导出 JSON 格式的账户备份。
- 📥 **数据恢复**：支持从 JSON 文件导入账户。
- 💎 **Liquid Glass 界面**：采用现代化半透明液态玻璃设计。
- 🌐 **跨平台运行**：支持现代桌面浏览器和移动浏览器。

## 🛠️ 技术架构

| 技术 | 用途 |
|---|---|
| HTML5 | 页面结构 |
| CSS3 | 界面样式与动画 |
| JavaScript | 核心业务逻辑 |
| Web Crypto API | HMAC-SHA1 计算 |
| IndexedDB | 本地账户数据存储 |
| JSON | 数据备份与恢复 |

## 🚀 使用方法

### 1. 下载项目

下载仓库中的 `apei-authenticator.html` 文件。

### 2. 打开网页

使用现代浏览器打开 HTML 文件。

推荐通过 HTTPS 或 localhost 运行，以确保 Web Crypto API 正常工作。

### 3. 添加账户

1. 点击右上角的「＋ 添加」。
2. 填写发行方名称。
3. 填写账户名称。
4. 输入 Base32 格式的 2FA 密钥。
5. 点击「保存」。

保存成功后，系统将自动生成动态验证码。

## 📦 数据备份与恢复

APei Authenticator 支持 JSON 格式的数据备份。

### 导出备份

1. 点击「备份」按钮。
2. 浏览器将自动下载 JSON 文件。
3. 妥善保存备份文件。

### 导入备份

1. 点击「导入」按钮。
2. 选择之前导出的 JSON 文件。
3. 确认导入。
4. 系统自动恢复账户信息。

> ⚠️ 注意：备份文件包含明文 2FA 密钥，请勿上传至公开仓库或分享给他人。

## 🔒 隐私与安全

本项目采用本地优先的设计理念。

- 不需要后端服务器。
- 不依赖第三方 JavaScript 库。
- 不需要外部 API。
- 不主动上传账户密钥。
- 验证码在浏览器本地生成。
- 账户数据存储于浏览器 IndexedDB。

### 安全注意事项

目前版本的 IndexedDB 数据没有经过加密。

能够访问浏览器配置文件或网站存储数据的人，可能读取其中的 2FA 密钥。

建议：

- 仅在可信设备上使用。
- 不要在公共电脑上保存账户。
- 定期备份账户数据。
- 妥善保护浏览器用户配置文件。
- 不要将 JSON 备份文件上传到公开仓库。

## 📐 TOTP 算法参数

本项目采用 RFC 6238 标准中的 TOTP 算法。

| 参数 | 配置 |
|---|---|
| 算法 | HMAC-SHA1 |
| 验证码长度 | 6 位 |
| 时间步长 | 30 秒 |
| 时间计数器 | Unix 时间戳 / 30 |
| 密钥编码 | Base32 |

## 🌐 浏览器兼容性

需要浏览器支持：

- IndexedDB
- Web Crypto API
- JavaScript ES6+
- Clipboard API

推荐使用最新版：

- Google Chrome
- Microsoft Edge
- Mozilla Firefox
- Safari

建议通过 HTTPS 环境访问。

## 📂 项目结构

```text
APei-Authenticator/
│
├── apei-authenticator.html
│
└── README.md
```

本项目采用单 HTML 文件设计，无需安装依赖、配置构建环境或启动后端服务。

## 🗺️ 开发计划

- [x] TOTP 动态验证码生成
- [x] 多账户管理
- [x] IndexedDB 本地存储
- [x] 自动刷新验证码
- [x] 一键复制验证码
- [x] 账户搜索
- [x] JSON 数据备份
- [x] JSON 数据恢复
- [x] Liquid Glass 界面
- [ ] 深色模式
- [ ] 二维码扫描
- [ ] 本地加密保险库
- [ ] 自定义 TOTP 参数

## 👨‍💻 开发者

**APei（阿裴）**

🌐 个人官网：https://apgsm.qzz.io

## 📄 开源协议

当前版本尚未指定开源许可证。

如需公开分发、修改或二次发布，请先与作者确认相关授权。

---

<p align="center">
  Made with ❤️ by <strong>APei</strong>
  <br>
  <sub>简洁 · 本地 · 隐私</sub>
</p>