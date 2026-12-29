---
name: photo-gouache-diptych
description: "把用户的旅行照片制成上半幅原片、下半幅提炼单一主题的极简干笔水粉或哑光丙烯小画的 3:4 摄影画册，默认在自然手撕纸交界左侧别一枚取自原片的金边珐琅旅行徽章，右侧默认盖一枚磨损的蓝黑色圆形邮戳，配手写英文题名、地点日期和三枚试色。适用于旅行明信片、照片与水粉双联画、撕纸、邮戳和徽章效果的制作与修改。Use for travel photo and gouache diptychs with a torn paper seam, an enamel pin and an optional worn postmark."
---

# 摄影与干笔水粉旅行画册

用户本次指定的内容、文字和风格优先。默认每张选定原片输出一幅独立作品，不批量处理同目录里未指定的图片。保留原片和旧版。

## 从照片里选一个主题

- **先看缩略图，暂时遮住文字。** 找出最容易认出的方向、动作或明暗关系，用一句话说清“什么，正在怎样”。例如“蓝河绕过金色林尖”。若一句话里要用好几个“还有”，先删到剩一个重心。标题、用户指定的内容和已确认的主体优先。
- **找出不可缺的环境。** 想象拿掉岸线、坡面或枝头。若看不出主体在哪里、离什么有多近，或动作失去了落点，就把这块环境连同主体一起画。比如“船停在沙滩边”需要船和一片能看出走向的沙滩。两者共同构成一个主题。原片没有的环境不补画。
- **先减笔，再减物。** 让主要形状靠轮廓与位置讲清关系。只传达光色的环境用一两笔带过，边缘敞开。最后删去无关的独立物件。即使主体也做成徽章，下幅仍应让人认出它所在的场景。
- **保留关系。** 两位同行的人、鸟落向花盘的瞬间或潜水者与海龟的距离，都可以构成一个主题。保留关键人物、动物、动作、朝向和相对位置。用户点名要保留的物件都保留，用明度和笔触分主次。若明确要求完整场景，按要求拓宽取景。
- 地名和日期优先使用用户确认的信息，其次采用明确的文件名。缺日期时查 EXIF DateTimeOriginal、IPTC DateCreated，忽略文件修改、导出和下载时间。日期冲突时保留用户指定信息并说明。地名拼写有实质歧义就核对，无法确认时保留原拼法或省略。缺字段时删除对应分隔点，不虚构日期、地点或当地时间。默认不印时分。
- 沿用已确认的题名。需要新题名时，用 2–4 个英文词写出选中的动作或光线，如 Side by Side。地点用大写，日期用英文日月年，如 NORTH POINT · 8 June 2025。

## 分开制作纸面与徽章

新作分别使用原片和一张对应的样张。先查看两张输入。第一张只提供题材与颜色，第二张只提供画法、纸色、比例和排版或珐琅工艺。用户当次指定的风格参考优先，其次用安装目录里的 `private/panel.png` 和 `private/pin.jpg`（若存在），否则用[下幅样张](assets/panel.png)和[珐琅样张](assets/pin.png)。不带入参考中的景物、题字和色板。原片过大时用等比例缩小的副本供生成，合成上幅仍读取完整原片。

局部修订以已确认的下幅为编辑底图，按需对照原片。优先锁定用户喜欢的笔触、构图和文字，只改变指定部分。

### 手绘下幅

下幅是一张横向 3:2 的暖象牙白纸。把选中的主题画成一组小而有方向的笔触，四周和形体之间都留出纸色。仅徽章有立体光泽。

- **先定一笔。** 顺着河流、船身、脊背或光的走向落笔。让笔腹形成清楚的哑光色块，转弯处露出笔锋，提笔处留下干刷飞白。让最深的颜色和最清晰的边集中在同一处。默认干笔水粉，也可用哑光丙烯。
- **把重复物聚成形。** 一片树林可用一长一短两簇竖笔，一排窗可以只留错落的几点。让相邻笔触有疏密、轻重和高低变化。只在关键转折处补几根微颤的细线，保留断口、细小错位和没有填满的边。纸纹在笔尾显现，空白处保持安静。避免给所有色块加毛边、勾满轮廓或统一覆盖噪点。
- **让留白参与造型。** 从原片提炼深色、主色和一点亮色，略收纯度。用纸白留出受光面、弯道内岸或船篷下的空隙。试色沿用这三色，点睛色不必在画中占一整块。
- **可以有一点手绘瑕疵。** 选一小段次要的地景、岸线或倒影，用快没颜料的扁笔轻扫，笔毛分叉处自然漏出纸白。长短、浓淡和断口各有变化，留一两处没补齐的边。人物脚下、车轮下或船底仍留一点接触阴影，让主体有落点。把瑕疵留给笔触，保护人物动作、主体结构和文字。
- **用局部深色衬光。** 画极光、晚霞或灯火时，先找亮色最有表现力的一处转折。沿光的走势在背后压一点原片中的深色，交界处两色略相融，外侧干刷收笔。亮色若淹没在纸白里，只在旁边补一小笔。深色若连成大块，先把光带之间、光与地景之间的纸白让出来。

