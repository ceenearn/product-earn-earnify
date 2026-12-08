# FayEarn / 飞盈迁移

## 已确认的产品身份

- 本项目改名为 FayEarn，中文名为飞盈。
- 官网、后台及应用接口统一使用 `https://fayearn.com`，中英文路由为 `/zh` 和 `/en`。
- Android 包名及 iOS Bundle ID 改为 `com.ceen.fayearn`。目前没有真实用户，不承诺覆盖旧测试应用安装。
- FayWork、飞蜗、`faywork.com` 和 `feiwoke.com` 留给另一个产品。
- 用户已确认新域名解析到当前部署服务器。

## 迁移边界

现有 GitHub 仓库、发布标签、GHCR 镜像地址、数据库及持久化卷不改名；`backup/` 不改动。
现有自动更新服务和凭据目录保留，避免因产品改名丢失配置。
跨仓库签名协议标记和回调请求头保留，不因显示名称变化破坏正在运行的发布流程。
历史设计记录及已执行数据库迁移不改写；新增迁移只更新已知默认品牌设置，保留自定义设置。

## 验收清单

- [x] 官网、后台、应用、构建及当前发布文档使用新名称、域名和应用标识。
- [x] 同一域名的根路径按保存的语言或浏览器语言选择路由，中文路由不发生循环重定向。
- [x] 已有数据库的默认品牌设置得到迁移，不覆盖自定义内容。
- [x] 新包名不会收到旧应用安装包作为更新。
- [x] 相关测试通过，代码提交至对应仓库并同步父仓库引用。
- [x] 新域名 HTTPS、后台、接口及静态资源在部署后验证。
- [x] 历史 Release 草稿地址修复后，线上后台能读取新包名的版本列表。

## 部署验收

2026-12-08 已在当前部署服务器完成切换：

- 服务端 `v1.0.60`，对应提交 `17ab316d89a31a9a5b73315163c86b5dc228196c`；镜像构建发布成功，线上容器健康。
- `https://fayearn.com/en`、`/zh` 均返回 200，分别显示 FayEarn 和飞盈；页面不再链接旧域名。
- 根路径依据浏览器语言跳转，已有语言 Cookie 优先；中文页面不循环跳转。
- 后台入口 `/ceen/login` 返回 200；未登录访问 `/ceen/dashboard` 跳转至该入口；不存在的页面及 `/admin/login` 返回 404。
- 通用设置接口返回 `app_name=FayEarn`；更新接口未返回旧 APK/AAB，自动计算的 Google Play 地址使用新包名。
- 新域名 HTTPS 证书有效至 2027-03-08，已启用每日两次的自动续期检查，续期服务运行成功。
- 原有每 5 分钟检查更新的定时器保持启用，最近执行成功。
- `faywork.com`、`feiwoke.com` 不再转发本产品，HTTP/HTTPS 暂时返回 410；旧配置、环境文件和证书保留，没有删除数据库或持久化数据。
- iOS 的三个固定依赖归档在新域名返回 200；服务器文件 SHA-256 与 Podspec 声明一致。归档名中的历史 `faywork` 不改，避免改变已固定的第三方制品。
- App 仓库的发布回调地址已切至 `https://fayearn.com/api/store-submissions/callback`。
- 中英文隐私页、条款页、下载页均返回 200，未发现旧品牌；浏览器中语言菜单可正常切换。
- `.env`、`.git/config` 返回 403，`db.sql`、`docker/db.sql` 返回 404，未因域名迁移暴露这些文件。

## 验证记录

- Flutter 全量测试：456 项通过；迁移后的应用身份检查：12 项通过。
- Android Direct 原生测试：62 项通过，0 失败、0 跳过。首次执行因本机 Gradle 测试执行器缓存缺失而失败，保留故障缓存并重建后通过；未因此更改应用源码。
- 服务端相关扩展测试：385 项、2225 个断言通过；最后聚焦回归：18 项、209 个断言通过。
- 总仓库安装入口测试、服务端在线更新脚本测试通过。
- 总仓库安装入口 CI `47987975324` 成功；从公共 Release 下载的 `install.sh` 与仓库文件逐字节一致。
- App 的 Android/iOS 工作流、Fastlane 配置、渠道产物校验、回调和公共 Release 镜像发布脚本测试通过。
- Android `v1.0.56` 已构建发布，CI 验证三个安装产物均为 `com.ceen.fayearn`、版本代码 `1000056`；公共与私有 Release 的三个二进制文件大小及 SHA-256 完全一致。
- 发布后发现历史版本快照保留 GitHub 草稿临时地址，导致后台拒绝整份索引。App 提交 `04af5b9406931cf2422f42e44b5ebeba664ef4f6` 修复索引重建，保持原资产与快照不可变；首次草稿发布、历史链接修复、重复执行、资产缺失及失败恢复的回归测试通过。该测试已迁至 App 根目录 `test/tools/`。
- 修复后 Android `v1.0.57` 自动发布成功，CI `47987868975` 验证包名 `com.ceen.fayearn`、版本代码 `1000057` 及三个产物的签名；公共和私有 Release 二进制大小、SHA-256 一致。公共索引不再包含临时标签地址。
- 线上 `AppReleaseService::fetchReleases()` 已实际返回 `v1.0.57` 和 `v1.0.56`。旧测试发布保留，在不满足新应用校验时被忽略；未删除历史制品，也未将它们作为新应用更新下发。
- 未执行全部服务端测试或全部脚本测试；不将这些结果视为完整商店上架验收。

