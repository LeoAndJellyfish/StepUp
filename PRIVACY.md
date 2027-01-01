# StepUp Privacy Policy

**Effective / Last Updated:** 2027-01-01  
**Publisher:** LeoAndJellyfish  
**Product:** StepUp (Windows and Android Flutter application)  
**Repository:** https://github.com/LeoAndJellyfish/StepUp  
**Language:** English · [简体中文](#stepup-隐私政策)

---

## 1. Overview & No Publisher Telemetry

StepUp is a local-first Windows and Android application published by LeoAndJellyfish to help university students organize comprehensive evaluation (`综合测评`) entries and proof materials.

- **No publisher backend:** LeoAndJellyfish operates no backend server, analytics SDK, telemetry pipeline, crash-reporting endpoint, or advertising service for StepUp.
- **No publisher collection:** Your personal profile, assessment records, proof files, WebDAV credentials, and AI API keys are never transmitted to LeoAndJellyfish.
- **Local by default:** All core features work entirely offline on your device unless you explicitly configure optional WebDAV cloud backup or optional third-party AI features.

---

## 2. Local Data Storage (Profile, Assessments & Proof Materials)

- **SQLite database (`stepup.db`):** Stores data you enter directly into the app, including your student profile (name, student ID, email, phone, major, and grade), classification schemes, categories, subcategories, levels, tags, assessment entries, and attachment metadata.
- **Proof materials & attachments:** Images, PDFs, and documents you attach are stored locally under `<app_dir>/data/proof_materials` on Windows desktop and `<app_documents>/app_data/proof_materials` on Android.
- **Exports:** User-initiated JSON data exports and ZIP proof-material bundles are written strictly to the local folder you choose (or your Documents directory). Temporary staging folders created under the OS temp directory during ZIP packaging are deleted immediately after export completes.

---

## 3. Optional Nutstore / WebDAV Cloud Backup

Cloud backup (`NutstoreBackupService` / `NutstoreConfigService`) is **disabled by default**.

- **Network transmission:** Only after you enter your server URL, username, and password and enable backup does StepUp connect directly over HTTPS to your configured WebDAV server (default: `https://dav.jianguoyun.com/dav/`) to upload or restore `StepUpBackup/stepup_backup.json` (containing exported profile data, schemes, categories, and assessment entries). Your data is then governed by your WebDAV provider's privacy policy.
- **Credential & config storage:** Non-secret settings (server URL, username, enabled/auto-backup toggles, and last backup timestamp) are stored in local `SharedPreferences`. Your WebDAV password is stored locally in OS-backed encrypted storage via `flutter_secure_storage` (**Windows DPAPI** on Windows; **Android Keystore RSA-OAEP + AES-GCM** on Android).
- **Legacy migration note:** Starting in v1.5.1, StepUp removed the legacy `SharedPreferences` fixed-key AES password scheme; if old password fields remain from v1.5.0 or earlier, they are automatically removed so you can re-save your password securely.
- **User control:** You can disable backups or wipe stored credentials at any time using **Clear Configuration** in the Nutstore backup page.

---

## 4. Optional Third-Party AI Classification & Document Analysis

AI assistance (`AIConfigService` / `AIClassificationService` / `AIDocumentAnalysisService`) is **unconfigured by default**. No AI network requests are sent unless you provide your own API key.

- **Network transmission:** When you explicitly invoke AI classification or document analysis, StepUp sends either (a) your activity title/description and configured category list, or (b) locally extracted text from a PDF you select (extracted on-device via `pdfrx`/PDFium) directly over HTTPS with `Authorization: Bearer <apiKey>` to `<baseUrl>/v1/chat/completions` (default base URL: `https://api.deepseek.com`, or any OpenAI-compatible endpoint you configure). These requests are governed by your chosen AI provider's privacy policy.
- **API key storage:** Your API key is stored locally in OS-backed encrypted storage via `flutter_secure_storage` (**Windows DPAPI** on Windows; **Android Keystore RSA-OAEP + AES-GCM** on Android). On first read after upgrading from v1.5.0 or earlier, any API key saved in legacy `SharedPreferences` is automatically migrated into secure storage and removed from `SharedPreferences`.
- **User control:** You can disable AI classification or clear your API key at any time in **Settings**.

---

## 5. Permissions, External Links, Retention & Deletion

- **Android permissions:**
  - `INTERNET` and `ACCESS_NETWORK_STATE`: Used only when you trigger user-configured WebDAV backups or AI API requests.
  - `CAMERA`, `READ_EXTERNAL_STORAGE`, and `WRITE_EXTERNAL_STORAGE`: Used only when you attach proof images/documents or save exported files.
  - `android:allowBackup="false"` is enabled so Android Auto Backup does not copy Keystore-protected app storage across devices without its hardware/OS key.
- **External links:** Clicking website, repository, or API-provider links (such as `https://stepup.leojellyfish.cn` or `https://platform.deepseek.com`) opens your system browser via `url_launcher` only on your explicit action.
- **Retention & deletion:**
  - **Windows:** Local data remains until you clear it in-app, uninstall StepUp, or delete `%LOCALAPPDATA%\Programs\StepUp` (including `data\proof_materials`) and `%APPDATA%\com.example\stepup_app` (SQLite database, `SharedPreferences`, and DPAPI-encrypted storage files).
  - **Android:** Clear app storage or uninstall StepUp to remove all local database, attachment, preference, and Keystore-backed entries.
  - Deleting local data does not remove backups already uploaded to your WebDAV server or prompts already sent to your configured AI provider; manage those directly with the respective provider.

---

## 6. Data Sharing, Changes & Contact

- **No sale or third-party sharing:** LeoAndJellyfish does not sell, rent, or share your data. Data leaves your device solely when you configure and trigger WebDAV backup or third-party AI requests.
- **Policy updates:** Updates to this policy appear on this page with a revised date and are tracked in the [commit history](https://github.com/LeoAndJellyfish/StepUp/commits/main/PRIVACY.md).
- **Contact:** For privacy questions or feedback, open an issue at [github.com/LeoAndJellyfish/StepUp/issues](https://github.com/LeoAndJellyfish/StepUp/issues). Issues are public — **do not post student IDs, personal records, passwords, or API keys**.

---

## StepUp 隐私政策

**生效 / 最近更新：** 2027-01-01  
**发布者：** LeoAndJellyfish  
**产品：** StepUp（Windows 与 Android Flutter 应用）  
**仓库：** https://github.com/LeoAndJellyfish/StepUp  

### 1. 概述与无遥测承诺

StepUp 是由 LeoAndJellyfish 发布的本地优先 Windows 与 Android 应用，用于帮助大学生管理综合测评条目与证明材料。

- **无自建后端：** 发布者未为 StepUp 运营任何后端服务器、统计分析 SDK、遥测采集、崩溃上报或广告服务。
- **不向发布者传输数据：** 你的个人信息、综测记录、证明材料、WebDAV 凭据及 AI API Key 均不会发送给 LeoAndJellyfish。
- **默认离线运行：** 除你主动配置并触发的可选坚果云/WebDAV 备份或第三方 AI 接口外，所有核心功能均在本机离线完成。

### 2. 本地数据存储（个人信息、综测记录与证明材料）

- **SQLite 数据库（`stepup.db`）：** 保存你在应用内录入的个人信息（姓名、学号、邮箱、手机号、专业、年级）、分类方案/分类/子分类/级别/标签、综测条目与附件元数据。
- **证明材料附件：** 图片、PDF 与文档仅保存在本机（Windows 桌面端位于 `<应用目录>/data/proof_materials`，Android 端位于 `<应用文档目录>/app_data/proof_materials`）。
- **数据导出：** 你发起的 JSON 导出与 ZIP 证明材料打包仅写入你指定的本地目录（或文档目录）；打包过程中在系统临时目录创建的暂存文件夹在导出完成后立即删除。

### 3. 可选坚果云 / WebDAV 云端备份

云端备份（`NutstoreBackupService` / `NutstoreConfigService`）**默认关闭**。

- **网络传输：** 仅在你填写服务器地址、用户名与密码并开启备份后，StepUp 才会通过 HTTPS 直接连接你配置的 WebDAV 服务器（默认 `https://dav.jianguoyun.com/dav/`）上传或恢复 `StepUpBackup/stepup_backup.json`（含导出的个人信息、分类方案与综测条目）。相关数据受你所选 WebDAV 服务商隐私政策约束。
- **凭据与配置存储：** 非敏感配置（服务器地址、用户名、启用/自动备份开关、上次备份时间）保存在本机 `SharedPreferences` 中；WebDAV 密码使用 `flutter_secure_storage` 存入系统级加密存储（Windows 为 **DPAPI**，Android 为 **Keystore RSA-OAEP + AES-GCM**）。
- **旧版迁移说明：** 自 v1.5.1 起，StepUp 移除了旧版基于固定密钥的 `SharedPreferences` 加密方式；若检测到 v1.5.0 及更早版本的遗留字段会自动清除，请重新填写密码以安全保存。
- **用户控制：** 可随时在坚果云备份页面关闭备份或点击“清除配置”删除已存凭据。

### 4. 可选第三方 AI 智能分类与文档分析

AI 辅助功能（`AIConfigService` / `AIClassificationService` / `AIDocumentAnalysisService`）**默认未配置**；在你填写自己的 API Key 之前不会发起任何 AI 网络请求。

- **网络传输：** 仅当你主动触发 AI 分类或文档分析时，StepUp 才会将（a）活动标题/描述与分类列表，或（b）本机通过 `pdfrx`/PDFium 提取的所选 PDF 文本，通过 HTTPS 并携带 `Authorization: Bearer <apiKey>` 直接发送至 `<baseUrl>/v1/chat/completions`（默认 `https://api.deepseek.com`，也可填写任意兼容 OpenAI 接口的地址）。相关请求受所选 AI 服务商隐私政策约束。
- **API Key 存储：** API Key 通过 `flutter_secure_storage` 写入系统级加密存储（Windows 为 **DPAPI**，Android 为 **Keystore RSA-OAEP + AES-GCM**）。从 v1.5.0 及更早版本升级后首次读取时，旧版 `SharedPreferences` 中的 API Key 会自动迁移至安全存储并清除原字段。
- **用户控制：** 可随时在“设置”中关闭 AI 分类或清除 API Key。

### 5. 权限、外部链接、保留与删除

- **Android 权限：**
  - `INTERNET` / `ACCESS_NETWORK_STATE`：仅用于你主动配置和触发的 WebDAV 备份与 AI 接口请求。
  - `CAMERA` / `READ_EXTERNAL_STORAGE` / `WRITE_EXTERNAL_STORAGE`：仅用于你拍摄/选择证明材料或导出文件。
  - 已配置 `android:allowBackup="false"`，避免 Android 自动备份在缺少硬件/系统密钥的情况下跨设备复制安全存储数据。
- **外部链接：** 仅在你点击官网（`https://stepup.leojellyfish.cn`）、GitHub 仓库或 DeepSeek 控制台等链接时，才通过 `url_launcher` 调用系统浏览器打开。
- **保留与删除：**
  - **Windows：** 本地数据会保留至你在应用内删除、卸载应用，或手动删除 `%LOCALAPPDATA%\Programs\StepUp`（含 `data\proof_materials`）与 `%APPDATA%\com.example\stepup_app`（数据库、`SharedPreferences` 及 DPAPI 加密存储文件）。
  - **Android：** 清除应用存储或卸载 StepUp 即可移除全部本地数据与 Keystore 记录。
  - 删除本地数据不会清除已上传至 WebDAV 服务器的历史备份或已发送至第三方 AI 服务商的请求记录，需前往对应服务商处管理。

### 6. 数据共享、变更与联系

- **不出售或共享个人数据：** 发布者不出售、出租或共享你的个人数据；数据仅在你主动配置并触发 WebDAV 备份或 AI 接口调用时离开本机。
- **政策变更：** 本政策修订后将在本页更新日期，完整变更历史见 [提交记录](https://github.com/LeoAndJellyfish/StepUp/commits/main/PRIVACY.md)。
- **联系方式：** 如有隐私相关问题或建议，请在 [github.com/LeoAndJellyfish/StepUp/issues](https://github.com/LeoAndJellyfish/StepUp/issues) 提交 Issue。Issue 为公开页面，**请勿发布学号、个人记录、密码或 API Key**。
