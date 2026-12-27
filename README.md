# Photo Gouache Diptych · 旅行水粉画册

把一张旅行照片做成一页 **3:4 画册**。上半幅保留原片，下半幅在象牙白粗纹纸上画一幅水粉或哑光丙烯小画，配手写题名、地点、日期和三枚试色。从照片中挑一件有辨识度的物件，做成左侧的金边珐琅徽章。右侧默认盖一枚跨过撕口的蓝黑色圆形邮戳。

A Codex skill and a local Swift compositor for turning travel photos into illustrated diptychs. Run the included example offline on macOS.

[效果展示](#效果展示) · [快速试跑](#快速试跑) · [安装到 Codex](#安装到-codex) · [使用自己的照片](#使用自己的照片) · [邮戳设置](#邮戳设置) · [参数表](#参数表) · [常见问题](#常见问题) · [MIT](LICENSE)

## 效果展示

| 默认版 · 手撕纸、珐琅徽章与邮戳 | 简洁版 · 直边拼接 |
| :---: | :---: |
| [![手撕纸边、立体灯塔徽章和蓝黑邮戳](examples/preview.jpg)](examples/preview.jpg) | [![保留相同原片和小画的直边版本](examples/plain.jpg)](examples/plain.jpg) |
| 徽章与邮戳 · [复现命令](#快速试跑) | `--plain` |

**看细节** · 撕口时宽时窄，纸芯松散处带有几簇细丝。徽章按轮廓裁切，旋转后再计算宽度，让它压住照片和下方纸面。

| 左侧 · 金边珐琅徽章 | 右侧 · 蓝黑色邮戳 |
| :---: | :---: |
| ![金色分隔线和手撕纸纤维](examples/detail.jpg) | ![跨过撕口的圆形邮戳，纸上可见轻微断墨](examples/postmark.png) |

**看笔触** · 灯塔的白墙大半由纸色留出来。细线只点出栏杆和窗，岩石用几块赭色铺开，海面在干刷收笔处自然露出纸纹。

![水粉下幅局部，展示松动的轮廓、平涂色块和干刷笔触](examples/brushwork.png)

**看素材** · 两版共用同一张照片和同一幅小画。点击图片可查看大图。

| 上幅原图 | 下幅纸面 | 独立徽章 |
| :---: | :---: | :---: |
| [![灯塔场景](examples/lighthouse.jpg)](examples/lighthouse.jpg) | [![水粉画、题字和三枚试色](assets/panel.png)](assets/panel.png) | [<img src="assets/pin.png" width="124" alt="透明背景的灯塔徽章">](assets/pin.png) |
| 1536 × 1024 | 1848 × 1232 | 700 × 700，带透明通道 |

灯塔场景、小画和徽章均由 AI 生成，地名与日期仅作示范。两张成品由本仓库的 [Swift 脚本](scripts/compose.swift) 合成。

## 快速试跑

试跑只需要 **macOS 和 Swift**。合成器使用系统的 Core Graphics 和 Image I/O。下载仓库后可离线完成示例，无需 API 密钥或额外的图像库。

### 1. 获取项目

在「终端」运行 `swift --version`。如果尚未安装开发工具，执行 `xcode-select --install`，完成安装后再继续。

```sh
git clone https://github.com/Yinbob/photo-gouache-diptych.git
cd photo-gouache-diptych
```

也可以[直接下载 ZIP](https://github.com/Yinbob/photo-gouache-diptych/archive/refs/heads/main.zip)，解压后在含有 `SKILL.md` 的目录打开终端。后面的命令均从这个目录执行。

### 2. 生成上方的两种效果

```sh
swift scripts/compose.swift examples/lighthouse.jpg assets/panel.png output/light \
  --pin assets/pin.png --postmark-place "NORTH POINT" --postmark-date "08 JUN 2025"

swift scripts/compose.swift examples/lighthouse.jpg assets/panel.png output/plain \
  --plain

open output/light-preview.jpg output/plain-preview.jpg
```

脚本会自动创建 `output/`。每个前缀对应三个文件。再次试跑时把 `output/light` 改为 `output/light-v2`，避免覆盖已生成的作品。

| 示例文件 | 尺寸 | 适合用途 |
| --- | --- | --- |
| `light.png` | 1536 × 2048 | 无损母版，放大查看纸纤维和徽章 |
| `light.jpg` | 1536 × 2048 | sRGB 分享图，最大宽度 4320 像素 |
| `light-preview.jpg` | 1080 × 1440 | 构图预览，最大宽度 1080 像素 |

### 3. 选择后续工作方式

- **想从一张新照片开始**，按下节安装技能。Codex 需要可接收参考图、生成透明 PNG 的图像工具来制作新素材。
- **已有插画和透明徽章**，可以直接跳到[手动合成](#手动合成)。Swift 只负责裁切、撕纸、徽章定位、盖邮戳、导出和校验。

## 安装到 Codex

在仓库根目录运行下方命令，把运行所需的文件复制到个人技能目录。若目标已存在，命令会停止复制，保留原有版本。

```sh
dest="$HOME/.agents/skills/photo-gouache-diptych"
mkdir -p "$HOME/.agents/skills"
if mkdir "$dest"; then
  cp -R SKILL.md agents assets scripts LICENSE "$dest/"
fi
```

新建 Codex 会话，附上一张照片。输入 `$photo-gouache-diptych` 调用技能。第一次可以附上仓库的 `examples/lighthouse.jpg`，使用下面的请求。

```text
用 $photo-gouache-diptych 把这张照片做成旅行画册。
题名 The Last Light，地点 NORTH POINT，日期 8 June 2025。
保留照片中的灯塔和小屋，以灯塔做金边珐琅徽章。
用几块清晰的平涂色形和细而不闭合的手绘线条，留下干刷的纹理。
请输出无损 PNG、分享 JPG 和预览，并保留下幅和透明徽章供我调整。
```

重新生成的小画和徽章会有细节差异。需要复现 README 中的成品时，使用[快速试跑](#快速试跑)中的现成素材。

## 使用自己的照片

### 交给 Codex 制作

1. **选照片。** 优先选择横幅照片，给下缘留少量空间。上幅按 3:2 取景，竖图可能裁掉较多内容。可明确指出必须保留的人物、动物或器材。
2. **确认文字。** 指定地点和拍摄日期。没有指定时，技能会查看文件名和拍摄元数据。缺失的字段可以省略。英文短标题可以自行指定或让 Codex 拟写。
3. **挑纪念物。** 选择缩小后仍好辨认的轮廓，如帆船、飞鸟或缆车。徽章默认位于左侧撕口，约占整幅宽度的 11%。
4. **看两遍成品。** 缩小查看主体与留白，放大检查英文字母、日期、三枚色样、纤维和透明镂空。修改局部时复用已确认的素材。

可直接复制下面的请求，替换方括号内的内容。

```text
用 $photo-gouache-diptych 制作这张照片。
地点 [英文地名]，日期 [日 月 年]，标题请根据画面拟定。
保留 [主体和重要细节]，用 [照片里的物件] 做徽章。
下幅用照片里的三种主要颜色，留出纸白和几处自然断笔。
请把成品和可以复用的纸面、徽章分别保存。
```

后续只调整纸边时，可以这样说。

```text
沿用上一版的原片、水粉下幅、文字和透明徽章。
保留撕口种子和深度，把 --fray 调到 1.5，另存为第二版。
```

### 手动合成

在项目根目录运行 `mkdir -p work`，把三份素材放进去。需要从头绘制时，[SKILL.md](SKILL.md) 提供了水粉下幅和珐琅徽章的独立提示词。

| 文件名 | 准备要求 |
| --- | --- |
| `work/photo.jpg` | 完整原片，建议使用 8 位 sRGB 或 Display P3 |
| `work/panel.png` | 3:2 横幅不透明纸面，已排好小画、题名、地点日期和色样，顶部留白 |
| `work/pin.png` | 一枚透明背景徽章，沿物件外轮廓切割，不带白边、底板或预先绘制的投影 |

先检查拍摄信息和默认裁切。这条命令只输出信息，不写入成品。

```sh
swift scripts/compose.swift work/photo.jpg
```

确认取景后，合成画册。第三个路径是输出前缀，无需添加扩展名。

```sh
swift scripts/compose.swift work/photo.jpg work/panel.png output/trip 0.5 0.5 \
  --pin work/pin.png --pin-width 0.11 --angle 7 --fray 1.25
open output/trip-preview.jpg
```

两个位置参数依次控制水平和垂直裁切。0 靠左或上，1 靠右或下，默认均为 0.5。比如一张 4000 × 3000 的照片会裁成 3999 × 2666。若主体贴近下边缘，可用 `0.5 1` 保留下方内容，同时减小撕口深度。

```sh
swift scripts/compose.swift work/photo.jpg work/panel.png output/trip-v2 0.5 1 \
  --pin work/pin.png --tear-depth 0.015
```

## 邮戳设置

带徽章的画册默认有邮戳。圆心跟随右侧撕口的实际高度，直径约为画宽的 14%。纸上的墨迹有不均匀的断点，照片纹理也会透出来。无需单独准备邮戳素材，生成下幅时请让纸面顶端留空。

- **通过 Codex 制作**时，技能会把已确认的地名和日期传给脚本。想让右边留白，直接说「保留撕纸和左侧徽章，去掉邮戳」。
- **手动运行**时，脚本不读取图片里的文字。通过 `--postmark-place` 和 `--postmark-date` 指定印文。缺地点时用 TRAVEL / POST，缺日期时用波纹。两个参数都省略，仍会盖一枚通用邮戳。
- **只去掉邮戳**时，在带 `--pin` 的命令中加 `--no-postmark` 并移除其余邮戳参数。直边简洁版 `--plain` 会同时去掉撕口、徽章和邮戳。

```sh
# 沿撕口稍向左移动邮戳，避开右缘的主体
swift scripts/compose.swift examples/lighthouse.jpg assets/panel.png output/stamp-left \
  --pin assets/pin.png --postmark-place "NORTH POINT" --postmark-date "08 JUN 2025" --postmark-x 0.80

# 只保留撕纸和金边徽章
swift scripts/compose.swift examples/lighthouse.jpg assets/panel.png output/pin-only \
  --pin assets/pin.png --no-postmark
```

## 参数表

| 参数 | 默认值 | 调整方法 |
| --- | --- | --- |
| `--pin` | 需提供路径 | 透明 PNG。脚本自动裁掉外围空白，添加贴近纸面的阴影 |
| `--postmark-place` | 通用字样 | 上弧地名，单行最多 32 个字符，建议简写 |
| `--postmark-date` | 邮政波纹 | 日期栏，单行最多 16 个字符，如 `"08 JUN 2025"` |
| `--postmark-x` | 0.87 | 邮戳圆心距左边的比例，0.68–0.91 |
| `--no-postmark` | 关闭 | 传入该开关可取消默认邮戳，保留撕纸和左侧徽章 |
| `--fray` | 1.25 | 0–2。0 关闭独立纤维，1 为基础密度，超过 1 时在松散处增加细梢 |
| `--tear-depth` | 0.034 | 0.008–0.040。主撕口深入照片的最大距离占画宽的比例。少量纤维可能越过此线 |
| `--tear-seed` | 由原片内容计算 | 非负 64 位整数。更换种子可以改变主轮廓和纤维分布 |
| `--pin-width` | 0.11 | 旋转后徽章可见宽度占画宽的 10%–12% |
| `--pin-x` | 0.135 | 徽章中心距左侧的比例，0.08–0.35 |
| `--angle` | 7 | 绝对值 5°–10°，正数逆时针，负数顺时针 |
| `--plain` | 关闭 | 单独使用，输出直边简洁版，省略撕纸、徽章和邮戳参数 |

**复用同一条撕边。** 记录终端打印的 `Tear seed`。原片重编码或元数据变化可能改变默认种子。只要输出宽度、种子、深度和毛边密度保持一致，就可以单独调整徽章和下幅。下面用灯塔示例原有的种子，将徽章向右移并顺时针旋转 8°。

```sh
swift scripts/compose.swift examples/lighthouse.jpg assets/panel.png output/light-moved \
  --pin assets/pin.png --tear-seed 15672731499298895861 --pin-x 0.22 --angle -8 \
  --postmark-place "NORTH POINT" --postmark-date "08 JUN 2025"
```

## 常见问题

| 遇到的情况 | 如何处理 |
| --- | --- |
| 在 Codex 中找不到技能 | 确认 `~/.agents/skills/photo-gouache-diptych/SKILL.md` 存在，检查是否多套了一层目录，再新建会话 |
| 找不到 Swift 或 CoreGraphics | 在 macOS 上安装 Xcode Command Line Tools。随附合成脚本依赖苹果系统框架 |
| 提示 `Choose a new output stem` | 更换输出前缀。只要三个目标中有一个已存在，脚本就会停止 |
| 提示 `Use a landscape 3:2 illustration page` | 把完整下幅排成 3:2 横图，例如 1536 × 1024。不要把上下拼好的整页当作下幅 |
| 徽章带方块或假棋盘格 | 检查 PNG 的背景是否真正透明，重新导出带 Alpha 通道的素材 |
| 原图太大，图像工具无法读取 | 先用等比例缩小的副本生成小画和徽章。最终合成仍使用原片 |
| 想修改地名或日期 | 文字已经排在下幅中。先编辑纸面，同步修改邮戳的地名和日期，再复用原片、徽章和撕口设置合成 |

## 验证与隐私

```sh
swift scripts/compose.swift --help
bash tests/smoke.sh
```

测试使用灯塔素材，检查尺寸、种子复现、纤维变化范围、邮戳跨缝和开关、参数错误和防覆盖。[GitHub Actions](.github/workflows/test.yml) 在 macOS 上执行同一测试。

合成器会重新解码 PNG，在同一色彩空间中比对裁切原片和成品上半幅，跳过撕口窄带、徽章投影和邮戳区域。正常情况下日志显示 `PNG photo RGB mismatches outside seam, pin and postmark 0`。这项检查不覆盖有损 JPG 或题字准确性。PNG 支持保留 Display P3，其他色彩空间按脚本的 sRGB 路径处理。

Swift 合成在本机完成。使用在线图像工具生成素材时，参考图可能发送给所选服务。私人原图放入 `work/`，输出放入 `output/`。自定义参考可放在技能目录下的 `private/panel.png` 和 `private/pin.jpg`。这些目录已加入 [.gitignore](.gitignore)。公开分享前，请检查暂存文件、图片元数据和日志中的个人信息。

## 许可

项目采用 [MIT License](LICENSE)。请确认你有权分享自己使用的照片和素材。
