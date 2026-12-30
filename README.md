# App 构建助手

在 Mac 上从本地工程或 GitLab 仓库构建 Android APK、AAB 和 iOS IPA、Xcode 归档。支持 Kotlin Multiplatform 工程，可在本机执行构建，也可以连接已授权的构建主机。

[下载 macOS 安装包](https://github.com/DreamToBePig/Some/releases/latest) · [查看全部版本](https://github.com/DreamToBePig/Some/releases)

## 使用 Homebrew 安装

支持 macOS 14 及以上的 Apple 芯片和 Intel Mac。首次安装请执行两条命令。

```sh
brew tap dreamtobepig/some https://github.com/DreamToBePig/Some.git
brew install --cask dreamtobepig/some/app-build-assistant
```

安装后可在「应用程序」中打开「App 构建助手」，也可以运行 `app-build --help` 查看远程构建命令。

### 更新与卸载

```sh
brew update
brew upgrade --cask dreamtobepig/some/app-build-assistant
```

如需卸载，运行 `brew uninstall --cask dreamtobepig/some/app-build-assistant`。

## 开始构建

1. 添加可信的工程，选择要构建的分支和平台。预检会执行工程脚本，请先核实代码来源。
2. 按预检结果配置 Android SDK 和 JDK，或在 Xcode 中配置 iOS 构建环境和签名。
3. 选择构建组合，生成产物后在构建历史中查看结果。

## 连接远程构建主机

在构建主机的「远程构建 → 共享本机」中授权工程。只向可信人员共享可信工程。

通过 Homebrew 安装后，运行 `app-build connect` 连接默认主机。如果通过 DMG 手动安装，请改用 `"/Applications/App 构建助手.app/Contents/Helpers/app-build" connect`。请在终端输入本次共享密码，重新开启共享后需再次连接。
