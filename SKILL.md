---
name: photo-gouache-diptych
description: "把用户的旅行照片制成上半幅原片、下半幅居中干笔水粉或哑光丙烯小画的 3:4 摄影画册，默认在自然手撕纸交界左侧别一枚取自原片的金边珐琅旅行徽章，右侧默认盖一枚磨损的蓝黑色圆形邮戳，配手写英文题名、地点日期和三枚试色。适用于旅行明信片、照片与水粉双联画、撕纸、邮戳和徽章效果的制作与修改。Use for travel photo and gouache diptychs with a torn paper seam, an enamel pin and an optional worn postmark."
---

# 摄影与干笔水粉旅行画册

用户本次指定的内容、文字和风格优先。默认每张选定原片输出一幅独立作品，不批量处理同目录里未指定的图片。保留原片和旧版。

## 观察照片

- 查看原片及 [下幅样张](assets/panel.png)。生成下幅时把下幅样张作为第二张样式输入。参考只规定画法、纸色、字号、相对尺度和留白，不能混入参考中的风景或地名。
- 找到画面独有的两三处关系，例如前后遮挡、手势与视线、弯曲的岸线或灯火与倒影。挑三种代表色，兼顾暗部、主色和亮点。
- 地名和日期优先使用用户确认的信息，其次采用明确的文件名。缺日期时查 EXIF DateTimeOriginal、IPTC DateCreated，忽略文件修改、导出和下载时间。日期冲突时保留用户指定信息并说明。地名拼写有实质歧义就核对，无法确认时保留原拼法或省略。缺字段时删除对应分隔点，不虚构日期、地点或当地时间。默认不印时分。
- 拟一个 2–4 词的英文短题名，写出此景独有的动作、光线或关系，如 Side by Side。地点用大写，日期用英文日月年，如 NORTH POINT · 8 June 2025。

## 分开制作纸面与徽章

两次生成分别使用原片和一种参考。下幅只参考水粉样张，徽章只参考[珐琅样张](assets/pin.png)。参考图只示范质感、比例和手法，不引入其主体、色调、标题、地名和日期。若安装目录的 private/ 内已有 panel.png 或 pin.jpg，优先用对应的本地样张。保留本系列的暖象牙白纸、原片提取色和干笔水粉。只有徽章有立体光泽。

### 手绘下幅

- 默认用干笔水粉，也可以用哑光丙烯。先挑几块能读出主体的大胆平涂色形，保留三四种原片主色。把最清楚的对比留在焦点，背景用两三笔交代。让受光面、天空或水面的一部分直接露出象牙白纸。
- 在转折、连接和特征细节处用细而略有颤动的手绘线。让笔锋有轻重、停顿和自然断开的地方，轮廓不必闭合。边缘可有轻微错位，偶尔留下一角未填满的颜色。主体的姿态、数量和结构必须准确。
- 保留粗纹纸上细微的颗粒。让干刷在纸纹高处留下并行的刷毛痕，低处断续露底。厚涂处平实，笔尾逐渐变干，留出几段安静干净的纸面。避免均匀做旧、满页噪点、刻意污渍、机械描边、渐变塑形和过度抛光。
- 手工痕迹只用于小画和试色。原片、题名拼写、日期、徽章金属质感照旧。整张下幅单独生成，顶边干净，邮戳和撕口留给最终合成。


使用可接收参考图的图像生成工具，一次生成一张 3:2 横向的完整纸面。把下列英文提示中的方括号替换为本图内容，写清人数或动物数目、姿态、朝向、衣物、器材及相对位置。可按题材进一步精简。若生成工具无法接收超大原片，用等比例缩小的参考副本生成两份素材，合成时仍读取完整原片。