| 照片 | 画进下幅的内容 | 留给上幅的内容 |
| --- | --- | --- |
| 秋林河湾 | 灰松石蓝从远处折向左，再向右下扫宽。内弯留白。远岸短、近岸长的两簇松绿与金黄竖笔托出水势 | 云影、满山树冠、逐棵枝叶 |
| 海岛近岸停船 | 船和沙滩共同构图。浅金色沙滩从左前方向右下收窄，与船身之间留一线纸白作浪边。浅碧海水横扫两笔，保留断开的倒影。淡蓝天空轻扫一笔 | 桌椅、枯树、远船、细碎沙石 |
| 暮色港口 | 船尾一块深靛色，两点灯光向下断成短笔。若吊臂是辨认船型的关键，压成一道折线 | 岸边建筑、整片晚霞、密集索具 |

用一句话替换 `[motif]`，说清主体和关键环境的关系。用 `[marks]` 写明各自从哪里起笔、在哪里交接或留白，哪些只用淡色带过。删去的对象无需逐个列入负面提示。按实际介质替换 gouache，填入三种颜料、准确题名和已知页脚字段，缺失字段连同多余的分隔点一起去掉。

```text
One 3:2 landscape lower page only, flat scan of pale warm ivory paper. Image 1 supplies the motif and colors. Match image 2's restraint, brush economy, paper, spacing and lettering. Replace its subject, palette and words completely. No photograph, seam, badge, postmark or frame.
Paint one small scene from image 1: [motif]. [marks] Keep the shapes that establish the setting and the space between them clearly legible. Preserve the chosen subjects' count, orientation and relative positions. Suggest atmosphere with sparse, open strokes of diluted color. Let unrelated scenery fall away into bare paper.
Use matte dry gouache with [pigments]. Let a loaded flat brush make the main shape in its direction of travel. Ease pressure into a broken dry tip. Group repeated forms into uneven rhythms, saving a few fine interrupted lines for the focal detail. Let paper do the work of light. No general outline, filled backdrop, smooth digital gradients or added distress.
Allow a few natural hand-painted imperfections. Skim a nearly dry flat brush over a secondary shape. Let the bristles split, skip over the paper tooth and leave a few uneven gaps of untouched ivory. Keep the focal gesture clear. If the subject rests on a surface, retain a tiny contact shadow.
Center a single small, unframed study just above midpage. Aim for about 42% of page width, allowing a slender subject to stay slender. Balance the whole group with the upper and lower quarters empty. At 66% down the page write “[title]” in tiny, delicate slanted grey-brown handwriting. At 72% center one compact line of small dark serif text “[footer]” followed on the same baseline by exactly three small separate horizontal brush tests in the pigment order above. The whole line spans about 45% of the page. No other lettering.
```

**极光与雪地的哑光丙烯示例**

新作从前三段选取适用的笔触描述填入 `[marks]`，主模板的介质改成 `matte acrylic`。按原片调整光带方向、颜色和前景，原片没有的物件直接删去。局部修改时，只选用户点名的段落，接上第四段保护已有画面。例中的深蓝适用于这张绿极光，其他题材按原片选色。

```text
Let the emerald aurora sweep from low left to high right in a slim, gently folded ribbon. Lift a few uneven vertical rays with a flat bristle brush. Show ridges of opaque matte acrylic where the brush is loaded and let the tips break into bare ivory. Keep open paper above and between the rays and a clear gap between the ribbon and the distant trees.

Tuck a short Prussian blue stroke behind the tallest green curtain and a thinner broken swipe under the brightest turn. Let the blue meet the luminous green along just part of the fold. Taper into scattered bristle tracks. Keep the green dominant and the sky open. Avoid a continuous dark outline, a painted backdrop or a digital glow.

Break up the pale blue-grey snow at the figure’s feet. Drag a nearly empty brush sideways, lift it early and let a few bristles trail off. Leave irregular slivers of ivory between the truck and the figure and a tiny fleck of shadow under the boots. Let the outer edge of the snow stay unfinished.

Edit only the requested brushwork on this approved lower page. Preserve the scale, positions, paper texture, untouched paint, margins, handwriting, footer and three swatches. Return the complete page at its original aspect ratio.
```

**交稿前看两次**

1. 把下幅缩到约 200 像素宽，遮住文字和装饰。能读到“船停在沙滩边”还是只能认出“一条船”？若只剩物件，把决定场景的形状和间距补回来。若画面拥挤，先合并背景笔触，删无关物件，保留构成主题的双方。不要靠缩小整幅插画解决。
2. 在原尺寸检查笔画起落、纸白与细线的交接。确认主体结构、关键人物或动物的数量与动作，核对题字、日期和三枚试色。若仅局部有误，保留已确认的其他部分。若整组偏移，将画、标题和页脚一起居中。用户要求更可爱时再调整表情和圆润度。

用户要求“其他部分保持不变”时，以旧版无损成品为底，只合入选定区域的新笔触。放大检查交界有无硬切、重影或模糊色块，再缩小确认亮色仍是视觉中心、主体没有悬空。若要声称其余区域逐像素一致，先在同尺寸、同色彩空间的无损图上比较修改范围外的像素。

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
