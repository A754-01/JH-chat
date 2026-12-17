# JH chat 发布库

JH chat 桌面客户端（Electron）官方下载与版本发布仓库。

- 最新版本：**1.0.01**（2026-12-17）
- 发布页：https://gitee.com/A754-01/JH-chat/releases/tag/v1.0.01
- 源码仓库：https://gitee.com/A754-01/JH-chat-Source （私有）
- 授权中心：与 JH助手 / JH备忘录 同一套账号（`app_id = jh_chat`）

## 下载与安装

**推荐：只要下载一个安装器**，双击后自动下载安装包、校验、安装到 `%LOCALAPPDATA%\Programs\JH chat` 并建桌面快捷方式。

| 文件 | 大小 | 说明 |
| --- | --- | --- |
| `JH-chat-setup.exe` | 394 KB | 安装器：自动下载 143MB 安装包并安装（Gitee 目录里直接点开即可下载） |

安装器每次启动都会读本仓库的 `version.json` 取最新版本与分卷地址，以后升级只换 `version.json` 和分卷，安装器不用重新发。

**备用：分卷手动安装**（安装器被安全软件拦截时用）。安装包是整个运行目录，143.03 MB，超过 Gitee 单文件 100MB 限制，放在 **Release 附件**里拆成两个分卷：

| 文件 | 大小 | 下载 |
| --- | --- | --- |
| 分卷 1 | 75.00 MB | https://gitee.com/A754-01/JH-chat/releases/download/v1.0.01/JH%20chat%201.0.01.zip.001 |
| 分卷 2 | 68.03 MB | https://gitee.com/A754-01/JH-chat/releases/download/v1.0.01/JH%20chat%201.0.01.zip.002 |
| 合并脚本 | 1 KB | https://gitee.com/A754-01/JH-chat/releases/download/v1.0.01/JH-chat-1.0.01-merge.bat |

**步骤**

1. 三个文件下到**同一个文件夹**（保持文件名不变，扩展名必须是 `.001` / `.002` / `.bat`）。
2. 双击 `JH-chat-1.0.01-merge.bat`（仓库里同名的 `合并解压.bat` 内容完全一样），脚本会自动合并分卷、解压出 `JH chat 1.0.01\` 并打开目录。
3. 进入 `JH chat 1.0.01\`，双击 `JH chat.exe` 启动。绿色免安装，整个文件夹可以随意移动。

手动合并（不想用脚本时）：

```bat
copy /b "JH chat 1.0.01.zip.001"+"JH chat 1.0.01.zip.002" "JH chat 1.0.01.zip"
```

合并后 zip 的 SHA256 应为：

```
4818A7782A147472BF34A0D6CA3577E147739568CB67A275FBDDBF16E8706080
```

分卷 SHA256：`.001` = `A5C470152B4BE4B9679ABF8600CA151CB94303A91D893E2D05748C440C5BC950`，`.002` = `2D3FE54EA6D32ED1F4A26037F1A32345272C235D2F42AAB35890F49F658ABD1C`。

## 1.0.01 更新内容

- 接入 **JH 授权中心**登录：账号密码与 JH助手 / JH备忘录 通用，支持 TOTP 动态验证码
- 可用**抖音账号数由服务器下发**（授权中心后台给账号填「账号数上限」，0 = 不限），超限时客户端拦截新增并提示
- 登录页按 JH助手 版式与主题色重做：`#B0121A` 主色、红色渐变头图、白色卡片、按住显示密码
- 会话每 5 分钟复查：禁用 / 到期 / 取消授权 / 强制下线立即退回登录页，断网 24 小时宽限
- 原版云端授权（`1.95.91.85:8899`）已不可用，授权全部由授权中心接管

## 系统要求

- Windows 10 / 11 x64
- 首次运行需要能访问授权中心 `https://1.95.8.246`

## 使用提示

- 登录账号需在授权中心后台给 `jh_chat` 应用开通权限，否则提示「该账号没有「JH chat」的使用权限」
- 抖音账号在软件内嵌浏览器里单独登录，与授权中心账号无关
- 与原版 JH chat 共用 `%APPDATA%\JH chat` 数据目录，单实例锁，两者不能同时运行
- 详细说明见包内 `使用说明.txt`

## 目录说明

| 文件 | 用途 |
| --- | --- |
| `index.html` | 下载页（可直接打开，按钮指向 Release 附件） |
| `version.json` | 当前版本、分卷大小与 SHA256、更新说明 |
| `合并解压.bat` | 合并 + 解压脚本（与 Release 附件里的 `JH-chat-1.0.01-merge.bat` 相同） |

## 发版流程（仓库只保留最新版安装包）

1. 改源码 `package.json` 的 `version`（平时本地调试不改，只在发版时改）
2. 重新打包 `JH chat <版本>.zip`，按 75MB 拆成 `.001` / `.002`
3. 建新 Release 与 tag `v<版本>`，上传两个分卷 + 合并脚本
4. 更新本仓库 `version.json`：`version`、`date`、`download_base`（指向新 tag）、`parts`、`zip.sha256`
5. **删掉上一版 Release**（附件随之清除，仓库只留最新版；tag 可留作历史记录）
6. 下载页如需改文案再重新发布一次

安装器不用重新编译：它启动时读 `version.json`，跟着最新版走。

删除旧 Release 附件（token 从环境变量读，不要提交进仓库）：

```powershell
$tok = $env:GITEE_TOKEN
$old = Invoke-RestMethod "https://gitee.com/api/v5/repos/A754-01/JH-chat/releases?access_token=$tok"
$old | Where-Object { $_.tag_name -ne "v1.0.01" } | ForEach-Object { "待删除：$($_.tag_name) id=$($_.id)" }
```

## 版本历史

| 版本 | 日期 | 说明 |
| --- | --- | --- |
| 1.0.01 | 2026-12-17 | 授权中心登录、服务端下发账号数、登录页改版 |
| 0.4.54 | 2026-12-16 | 原版基线（源码还原） |
