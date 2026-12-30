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

如需卸载，运行 `brew uninstall --cask dreamtobepig/some/app-build-assistant`。手动安装的 Agent Skill 独立于 Homebrew 管理。

## 开始构建

1. 添加可信的工程，选择要构建的分支和平台。预检会执行工程脚本，请先核实代码来源。
2. 按预检结果配置 Android SDK 和 JDK，或在 Xcode 中配置 iOS 构建环境和签名。
3. 选择构建组合，生成产物后在构建历史中查看结果。

## 在 AI Agent 中使用

远程 Skill `app-build` 使用已开启共享的构建主机。先在「远程构建 → 共享本机」授权工程。同一台 Mac 上使用时选择 `127.0.0.1`。从默认安装位置执行以下命令，为 Codex 和 Claude Code 安装 Skill，并连接默认主机。

```sh
"/Applications/App 构建助手.app/Contents/Resources/scripts/install-skill.sh" all
app-build connect
```

如果通过 DMG 手动安装，请改用 `"/Applications/App 构建助手.app/Contents/Helpers/app-build" connect` 连接。

请在终端输入本次共享密码，勿将密码发送给 Agent。重新开启共享后需再次连接。仅向可信人员共享可信工程。

本地 Skill `app-build-local` 可独立运行。从 [Releases](https://github.com/DreamToBePig/Some/releases/latest) 下载本机版 ZIP，解压后查看包内的 `references/setup.md`。移动平台的构建工具链需另行准备。
