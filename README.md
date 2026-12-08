# FayEarn（飞盈）项目总仓库

本仓库托管应用发布文件，并通过 Git 子模块引用 FayEarn 的私有源码、备份和业务资料仓库。

<a id="product-identity"></a>

## 产品信息

- 英文名称：**FayEarn**；中文名称：**飞盈**。
- 官网和 API：`https://fayearn.com`；多语言页面：`/en` 和 `/zh`。
- Android 包名和 iOS Bundle ID：`com.ceen.fayearn`。
- FayWork / 飞蜗及原有域名留给另一个产品使用。

部署验证和外部平台配置要求见[迁移记录](docs/fayearn-migration.md)。仓库名称和发布渠道标签保持不变。

<a id="installer-files"></a>

## 安装文件

- `setup/install.sh`：发布到 GitHub Release 的统一安装入口。
- `test/`：本仓库的测试脚本，不包含在安装文件中。

执行 `bash test/test-install.sh` 验证安装脚本。

<a id="install-on-a-server"></a>

## 服务器安装

在使用 systemd 的 Linux 服务器上，以 root 身份执行：

```bash
curl -fsSL https://github.com/ceenearn/product-earn-earnify/releases/download/product-earn-earnify/install.sh | sh
```

公共安装入口会调用服务端安装脚本，安装服务并注册每五分钟执行一次的更新定时器；定时器也会下载同一个公共入口。在 Debian/Ubuntu 上，脚本会自动安装缺失的命令行依赖；未安装 Docker 时会使用其官方安装脚本。已有 Docker 环境必须提供支持 `--wait` 的 Compose v2。

安装脚本和部署包公开下载，应用镜像仍为私有。请先配置 GHCR 登录，或将具有 `read:packages` 权限的 classic PAT 保存到 `/etc/faywork-panel-update/registry-token`，文件归 root 所有、权限为 `600`。服务器不需要私有源码仓库的访问令牌。

| 本仓库的发布标签 | 发布方 | 内容 |
| --- | --- | --- |
| `product-earn-earnify` | 本仓库 | 项目统一安装入口 `setup/install.sh` |
| `product-earn-earnify-panel` | 服务端私有仓库 | 服务端 `install.sh`、带版本号的部署包、校验文件和 `release.json` |
| `product-earn-earnify-app` | App 私有仓库 | 已签名的 Direct APK、Google Play APK/AAB、校验文件、版本元数据和 `app-releases.json` |

服务端构建同时发布到自己的私有仓库和上述公共渠道。发布器先上传带版本号的部署包，再更新渠道的 `release.json` 指针。这些固定渠道标签不会替代已有的应用版本发布，也不会被设为仓库的最新版本。

App 构建在私有仓库保留 `v*` 版本发布，并将完全相同的文件同步到以仓库名命名的公共渠道，保留历史版本文件。某一版本的全部文件上传完成后才更新 `app-releases.json`；Panel 和 Google Play 提交流程读取该索引。已有公共 `v*` 版本及下载地址继续保留，但新的 App 构建不再创建公共 `v*` 版本。手动构建的未签名 iOS 包仅作为持续集成产物保存，不作为可安装版本发布。

<a id="submodule-repositories"></a>

## 子模块仓库

| 目录 | 仓库 | 跟踪分支 |
| --- | --- | --- |
| `src/server` | `ceenearn/product-earn-earnify-panel` | `ceen` |
| `src/app` | `ceenearn/product-earn-earnify-app` | `ceen` |
| `backup` | `ceenearn/product-earn-earnify-backup` | `ceen` |
| `business` | `ceenearn/product-earn-earnify-business` | `ceen` |

子模块记录仓库地址和准确的提交 ID，内容仍保存在各私有仓库中。克隆时需要拥有这些仓库访问权限的 GitHub 账户，并配置 GitHub SSH 密钥。

<a id="clone"></a>

## 克隆项目

```bash
git clone --recurse-submodules https://github.com/ceenearn/product-earn-earnify.git
```

已有工作副本可用以下命令初始化子模块，或恢复到总仓库记录的源码版本：

```bash
git submodule update --init --recursive
```

<a id="update-submodule-references"></a>

## 更新子模块引用

确认子模块工作区没有未提交改动后，从各自配置的跟踪分支获取最新提交：

```bash
git submodule update --remote src/server src/app backup business
git add src/server src/app backup business
git commit -m "chore: update submodule references"
```

普通初始化使用总仓库记录的提交，而非分支最新提交。修改子模块时，应先在该子模块中切换到工作分支，将修改提交并推送到其自身仓库，再在总仓库中提交更新后的子模块引用。
