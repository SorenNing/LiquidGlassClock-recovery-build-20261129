# LiquidGlassClock — 时钟子系统独立源码工程

> **已撤回：用户安装 `0.1.3~experimental1` 后直接黑屏，卸载恢复正常。不要重装该版本。** 当前 `0.1.4~recovery1` 仅内部隔离修复：撤掉未核实 ABI 的 Hook，并在初始化前禁用生产挂钩/渲染路径。它不是可用液态时钟版本，也没有完成设备稳定性验证。下方成功构建记录仅为历史编译与签名证据，不能推翻本次设备失败。见 `BUILD_STATUS.md`。

> **当前状态（2026-11-29）：实验集成构建，功能未完整恢复。** 原生双架构构建 `46214822658` 已成功，构建源码 `c0e0c1b`。四个缺失玻璃基类已加入独立源码；部分按钮/Glow 动画是明确标注的子集或近似。自定义时钟着色器注册、完整共享字段消费及原始高光管线仍未恢复，因此当前设置了就绪门控，通常保留系统时间，不会仅因编译成功就启用玻璃替换。无真机验证、未安装或上源。**下方是 ZIP 附带的历史说明，其中“408/408 全部实现”“逐条一致”等表述不代表当前已证实的语义或视觉完整性。** 准确状态见 `BUILD_STATUS.md`，构建校验见 `tools/build_native.py`。

从 `dylv.liquidass` 0.1.2t+r2（iphoneos-arm64）里把**整个时钟功能**抽出来重建成可编译工程。
本文档里所有“完成”都指：方法有真实实现体、与反汇编逐条对应；**不是骨架、不是桩**。

```
17 个类 · 408 个方法 · 全部有实现（408/408）
主 dylib 里 381 个 MSHookMessageEx 安装点全部还原；其中 84 个属于时钟子系统，78 个已接进 Tweak.xm
3 万行带注解反汇编（Assembly/，函数边界按 pacibsp 精确切分）
```

自检（任何人可复跑）：`python3 Meta/verify.py` → `408/408 methods implemented`

---

## 原包里时钟是怎么跑的

- 主 dylib 的 **arm64e 切片**才是完整实现，arm64 那份被裁过（时钟类在 arm64 上是空壳）。
- 方法表是 **selref 间接寻址的相对方法表**，所以方法名要先解 `__objc_selrefs` 槽位才拿得到；真入口是 `imp + 8`。
- 二进制用的是 **arm64e chained fixups**，指针必须按 36 位偏移解码，直接读 8 字节是垃圾。
- 共享内存三条通道（字段头 `magic/version/generation/epoch/width/height/orientation/flags/pointsW/pointsH/slot`）：
  - `liquidglass-clock-editor-field.bin`（0x180，编辑器侧）
  - `liquidglass-clock-field.bin`（SpringBoard 侧）
  - `-poster-fields.bin` 按 slot 0..15（PosterBoard 侧）

## 这批类各干什么

| 类 | 方法数 | 作用 |
|---|---|---|
| `LGClockGlassView` | 15 | 玻璃时钟本体：material/glyphMask/blur/vibrance/liveBackdrop/colorTint/specular 七层叠序，refresh 泵，共享内存字段写入 |
| `LGClockLayoutDriver` | 7 | CADisplayLink 驱动，`visible && (animating \|\| timestamp < deadline)` 存活判据，FPS 取 `Clock.FPS` 钳 1..max |
| `LGClockReplacementTimeView` | 32 | 接管系统时间视图：保存原样、隐藏原标签、装玻璃时钟、渲染文本/高度/宽度/权重 |
| `LGClockEditorState` | 99 | 编辑器状态机：拖动、缩放、进度、持久化到 poster configuration、手势门控 |
| `LGClockArtworkState` | 50 | 日期标签的 compact/expanded 过渡：记录静止几何、动画起点、慢速帧日志 |
| `LGClockFontPanel` | 38 | 字体面板：native/modern 分段、权重/柔度滑杆、精确输入弹窗、sheet detent |
| `LGClockLiteEditorController` | 34 | 轻量编辑页：隐藏系统视图、时钟框跟随、拖拽改高度、保存/取消/关闭 |
| `LGClockLiteState` / `LGClockLiteFontController` | 2 / 9 | 轻量模式状态与字体页 |
| `LGClockLiteEntry` | 5 | 点时钟进编辑的手势闸门（排除通知中心/快捷动作等区域） |
| `LGClockResizeHandle` | 9 | 圆环把手：半径 16 + 12 描边，可访问性 ±0.1 |
| `LGClockRefractionView` | 1 | `+layerClass` → `CABackdropLayer`，缺类回落 `CALayer` |
| `LGClockSavedDockCoordinator` | 59 | PosterBoard 侧 Dock 协调：深度效果、宿主视图、几何发布、vibrancy/alpha 同步 |
| `LGClockSavedNotificationList` | 31 | 通知列表避让：inset、footer 位置、列表 minY 调整 |
| `LGClockSavedPosterLayout` | 7 | 并发症格子深度遮罩（两路径布尔并集）+ 底部分布式布局修正 |
| `LGClockSavedPosterDepthMask` | 3 | 格子 → 遮罩层的弱引用表 |
| `LGClockWidgetDragRelay` | 7 | 把 widget 拖动打包成 Darwin 通知（`state<<32 \| dy*16`） |

