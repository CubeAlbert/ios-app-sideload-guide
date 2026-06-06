# Windows 环境下 iOS 应用侧载指南

```text
本指南介绍如何在 Windows 操作系统中连接 iOS 设备（iPhone / iPad），并通过侧载（Sideloading）方式在设备上安装第三方应用。

侧载是指不通过官方 App Store，而是借助第三方工具将 IPA 安装包直接安装到 iOS 设备上的过程。
本指南将逐步说明所需的工具、环境配置、驱动安装以及最终完成应用安装的完整流程，帮助 Windows 用户绕过 macOS 的限制，实现对 iOS 设备的应用侧载管理。

⚠️ 风险提示：
- 侧载工具通常要求使用 Apple ID 登录，以生成签名证书。这意味着你的 Apple ID 凭据可能会被第三方工具获取或存储，存在账号被盗用或被 Apple 封禁的风险。建议使用专门的备用 Apple ID 而非主力账号。
- 安装侧载应用需要在 iOS 设备上启用「开发者模式」。开启后，设备会降低对未签名或第三方签名应用的安全校验，这可能使设备面临恶意软件、隐私泄露等安全风险。
- 使用免费 Apple ID 签名的应用有效期为 7 天，过期后需要重新签名安装，否则应用将无法打开。
- Apple 会定期吊销侧载工具使用的企业证书，可能导致已安装的应用突然闪退或失效。
- 通过侧载安装的第三方 IPA 未经过 App Store 审核，可能包含恶意代码、捆绑广告或窃取隐私的行为，请仅从可信来源获取 IPA 文件。
```

## 前置条件

- **Windows 设备**：一台运行 Windows 10（版本 19045.0 / 22H2 及以上）或 Windows 11 的 PC
- **iOS 设备**：一台运行 iOS / iPadOS 16 及以上版本的 iPhone 或 iPad
- **网络环境**：能够正常访问 GitHub 的网络环境
- **Apple 账户**：一个有效的 Apple Account（不必是当前 iOS 设备上登录的账户，建议使用备用账号）
- **数据线**：一条可用于数据传输的 USB 数据线，用于连接 PC 与 iOS 设备

## 注册 Apple 开发者

侧载应用需要一个 Apple 开发者账户来对 IPA 进行签名。免费账户即可满足需求，无需付费订阅。

1. 前往 [developer.apple.com](https://developer.apple.com)
2. 点击 **Account** 或 **Sign In**
3. 使用你的 Apple ID 登录（建议使用专门注册的备用账号，而非当前 iOS 设备上登录的 Apple ID）
4. 接受 **Apple Developer Agreement**
5. 如收到验证邮件，完成邮箱验证
6. 完成！你的 Apple ID 现已激活为免费开发者账户

> 注意：无需付费加入 Apple Developer Program（$99/年），免费账户足以完成侧载签名。

---

## 驱动安装

连接 iOS 设备前，需要先安装 Apple 官方提供的设备驱动，使 Windows 能够识别你的 iPhone 或 iPad。

1. **方式一（推荐）：从 Microsoft Store 安装**
   
   在 Microsoft Store 中搜索「Apple Devices」并安装。

2. **方式二：通过链接安装**
   
   访问 [https://apps.microsoft.com/detail/9np83lwlpz9k](https://apps.microsoft.com/detail/9np83lwlpz9k)，点击安装。

3. **方式三：通过脚本安装**
   
   运行 `scripts\install-apple-device-app.bat` 自动完成安装。

> 提示：如果已安装 iTunes 或 Apple Devices App，可跳过此步骤。

## 设备连接

1. 使用 USB 数据线将 iOS 设备连接到 PC。此时设备上会弹出「允许此设备访问照片和视频吗？」的提示，选择允许或不允许均可。

   ![设备连接提示](images/device-connected-to-pc.png)

2. 在 PC 上打开 **Apple Devices** 应用。首次打开需要同意使用条款。首次连接设备时，Apple Devices 会提示「在此电脑上信任此设备」，并显示「Trust」按钮。

   ![PC 端信任设备提示](images/trust-device-on-pc.png)

3. 先在 PC 上点击 **Trust**，然后在 iOS 设备上弹出的对话框中点击「信任此电脑」，之后输入设备锁屏密码确认。

   ![设备端信任电脑](images/trust-pc-on-device.png)

4. 信任完成后，Apple Devices 界面将显示设备信息，表示设备已成功连接到 PC。

   ![连接成功](images/trust-device-on-pc-connected.png)

## 侧载工具安装配置

本指南使用 [iloader](https://github.com/nab138/iloader) 作为侧载工具。iloader 是一个开源的 iOS 侧载工具，支持在 Windows 上签名并安装 IPA 文件。

1. 前往 iloader 的 [Releases 页面](https://github.com/nab138/iloader/releases)，下载最新版本的 `iloader-windows-x64.exe` 或 `iloader-windows-x64.msi`。
2. 运行安装程序完成安装，打开 iloader。
3. 在主界面中向下滚动，可将语言切换为中文。
4. 在 **Apple ID** 区域中登录你的 Apple 账户。

   ![iloader 登录 Apple ID](images/iloader-main.png)

## 应用安装步骤

1. 在 iloader 中点击 **导入IPA** 按钮，选择要安装的 IPA 文件。iloader 会自动完成签名并安装应用到已连接的 iOS 设备。

2. 应用安装完毕后，回到 iOS 设备上，进入 **设置 → 通用 → VPN与设备管理 → 开发者App**，选择刚刚登录的 Apple ID 对应账号，点击进入后信任该开发者，弹框中选择允许。

   ![信任开发者](images/trust-developer-on-device.png)

3. 进入 **设置 → 隐私与安全性 → 开发者模式**，打开开发者模式。系统会要求重新启动设备。重启后解锁设备，系统会提示「开启开发者模式」，选择启用并输入锁屏密码。完成后即可正常打开侧载的应用。

## 常见问题

### 签名与账户

**问：免费账户签名的应用 7 天后失效，如何续签？**

答：不要删除设备上的应用，在电脑上通过 iloader 重新安装同一个 IPA 即可。已安装的应用数据不会丢失。

### 信任与开发者模式

**问：VPN与设备管理中看不到任何开发者账户？**

答：需要先在设备上安装至少一个已签名的应用，该菜单项才会出现。

**问：开发者模式选项灰色不可点或不可见？**

答：同样需要先有已签名的应用安装到设备上，开发者模式选项才会变为可用状态。

### 网络

**问：GitHub 无法访问导致下载 iloader 失败？**

答：iloader 托管在 GitHub 上，需要稳定的网络环境访问。请自行解决网络连通性问题。

**问：iloader 内提示重新登录，但无法收到验证码？**

答：多尝试几次，或者重启设备后再试。有时下拉控制中心也能触发验证码弹出。