```text
Make one finished 3:2 LANDSCAPE companion art print on warm ivory cold-pressed paper with fine visible tooth, full bleed flat scan. Keep the top paper margin blank and intact. No photo, tear, badge or stamp on this page. Image 1 is the only content source. Use image 2 for miniature scale, negative space, paper tone and centered typography. Keep the painting loose and visibly handmade even when the example looks precise. Replace all subjects, colors, title, place and date from Image 2.
The entire group including both lines and palette floats in the center of the page, with equal blank paper above and below, about a quarter each. One tiny isolated vignette spans roughly 42–48 percent of the width and 35 percent of the height, just above center. [Describe the actual scene, decisive gesture, layered silhouettes, distinguishing details and the few marks used to imply surroundings.] Preserve the pose and viewpoint. Let blank paper complete the forms.
Paint with matte gouache or flat opaque acrylic on rough paper. Reduce the subject to a few bold, clearly defined flat color shapes, using three or four pigments from the photo. Keep decisive edges at the focal point. Let untouched ivory form part of a highlight or distant shape. Suggest the background in just a few strokes.
Use delicate, slightly hesitant hand-drawn lines only at telling details. Vary their weight, break a contour, leave a tiny sliver of paper between shapes or let paint just overshoot a line. Let dry paint skip over the grain with visible directional bristle tracks, slight overlaps and uneven organic edges. Keep broad quiet areas. Avoid smooth vector perfection, uniform outlines, synthetic grain overlays, artificial stains, glossy modeling, filled rectangular backgrounds, precise photorealism or cartoon exaggeration. Preserve anatomy, object structure and legible type.
At y=66% place the small centered title “[Title]” in fine, lightly slanted grey-brown handwriting. At y=72% center ONE compact row as a unit: “[PLACE · D Month YYYY]” in understated small charcoal book serif, then exactly three tiny separate flat dry-brush pigment dabs on the same line to its right: [dark], [main], [accent]. Entire row about 45% width. No labels on swatches, ruled lines, extra text, signatures, logos, borders, tape or mockup. Keep the bottom quarter empty.
```

- 在原尺寸检查至少一处笔触变化和自然露纸。若像矢量图，局部减去轮廓线和填色，保留题字、三枚试色及已确认的构图。
- 不默认画成可爱卡通。用户要求更可爱时，局部调整动物眼神、圆润度和表情，保留其余构图。
- 缩略图看留白和叙事，放大检查手指、眼神、腿脚、器材连接、文字拼写和三枚色样。若有问题，针对有误部分做局部编辑，保持正确区域。若整组明显靠下，连同图画、标题和页脚一起移至纸面中心。

### 一枚独立的旅行纪念徽章

- 从当前原片中挑出缩小到画宽约 11% 后仍能认出的一个物体。优先选择轮廓鲜明、颜色突出、有地点或故事特征的物件或动物。写下两三处识别特征。例如水下合影取抬头展鳍的海龟，港口可取带吊臂的船。风景可提取真实出现的河湾或树丛轮廓，勿虚构地标。
- 单独生成透明 PNG。第二张图用珐琅样张，替换下方占位符。先平放，保留自然姿态，倾斜与接触阴影留给合成步骤。金属只占细边和分隔线，珐琅沿用原物颜色，不能改变整幅照片或小画的色彩。
- 检查透明区域和镂空。背景、底板、白边、黑色矩形、预烘焙阴影或假透明棋盘出现时重新生成徽章。选紧凑视角，避免细长物件因按宽度缩放而过高。

```text
Make exactly one isolated premium hard enamel souvenir lapel pin on true transparent alpha. Take only [one subject, silhouette, viewing angle, two or three distinctive details] from image 1. Match [subject colors]. Image 2 is only a material reference for fine polished gold rims, dividers and convincing metal thickness. Do not copy the reference object, palette or background.
A straight-on macro product photograph of the complete unrotated pin, subtly simplified, shallow raised relief, finely beveled gold edges, thin gold partitions, smooth glossy enamel cells. Highlights from upper left, gentle lower right fill. Die-cut along the actual silhouette with transparent openings. No backing plate, white border, scenery, cast shadow outside the pin, lettering or other objects. Avoid cartoon styling, flat sticker graphics, vector icons and plastic surfaces.
```