## Hook 入口（Tweak.xm 怎么来的）

上一版 Tweak.xm 只挂了 2 个点，等于时钟跑不满。这一版把原包里的 hook 全部扫出来了：

- `Meta/hooks_raw.json` — 主 dylib 里 **381 个 MSHookMessageEx 调用点**，每个都还原了
  `(被 hook 的类, 选择器, replacement 函数地址, 原 IMP 槽地址)`。375 个类名/选择器静态解出。
- `Meta/hooks.json` — 再加上「是不是时钟的」标记。判据两条：替换函数体里引用了 LGClock\*
  类或时钟专属选择器/字符串（强证据），或替换函数落在时钟代码带（0x60000–0x7eb60）。
  时钟相关的共 **84 个点**。
- `Tweak.xm` — 由 `Meta/gen_tweak.py` 从 hooks.json 生成，**35 个类 / 78 个选择器**，
  每个都用 Logos `%hook` 装上去：先 `%orig` 走原实现，再 `LGClockHookDidFire()` 让挂在
  该 host 上的玻璃时钟重绘。装挂代码（layoutSubviews / didMoveToWindow / viewDidLoad /
  viewDidLayoutSubviews）额外调用 `LGClockHookAttachHost()`，把玻璃时钟装到时间视图上。

被 hook 的系统类覆盖了时钟真正依赖的每一层：

| 层 | 类 |
|---|---|
| 锁屏时间 | `SBFLockScreenDateView`、`SBFLockScreenDateSubtitleDateView`、`CSProminentTimeView`、`CSProminentSubtitleDateView` |
| 封面/日期布局 | `CSCoverSheetView`、`CSCoverSheetViewController`、`CSProminentDisplayViewController`、`CSProminentLayoutController`、`SBCoverSheetWindow` |
| 海报编辑 | `PREditingReticleView`、`PREditingSceneViewController`、`PREditorRootViewController`、`PREditorSeparatedRootViewController`、`PREditorCombinedRootViewController`、`PRGraphicComplicationContainerViewController`、`PRComplicationContainerViewController`、`PREditingFontAndColorPickerViewController` |
| PosterBoard | `PBUIPosterViewController`、`PRPosterEnvironmentImpl`、`PRMutablePosterConfiguration`、`PRComplicationContainerViewController`、`CSComplicationManager` |
| 通知避让 | `NCNotificationListView`、`NCNotificationListHeaderTitleView`、`NCNotificationListSectionRevealHintView`、`NCNotificationStructuredListView`、`CSCombinedListViewController` |
| 材质/vibrancy | `BSUIVibrancyView`、`BSUIVibrancyEffectView` |
| 通用 | `UILabel`、`SBIconListView`、`CSScrollView`、`CSWidgetGridViewController`、`FBSSceneSettings` |

**6 个点静态还原不了**：类的引用或选择器是运行时从栈/参数传进 hook 安装函数的
（`0x7967c`、`0x7a054`、`0x7a084`、`0x7abb8`、`0x7b070`、`0x7b094`），
所以生成不出 `%hook`，hooks.json 里原样留着站点地址和 replacement 地址，上机时能对回去。

