# 幸运之柱 · USTCraft 26.4.1 维护版

适用于 **Minecraft Java 版 26.4.1 正式版**。地图原作是一条鱼丸_（鱼丸 Team）的《幸运之柱》0.2.0。USTCraft 的维护内容包括版本适配、事件开关、对局修复、新道具和说明文档。[作者项目](https://github.com/YuWan886/Lucky-Pillar) · [许可证与后续维护讨论](https://github.com/YuWan886/Lucky-Pillar/issues/2)

## 直接下载

- [玩家资源包 · 28.4 MiB](https://github.com/USTCraft/Lucky-Pillar/releases/download/v26.4.1/Lucky-Pillar-resources-26.4.1.zip)　将 ZIP 放入游戏实例的 `resourcepacks` 目录，在「选项 → 资源包」中启用。
- [完整服务端 · 35.3 MiB](https://github.com/USTCraft/Lucky-Pillar/releases/download/v26.4.1/Lucky-Pillar-server-26.4.1.zip)　解压后按《部署说明》启动。服务端内置的 `world/resources.zip` 与玩家资源包一致。
- [SHA-256 校验文件](https://github.com/USTCraft/Lucky-Pillar/releases/download/v26.4.1/SHA256SUMS.txt) · [发行说明](https://github.com/USTCraft/Lucky-Pillar/releases/tag/v26.4.1)

服务端通过 [gh-proxy.org](https://gh-proxy.org/https://github.com/USTCraft/Lucky-Pillar/releases/download/v26.4.1/Lucky-Pillar-resources-26.4.1.zip) 提供资源包。进服时可选择下载资源包，拒绝后仍可游玩。原版客户端使用 `resource-pack-sha1` 校验下载。`resource-pack-sha256` 是供服主手动核对的附加字段。

## Linux 开服

完整服务端需要 64 位 Java 25、Bash、curl 和 sha256sum。将 ZIP 解压到空目录，阅读 [Minecraft EULA](https://aka.ms/MinecraftEULA)，同意后把 `eula.txt` 改为 `eula=true`。在解压目录运行

```bash
bash start.sh
```

脚本会从 Mojang 下载 26.4.1 服务端并校验 SHA-256，默认 Java 堆上限为 2 GiB。已安装多个 Java 版本时，可运行 `JAVA_HOME=/path/to/jdk-25 bash start.sh`，请按实际路径替换。控制台出现 `Done` 后输入 `whitelist add 玩家名`，玩家使用端口 TCP 25554 加入。关服输入 `stop`。

Windows 用户请安装 Java 25 和 Python 3.8 或更高版本，在解压目录双击「启动服务端.cmd」。

## 从上游安装

仓库安装器生成的本地资源包使用原版声音和文字替代新增的影音采样和梗图。进服时可以选择下载上面的完整资源包。

1. 下载并解压[安装器源码](https://github.com/USTCraft/Lucky-Pillar/archive/refs/heads/main.zip)。准备 Python 3.8 或以上版本和 64 位 Java 25。
2. 在安装器目录运行 `python install.py`（Linux 可使用 `python3`）。安装器从作者的 Modrinth 下载 0.2.0，校验 SHA-256 后生成地图、数据包和客户端资源包。默认输出为当前目录下的 `Lucky-Pillar-26.4.1/`。已有目录会被保留，可用 `--output 新目录` 另选位置。[上游整合包](https://modrinth.com/modpack/lucky-pillar/version/reFTSncs)
3. 阅读 [Minecraft EULA](https://aka.ms/MinecraftEULA)。同意后，在生成的 `server/eula.txt` 中填入 `eula=true`。进入生成的 `server` 目录，Linux 运行 `bash start.sh`，Windows 运行 `python start.py`。启动器首次会从 Mojang 下载并校验 26.4.1 服务端。看到 `Done` 即可连接，控制台输入 `stop` 保存并关服。
4. 将生成的 `Lucky-Pillar-resources-26.4.1.zip` 发给玩家，放入客户端实例的 `resourcepacks` 目录并在游戏内启用。默认端口 TCP 25554，开启正版验证，关闭强制安全档案验证和飞行许可，默认 OP 权限等级为 3，困难难度，可选下载完整资源包。白名单默认开启。服主在服务端控制台输入 `whitelist add 玩家名`，逐个添加玩家后再连接。两位玩家在大厅准备后即可开局。

已下载上游文件时，可执行 `python install.py --upstream "Lucky-Pillar-0.2.0.mrpack"`。安装器支持 Windows、Linux 和 macOS 的 Python 标准库。运行服务端需要 Java 25。[官方版本信息](https://piston-meta.mojang.com/v1/packages/2e78ccd27d8b41f8450ba452a9d47689ee544578/26.4.1.json)

## 玩法与素材

普通定时物品池有 1,571 个原版物品 ID，涵盖从 26.3 到 26.4.1 新增的全部 28 个 ID。加上药水、附魔书和特殊道具分支，合计可直接抽到 1,574 个基础 ID。完整注册表有 1,686 个 ID，含空气和管理用物品。此处按最终发到玩家手上的基础物品计数，自定义名称或附魔不会重复计数。

四份手册记录直链完整版的玩法。在安装器生成的版本中，新增的影视和音乐采样使用原版声音代替，黄牛和玩偶图使用文字代替。「牛来」通过聊天中的「回应牛来」按钮领奖；「邦友の酒」仍然按拍改变体型。上游原有音乐来自玩家自行下载的作者发布包。

[游玩手册](docs/游玩手册.html) · [物品图鉴](docs/物品图鉴.html) · [事件说明](docs/事件说明.html) · [作者彩蛋与世界交互](docs/作者彩蛋与世界交互.html)

## 接手开发

运行 `python install.py --editable --output work`。在 `work/packs/data` 编辑玩法，`work/packs/animations` 编辑 Animated Java 数据包，`work/packs/resources` 编辑客户端资源。停服后运行 `python work/build.py`，重新启动并将 `work/server/world/resources.zip` 发给测试玩家。

仓库的 `overlay/` 保存新增文件，`patches/` 保存对固定上游版本的逐文件修改，`manifest.json` 指明上游压缩包和修改的成员。新增文件按相同相对路径加入 `overlay/<包名>/`。修改上游已有文件后，使用 `python update_patch.py work data 相对路径 --upstream 上游.mrpack` 保存差异。包名可选 `data`、`animations` 或 `resources`。在另一个空目录重新安装以验证提交。

### 来源与署名

《幸运之柱》0.2.0 原作者为一条鱼丸_（鱼丸 Team）。本版由 USTCraft 维护，适配 Minecraft Java 26.4.1。上游在 Modrinth 标注保留所有权利，目前未取得明确的再分发授权。第三方影音和图片归各自权利人所有。

[作者项目](https://github.com/YuWan886/Lucky-Pillar) · [上游整合包](https://modrinth.com/modpack/lucky-pillar/version/reFTSncs) · [许可与维护讨论](https://github.com/YuWan886/Lucky-Pillar/issues/2)