## 合成与验证

每幅上下各占 50%，宽高比 3:4，两部分无间隙。上半幅直接取原图，不用生成稿重画，不加滤镜。先选合适的 3:2 取景区域，避开裁掉脸、手、动物、重要物体和倒影。无法安全裁切时，按用户要求仅延展外围环境，保留全部主体，说明扩图范围。

### 自然手撕纸边缘

照片底部采用自然、不规则的手撕纸边缘，具有清晰细腻的纸张纤维、细小毛边和真实的撕裂层次。保留上下各半的构图、现有纸张色调、画法、徽章和排版。

- **整体轮廓**。从远处看，边缘有长短不一的缓坡和相对平静的段落，偶尔出现一侧陡、另一侧缓的浅缺口。转折位置、跨度、深浅随每张原片变化。主要高低落差通常约为画宽的 2.9%，按主体余量灵活减小。避免横平直线、均匀波浪、等距锯齿、尖锐裂口和夸张起伏。
- **纸芯和纤维**。近看能分辨薄表层和浅色纸芯，露出的纸芯时宽时窄，局部合拢。细小毛边沿拉扯方向稀疏成簇，在较松的部位稍增几簇根部宽、末梢细的毛边，偶有稍长的弯曲纤维从断面伸出。纸张受力较紧处保留干净的边段。只增毛边时固定种子、主轮廓、撕口深度和徽章位置。保留下幅纸纹，避免连续白色描边、平行条带、满边均匀绒毛和厚重投影。
- **系列检查**。并排比较每张的长坡方向、主要凹口位置和纤维密集处。若两条轮廓过于相像，仅为其中一张换撕边种子。不能复用同一张蒙版或把同一条边平移、镜像。仅修改徽章或题字时沿用原种子，保留已确认的撕边。
- **避让**。先查看照片底部，给人物、手脚、动物、器材和重要倒影留出余量。若撕边太近，优先在对应位置选更浅的轮廓或调小最大深度，不移动已确认的主体和下幅。

### 徽章与撕边的交界

- 左侧跨缝放一枚徽章，默认中心距左边 13.5% 画宽。按旋转后的可见轮廓计宽 10%–12%，倾斜 5°–10°。以局部撕边为准，上方约四成压住照片，下方约六成搭在纸面，徽章右下方只留一小片贴近纸面的柔和接触阴影。若遮挡主体，在左侧微调水平位置和倾斜方向。下幅图、题字、页脚与三枚色样保持整体居中，计算留白时排除徽章与邮戳。

### 右侧跨缝邮戳（默认开启）

- 在画面右侧盖一枚低调的蓝黑色圆形邮戳。圆心默认位于画宽 87% 处，沿该处撕口的局部平均高度居中。直径约占画宽 14%，上下两侧都要有墨迹。上半圈落在照片，下半圈压在纸面。若压住重要物件，先在右侧水平挪动，圆心跟随新位置的撕口。
- 用细双圈、短弧字、小星标和日期栏，轻微旋转。让印泥透出原片与纸纹，边缘局部断墨，磨损疏密和轻重有变化。保持低对比，避免底板、白边、浮雕和投影。只在合成时盖一次，禁止在小画里重复生成。
- 有可靠信息时，用 `--postmark-place` 和 `--postmark-date` 明确传入与页脚一致的地名和日期。地点使用简短大写名称，日期压缩为日、英文月份缩写、年，如 `08 JUN 2025`。禁止猜测或从系统时间补全。地名缺失时用通用 TRAVEL / POST 字样，日期缺失时用三条短波纹。只给已有作品加邮戳时复用原片、下幅、徽章、裁切和撕边参数。
- 用户只想去掉邮戳时加 `--no-postmark`，并省略所有 `--postmark-*` 参数。此时保留撕纸和左侧徽章。`--plain` 为直边、无徽章、无邮戳的简洁版。