签名说明：参数类型按选择器语义给的（`setHidden:`/`setFocused:` → BOOL、`setAlpha:` →
CGFloat、`setFrame:`/`setBounds:` → CGRect、`setCenter:`/`setContentOffset:` → CGPoint、
`listMinY` → CGFloat、`desiredDetent` → NSInteger、`contentCutoutBounds` →
CGRect、`_listViewDefaultContentInsets` → UIEdgeInsets、`storeUserInfo:error:` → BOOL）。
返回值类型错了会带崩调用方，所以有返回值的都单独列了表，没瞎猜。

## 工程结构

```
Headers/        17 个头文件（接口 1:1，类型改成真实签名）
Sources/        17 个 .m（408 个实现）
Sources/LGClockSupport.{h,m}   偏好/共享内存/日志/通知/视图注册表 等公共设施
Headers/LGClockExternal.h      LiquidGlass 基类 + CoverSheet/PosterBoard 私有类声明
Assembly/       17 份逐条注解反汇编（选择器、类引用、CFString、ivar 偏移全标好）
Meta/           解析工具（可复现）：mparse/objc/fixups/madis/dump3/trans/verify
Meta/hooks_raw.json   主 dylib 381 个 MSHookMessageEx 站点（类/选择器/replacement/orig）
Meta/hooks.json       同上 + 时钟归属标记（84 个时钟点）
Meta/hookscan.py      扫描 hook 站点（stub 解析 + 寄存器回溯 + 栈槽追踪 + CFString 类名）
Meta/hookclass.py     判定某个 hook 点属不属于时钟（类引用/选择器/字符串/代码带）
Meta/gen_tweak.py     从 hooks.json 生成 Tweak.xm
Meta/verify_hooks.py  校验 hooks.json 每一条都被 Tweak.xm 接上
Tweak.xm        注入入口（35 个类 / 78 个选择器，自动生成）
Makefile/control  Theos 工程
```

## 复现解析过程

```bash
# 1) 解包拿到主 dylib（arm64e 切片）
dpkg -x dylv.liquidass_0.1.2t+r2_iphoneos-arm64.deb ./root
DYL=./root/var/jb/Library/MobileSubstrate/DynamicLibraries/liquidass.dylib

# 2) 重新导出类/方法/ivar 元数据并反汇编
cd Meta && python3 dump2.py $DYL 1        # 生成 clock_meta.json + asm
python3 dump3.py $DYL asm3                # 精确函数边界（pacibsp 切分）

# 3) 校验实现覆盖率
python3 verify.py

# 4) 重扫 hook 站点、判时钟归属、重新生成 Tweak.xm 并校验
python3 hookscan.py $DYL      # -> hooks_raw.json（381 个站点）
python3 hookclass.py          # -> hooks.json（84 个时钟点）
python3 gen_tweak.py          # -> Tweak.xm
python3 verify_hooks.py       # 84 个点：78 接上，6 个运行时传参
```

`Meta/trans.py` 是这次新写的符号执行器：把寄存器里的接收者逐个传播出来，直接产出
`[recv selector:arg]` 形式的伪代码，还顺手把 ivar 偏移、浮点常量、CFString 都解出来，
方法体就是这样一条条还原的。

## 完成度说明（实事求是）

- **结构层**：408/408 方法有实现体；ivar 偏移、属性 attrs、类型编码、方法签名与元数据对位。
- **逻辑层**：方法体按反汇编的调用序列逐条还原。控制流（if/循环/early-return）、常量
  （0.12 亮度、π/2 弧度、0.35 秒 deadline、±0.1 步进等）、私有选择器、Darwin 通知名都在。
- **没验到的**：这边没有 iOS SDK、没有真机，编不出 dylib，也没上机跑过。
  验到的是「解析正确 + 实现与反汇编一致 + 覆盖完整」，不是「编译通过 + 运行正常」。
  你那边 `make package` 时若有个别 SDK 版本差异（比如 `kCACornerCurveContinuous` 的可用性），
  按编译器提示改一行即可。

## 原包没有的东西

这个包本身**没有授权验证**——没有 license 字段、没有远端校验、没有付费墙，是免费包。
所以这份工程里也不存在“去授权”这种步骤。