## 构建记录

- [服务端构建与镜像发布](https://github.com/ceenearn/product-earn-earnify-panel/actions/runs/47984712246)
- [App 最新构建与双仓库发布](https://github.com/ceenearn/product-earn-earnify-app/actions/runs/47987868975)
- [公共安装入口发布](https://github.com/ceenearn/product-earn-earnify/actions/runs/47987975324)
- [公共 App 下载渠道](https://github.com/ceenearn/product-earn-earnify/releases/tag/product-earn-earnify-app)

## 独立品牌标识

2026-12-08 按用户要求将图形标识一并替换，不再只改名称和图片文件名。

- 采用白色 F 翼形、金色横条与青绿底色；规范源为 `src/app/assets/app_icon.png`，1024x1024 RGB PNG，无透明通道。
- App 提交 `61a4cbb89e047a47ce25bb5623dbac65a3b17119`，覆盖 Android、iOS、Web、Windows、macOS 图标、Flutter 启动标识、iOS 原生启动图及商店图标导出。
- Server 提交 `f0e93b0094adcdf8b839c26476930fa0eda28b8b`，官网、后台登录页、后台侧栏和 favicon 使用新标识，图片 URL 带内容哈希避免旧缓存。
- 服务端构建 [48001074290](https://github.com/ceenearn/product-earn-earnify-panel/actions/runs/48001074290) 成功；自动更新已部署 `v1.0.61`，容器健康。
- 线上 PNG SHA-256 为 `8949c3f119a43e7d006b2d29ec3aaf18bdf50cbb9b98abfa7571559311c1eaba`，与 App 规范源一致；线上 ICO 与仓库文件也逐字节一致。
- 浏览器核对官网 1440px / 390px 和后台登录页桌面 / 390px，图标加载正常，没有横向溢出。后台侧栏通过模板及路由回归验证，未在浏览器登录管理账号。
- Flutter 全量 502 项通过，其中品牌与启动专项 84 项；服务端官网及后台回归 32 项、422 个断言通过。
- 原始生成提示词、导出方法和源图哈希记录在 `src/app/store/common/brand/source/README.md`。历史商店截图仍需重新采集，不将本次图标替换视为商店提交完成。
- Android 构建 [48001627213](https://github.com/ceenearn/product-earn-earnify-app/actions/runs/48001627213) 成功，`v1.0.58` 已发布 Google Play AAB、Google Play 测试 APK 和 Direct APK；公共与私有 Release 的三个制品大小、SHA-256 均一致。
- 下载并解包 Direct APK，确认包名 `com.ceen.fayearn`、版本代码 `1000058`；Flutter 图标与规范源 SHA-256 一致，原生启动图标已实际打包为新标识。未安装至手机，不将制品检查表述为真机验收。
- 本次未执行 iOS 签名构建或商店提交，未在 Panel 中自动启用新版更新。

## 外部配置

`google-services.json` 中的包名修改不等于 Firebase 注册完成，须为新包名下载正式配置；iOS Firebase、推送、广告和第三方登录平台也需核对应用身份。
新 Bundle ID 需要对应的 Apple 注册记录和签名描述文件；Google Play 如已上传过旧包名，则需为新包名创建新的应用记录。
发布回调地址应使用 `https://fayearn.com/api/store-submissions/callback`。
现有 iOS 依赖归档必须在新域名提供相同文件和校验值，不能仅改链接却漏迁移文件。

现有商店截图仍含旧品牌，必须使用新构建重新采集 Android、iPhone 和 iPad 的真实截图；相关素材说明已标记，不伪造或直接改图宣称完成。
本次不在 Panel 中代替运营手动发布 App 版本，也不提交 Google Play 或 App Store 审核。

外部待办继续在 [议题 #1](https://github.com/ceenearn/product-earn-earnify/issues/1) 跟踪：

- [ ] 为新包名和 Bundle ID 下载、替换正式 Firebase 配置，并验证相关登录和推送。
- [ ] 配置对应的 Apple 应用记录及签名描述文件，完成 iOS 签名构建；核对 Google Play 应用记录。
- [ ] 核对广告和其他第三方平台的应用身份配置。
- [ ] 用新构建重新采集商店截图，完成商店提交前验收。