macOS 可用随附的 [Swift 脚本](scripts/compose.swift) 检查与合成。以下地点和日期仅为样例，使用时替换或省略。路径以技能目录为基准，输出前缀指向用户工作目录。脚本在本机合成并自动处理 EXIF 方向。原片和水粉下幅宜用不透明的 8 位 sRGB 或 Display P3 图片，徽章须有真实透明通道。

```sh
swift scripts/compose.swift "/path/source.jpg"
swift scripts/compose.swift "/path/source.jpg" "/path/panel.png" "/path/成品/作品名" 0.5 0.5 --pin "/path/pin.png" --pin-width 0.11 --angle 7 --pin-x 0.135 --postmark-place "NORTH POINT" --postmark-date "08 JUN 2025"
```

输出前缀后紧跟的两个数是水平和垂直裁切锚点，取值 0 至 1，默认均为 0.5。垂直为 1 保留下边缘并从上方裁切，0 保留上缘。用户原片由外部路径提供时用绝对路径，输出前缀不要带扩展名。每次选未使用的前缀。下幅须为接近 3:2 的成稿，文字与三枚色样已在纸面中。脚本只负责裁切、合成、制作撕边、放置透明徽章和盖邮戳。脚本不会读取下幅文字。可用 `--postmark-x 0.87` 调节邮戳中心，范围 0.68–0.91。默认模式需提供 `--pin`，徽章位置、角度、宽度和撕边参数均可省略。正角度逆时针，负角度顺时针，`--pin-x` 为中心横向比例，允许 0.08–0.35。仅在用户要求恢复旧版直边无徽章时，以 `--plain` 替代整组徽章参数。若模组缓存受限，把 Swift 的 -module-cache-path 指向可写临时目录。

撕边参数仅影响带徽章的模式。脚本从原片文件内容计算默认种子，调整徽章大小、角度、位置或更换下幅时不会改变撕边。脚本会打印本次使用的种子。

- `--tear-seed N` 可指定非负整数来复现某次撕边，或为同一张照片换一个撕口。重编码原片或更改其元数据后，如需复现，传入之前记录的种子并保持输出宽度一致。批量制作时让各张原片使用自己的默认种子。
- `--tear-depth 0.034` 限制主撕口向照片内延伸的最大距离，占画宽的比例，默认 0.034，可用 0.008–0.040。零星纤维可能略微伸出。主体靠近底边时可降至 0.015 或更低。纸芯厚度和纤维疏密独立变化。
- `--fray 1.25` 为默认毛边密度。范围 0–2。1 复现旧版，1.25 在原有毛边基础上增加约四分之一的采样机会，增加的细丝集中在纸芯松散处，0 仅关闭独立纤维。检查原尺寸和缩略图，若出现连续绒边，降低此值。保留同一种子、宽度、深度和密度以复印同一张撕边。

在其他环境用等效的本地合成工具。令 k 为取整后的 min(照片宽/3, 照片高/2)，上下各 3k × 2k，合成 3k × 4k。导出无损 PNG、便于分享的 sRGB JPG 和小预览。合成完全在本地运行。生成素材时根据所选工具核实照片处理方式，公开示例仅使用有分享权限的素材。检查 PNG 中撕边窄带、邮戳、徽章和投影区域以外的上半幅与裁切原片在同一色彩空间的像素。放大检查纸芯、毛边、金属光影、邮戳的断墨和日期，缩小核对跨缝位置、可见比例、主体、文字和边距。脚本的纸面边距是估算，仍需查看成品预览。如原片有特殊色域、透明度或 HDR，单独核对转换，不宣称未验证的逐像素一致。

回复中展示预览，链接成品和本次实际提示词，简要说明裁切位置和信息来源。给旧成品加撕边与徽章时，优先复用原片及已确认的干净下幅，不重新生成题字、画作或配色。仅改字或表情时使用已有作品做局部编辑，保留其余部分。
