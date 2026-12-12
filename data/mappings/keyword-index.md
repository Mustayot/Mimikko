# Keyword index

Search surface for the archived v19 build: "I remember a label or an endpoint,
where is the code?". Generated on 2026-12-12 from `archived/decoded`.

## What a keyword search can and cannot find

The usual reverse-engineering trick is to search string constants, because
ProGuard renames identifiers but not string literals. For this build that trick
works for **one half of the problem only**:

| Constant kind | Count | Usable as a search key |
| --- | --- | --- |
| `const-string` occurrences in the whole build | 59,897 | - |
| ... containing Chinese characters | 1 | no (a 2,966-character JSON blob) |
| ... containing Chinese, shorter than 30 characters | 0 | - |
| Chinese UI strings in `res/values-zh-rCN/strings.xml` | 137 | yes (part A) |

So user-visible Chinese text is **not** in the code: it is in the resources, and
the code references it by integer id. Searching the smali for `换装` finds nothing;
searching part A for it finds the resource name, then the id, then the classes.

The one Chinese literal in the code is a patch-injected fake server payload in
`archived/decoded/smali/com/mimikko/servant/function/myservant/b.smali`.

Part B keeps the original purpose of this file - endpoint fragments and
preference keys - because those really are string constants in the code.

## Part A - Chinese UI text to code

`Resource` is the name in `res/values-zh-rCN/strings.xml`; `Id` is the integer
from `res/values/public.xml`; `Referenced from` lists smali files that contain
that literal id (capped at 5). A file that contains the id loads the string.

| Chinese text | Resource | Id | English default | Referenced from |
| --- | --- | --- | --- | --- |
| `日` | `a` | `0x7f120000` | `D` | `archived/decoded/smali_classes2/com/mimikko/schedule/c$m.smali`<br>`archived/decoded/smali_classes2/com/mimikko/user/b$q.smali`<br>`archived/decoded/smali_classes3/def/aup$r.smali`<br>`archived/decoded/smali_classes3/def/awf$m.smali` |
| `屏幕已移动` | `a00` | `0x7f1203d9` | `Screen moved` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `搜索` | `a02` | `0x7f1203db` | `Search` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `Delete 键` | `a3` | `0x7f12001d` | `delete` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/b$m.smali` |
| `主屏幕设置` | `a3z` | `0x7f12046c` | `Home settings` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `Enter 键` | `a4` | `0x7f12001e` | `enter` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/b$m.smali` |
| `无法使用快捷方式` | `a5p` | `0x7f1204ac` | `"Shortcut isn't available"` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `%2$s有 %1$d 个快捷方式` | `a5q` | `0x7f1204ad` | `%1$d shortcuts for %2$s` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `%3$s的 %1$d 个快捷方式和 %2$d 条通知` | `a5r` | `0x7f1204ae` | `%1$d shortcuts and %2$d notifications for %3$s` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `空格键` | `a8` | `0x7f120022` | `space` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/b$m.smali` |
| `搜索…` | `aa` | `0x7f120025` | `Search…` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `图标包` | `aa3` | `0x7f120573` | `icon pack` | `archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/b$m.smali`<br>`archived/decoded/smali_classes3/def/aup$r.smali`<br>`archived/decoded/smali_classes3/def/bex$j.smali` |
| `更改设置` | `aak` | `0x7f120585` | `Change settings` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `需要获取通知使用权` | `aao` | `0x7f120589` | `Notification access needed` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `清除查询` | `ab` | `0x7f120026` | `Clear query` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `卸载` | `ab_` | `0x7f12059f` | `Uninstall` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `这是系统应用，无法卸载。` | `aba` | `0x7f1205a0` | `"This is a system app and can't be uninstalled."` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `搜索查询` | `ac` | `0x7f120027` | `Search query` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `搜索` | `ad` | `0x7f120028` | `Search` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `壁纸` | `adg` | `0x7f1205ef` | `Wallpapers` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `提交查询` | `ae` | `0x7f120029` | `Submit query` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `宽 %1$d，高 %2$d` | `ael` | `0x7f120619` | `%1$d wide by %2$d high` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `微件` | `aem` | `0x7f12061a` | `Widgets` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `微件尺寸已调整为：宽度 %1$s，高度 %2$s` | `aeo` | `0x7f12061c` | `Widget resized to width %1$s height %2$s` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `%1$s微件` | `aep` | `0x7f12061d` | `%1$s widgets` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `主屏幕新页面` | `aex` | `0x7f120625` | `New home screen page` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `语音搜索` | `af` | `0x7f12002a` | `Voice search` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `主屏幕：第%1$d屏，共%2$d屏` | `af0` | `0x7f120628` | `Home screen %1$d of %2$d` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `分享方式` | `ag` | `0x7f12002b` | `Share with` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `使用%s分享` | `ah` | `0x7f12002c` | `Share with %s` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `收起` | `ai` | `0x7f12002d` | `Collapse` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `月` | `b` | `0x7f120001` | `M` | `archived/decoded/smali_classes2/com/mimikko/schedule/c$m.smali`<br>`archived/decoded/smali_classes2/com/mimikko/user/b$q.smali`<br>`archived/decoded/smali_classes3/def/aup$r.smali`<br>`archived/decoded/smali_classes3/def/awf$m.smali` |
| `概览` | `b6` | `0x7f120045` | `Overview` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `添加到主屏幕` | `bb` | `0x7f12004b` | `Add to Home screen` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `减小高度` | `bc` | `0x7f12004c` | `Decrease height` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `减小宽度` | `bd` | `0x7f12004d` | `Decrease width` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `快捷方式` | `be` | `0x7f12004e` | `Shortcuts` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `关闭` | `bf` | `0x7f12004f` | `Dismiss` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `增加高度` | `bg` | `0x7f120050` | `Increase height` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `增加宽度` | `bh` | `0x7f120051` | `Increase width` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `移动项目` | `bi` | `0x7f120052` | `Move item` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `将项目移至此处` | `bj` | `0x7f120053` | `Move item here` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `将屏幕向左移动` | `bk` | `0x7f120054` | `Move screen to left` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `将屏幕向右移动` | `bl` | `0x7f120055` | `Move screen to right` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `移至主屏幕` | `bm` | `0x7f120056` | `Move to Home screen` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `调整大小` | `bn` | `0x7f120057` | `Resize` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `应用不可用` | `bo` | `0x7f120058` | `"App isn't available"` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `未安装该应用。` | `bp` | `0x7f120059` | `"App isn't installed."` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/desktopresolver/d$e.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/b$m.smali` |
| `触摸并按住即可手动放置` | `br` | `0x7f12005b` | `Touch &amp; hold to place manually` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `添加到“%1$s”文件夹` | `bt` | `0x7f12005d` | `Add to folder: %1$s` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `添加到“%1$s”所在文件夹` | `bu` | `0x7f12005e` | `Add to folder with %1$s` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `项目已添加到文件夹` | `bv` | `0x7f12005f` | `Item added to folder` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `年` | `c` | `0x7f120002` | `Y` | `archived/decoded/smali_classes2/com/mimikko/schedule/c$m.smali`<br>`archived/decoded/smali_classes2/com/mimikko/user/b$q.smali`<br>`archived/decoded/smali_classes3/def/aup$r.smali`<br>`archived/decoded/smali_classes3/def/awf$m.smali` |
| `应用列表` | `cn` | `0x7f12007c` | `Apps list` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `主屏幕` | `co` | `0x7f12007d` | `Home` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `正在加载应用…` | `cp` | `0x7f12007e` | `Loading apps…` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `未找到与“%1$s”相符的应用` | `cq` | `0x7f12007f` | `No apps found matching "%1$s"` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `搜索应用` | `cr` | `0x7f120080` | `Search apps` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `搜索更多应用` | `cs` | `0x7f120081` | `Search for more apps` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `当前的显示设置不允许旋转设备` | `cu` | `0x7f120083` | `"Current Display setting doesn't permit rotation"` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `手机旋转时` | `cv` | `0x7f120084` | `When phone is rotated` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `允许旋转主屏幕` | `cw` | `0x7f120085` | `Allow Home screen rotation` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `移除` | `d` | `0x7f120003` | `Remove` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `正在下载%1$s，已完成 %2$s` | `d_` | `0x7f120093` | `%1$s downloading, %2$s complete` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `应用信息` | `do` | `0x7f1200a2` | `App info` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `兽耳桌面2.7.6` | `dq` | `0x7f1200a4` | `Launcher Info Assistant` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/desktopresolver/d$e.smali` |
| `未安装此图标对应的应用。您可以移除此图标，也可以尝试搜索相应的应用并手动安装。` | `e` | `0x7f120004` | `"The app for this icon isn't installed. You can remove it, or search for the app and install it manually."` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `%1$s正在等待安装` | `e7` | `0x7f1200b5` | `%1$s waiting to install` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `适用于新应用` | `e9` | `0x7f1200b7` | `For new apps` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `将图标添加到主屏幕` | `e_` | `0x7f1200b8` | `Add icon to Home screen` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `未安装此应用` | `f` | `0x7f120005` | `This app is not installed` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `搜索` | `g` | `0x7f120006` | `Search` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `转到主屏幕` | `h` | `0x7f120007` | `Navigate home` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `创建“%1$s”文件夹` | `h0` | `0x7f12011d` | `Create folder with: %1$s` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `自定义操作` | `h1` | `0x7f12011e` | `Custom actions` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `第%1$d页，共%2$d页` | `hn` | `0x7f120135` | `Page %1$d of %2$d` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `转到上一层级` | `i` | `0x7f120008` | `Navigate up` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `已停用%1$s` | `ia` | `0x7f12014d` | `Disabled %1$s` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `更多选项` | `j` | `0x7f120009` | `More options` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `完成` | `k` | `0x7f12000a` | `Done` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `文件夹已关闭` | `kn` | `0x7f1201a4` | `Folder closed` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `文件夹已创建` | `ko` | `0x7f1201a5` | `Folder created` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `未命名文件夹` | `kp` | `0x7f1201a6` | `Unnamed Folder` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `文件夹：%1$s` | `kr` | `0x7f1201a8` | `Folder: %1$s` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `文件夹已打开，大小为%1$d×%2$d` | `ks` | `0x7f1201a9` | `Folder opened, %1$d by %2$d` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `已将文件夹重命名为“%1$s”` | `kt` | `0x7f1201aa` | `Folder renamed to %1$s` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `点按可关闭文件夹` | `ku` | `0x7f1201ab` | `Tap to close folder` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `点按可保存新名称` | `kv` | `0x7f1201ac` | `Tap to save rename` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `查看全部` | `l` | `0x7f12000b` | `See all` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `加载微件时出现问题` | `l0` | `0x7f1201b1` | `Problem loading widget` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `设置` | `l1` | `0x7f1201b2` | `Setup` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `选择应用` | `m` | `0x7f12000c` | `Choose an app` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `关闭` | `n` | `0x7f12000d` | `OFF` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `开启` | `o` | `0x7f12000e` | `ON` | `archived/decoded/smali/com/mimikko/common/c$m.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/analytics/d$j.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/city_picker/b$l.smali`<br>`archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/d$m.smali` |
| `主屏幕` | `o8` | `0x7f120228` | `Home screen` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `收藏栏已满` | `oa` | `0x7f12022b` | `No more room in the Favorites tray` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `关闭` | `od` | `0x7f12022e` | `Off` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `开启` | `oe` | `0x7f12022f` | `On` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `通知圆点` | `of` | `0x7f120230` | `Notification dots` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `圆形` | `om` | `0x7f120236` | `Circle` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `更改图标形状` | `on` | `0x7f120237` | `Change icon shape` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `正在应用图标形状更改` | `oo` | `0x7f120238` | `Applying icon shape changes` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `方形` | `op` | `0x7f120239` | `Square` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `方圆形` | `oq` | `0x7f12023a` | `Squircle` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `使用系统默认设置` | `os` | `0x7f12023b` | `Use system default` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `泪珠形` | `ot` | `0x7f12023c` | `Teardrop` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `已将项目添加到主屏幕` | `pb` | `0x7f12024f` | `Item added to home screen` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `已移动项目` | `pc` | `0x7f120250` | `Item moved` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `项目已移除` | `pf` | `0x7f120253` | `Item removed` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `请稍等…` | `q8` | `0x7f120270` | `Please wait…` | `archived/decoded/smali_classes2/com/mimikko/user/b$q.smali`<br>`archived/decoded/smali_classes3/def/aup$r.smali`<br>`archived/decoded/smali_classes3/def/bbg$n.smali`<br>`archived/decoded/smali_classes3/def/bmh$p.smali` |
| `点按两次并按住微件即可选择微件，您也可以使用自定义操作。` | `qt` | `0x7f120285` | `Double-tap &amp; hold to pick up a widget or use custom actions.` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `触摸并按住微件即可选择。` | `qu` | `0x7f120286` | `Touch &amp; hold to pick up a widget.` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `移至第 %1$s 行第 %2$s 列` | `sw` | `0x7f1202d2` | `Move to row %1$s column %2$s` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `移至收藏夹第 %1$s 个位置` | `sx` | `0x7f1202d3` | `Move to favorites position %1$s` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `移至第 %1$s 个位置` | `sy` | `0x7f1202d4` | `Move to position %1$s` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `已被您的管理员停用` | `t6` | `0x7f1202dc` | `Disabled by your admin` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `要显示通知圆点，请开启%1$s的应用通知功能` | `to` | `0x7f1202ef` | `To show Notification Dots, turn on app notifications for %1$s` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `不允许使用“%1$s”拨打电话` | `tr` | `0x7f1202f2` | `%1$s is not allowed to make phone calls` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `已关闭通知` | `w1` | `0x7f120346` | `Notification dismissed` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `通知` | `w2` | `0x7f120347` | `Notifications` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `此主屏幕上已没有空间。` | `wj` | `0x7f120359` | `No more room on this Home screen.` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `未知` | `wk` | `0x7f12035a` | `Unknown` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `允许应用自行添加快捷方式。` | `wu` | `0x7f120364` | `Allows an app to add shortcuts without user intervention.` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `允许应用读取主屏幕中的设置和快捷方式。` | `wv` | `0x7f120365` | `Allows the app to read the settings and shortcuts in Home.` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `允许应用更改主屏幕中的设置和快捷方式。` | `ww` | `0x7f120366` | `Allows the app to change the settings and shortcuts in Home.` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `安装快捷方式` | `wx` | `0x7f120367` | `install shortcuts` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `读取主屏幕设置和快捷方式` | `wy` | `0x7f120368` | `read Home settings and shortcuts` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `写入主屏幕设置和快捷方式` | `wz` | `0x7f120369` | `write Home settings and shortcuts` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `自动添加` | `x4` | `0x7f12036e` | `Add automatically` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `点击加载更多` | `xh` | `0x7f12037c` | `Click to load more` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `暂时没有数据` | `xi` | `0x7f12037d` | `There is no data` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `加载出错啦，请稍后重试` | `xj` | `0x7f12037e` | `Error, please try again` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `正在加载更多数据，请稍后` | `xk` | `0x7f12037f` | `Loading, please wait later` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `没有更多数据啦` | `xl` | `0x7f120380` | `No more data` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `移除` | `xq` | `0x7f120385` | `Remove` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `安全模式下不允许使用下载的此应用` | `y4` | `0x7f120393` | `Downloaded app disabled in Safe mode` | `archived/decoded/smali_classes3/def/aup$r.smali` |
| `安全模式下不允许使用微件` | `y5` | `0x7f120394` | `Widgets disabled in Safe mode` | `archived/decoded/smali_classes3/def/aup$r.smali` |

## Part B - endpoint fragments and preference keys by class

Scanned from `const-string` in `archived/decoded/*/{com/mimikko,def}/**/*.smali`.
Only keys containing an underscore and absolute paths / URL fragments are kept,
so the table stays readable; it is a locator, not an inventory.

### `com/mimikko/common/b`

- Smali: `archived/decoded/smali/com/mimikko/common/b.smali`
- Preference keys: `method_logout`, `get_request_vip_status_time`, `get_skin_info`, `save_skin_info`, `set_request_vip_status_time`, `set_vip_status`

### `com/mimikko/common/settings/a`

- Smali: `archived/decoded/smali/com/mimikko/common/settings/a.smali`
- Preference keys: `parcelable_value`

### `com/mimikko/common/utils/b`

- Smali: `archived/decoded/smali/com/mimikko/common/utils/b.smali`
- Preference keys: `go_which_page`

### `com/mimikko/common/utils/c`

- Smali: `archived/decoded/smali/com/mimikko/common/utils/c.smali`
- URL fragments: `/system/bin/sh`

### `com/mimikko/live2d/framework/d`

- Smali: `archived/decoded/smali/com/mimikko/live2d/framework/d.smali`
- Preference keys: `fade_in`, `fade_out`

### `com/mimikko/live2d/framework/j`

- Smali: `archived/decoded/smali/com/mimikko/live2d/framework/j.smali`
- Preference keys: `physics_hair`, `angle_v`

### `com/mimikko/live2d/framework/k`

- Smali: `archived/decoded/smali/com/mimikko/live2d/framework/k.smali`
- Preference keys: `parts_visible`

### `com/mimikko/mimikkoui/analytics/bugly/a`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/analytics/bugly/a.smali`
- Preference keys: `mimikko_sp`

### `com/mimikko/mimikkoui/city_picker/CityPickerActivity`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/city_picker/CityPickerActivity.smali`
- Preference keys: `picked_city`

### `com/mimikko/mimikkoui/eyeshield/EyeShieldProviderImpl`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/EyeShieldProviderImpl.smali`
- URL fragments: `/eys_shield/settings`

### `com/mimikko/mimikkoui/eyeshield/c`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/c.smali`
- Preference keys: `key_eye_shield_brightness`, `key_eye_shield_temp_mode`, `key_eye_shield_strength`

### `com/mimikko/mimikkoui/eyeshield/e`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/e.smali`
- Preference keys: `key_eye_shield_is_show`

### `com/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity.smali`
- URL fragments: `/store/shopcenter`

### `com/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity.smali`
- URL fragments: `/store/shopcenter`

### `com/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity.smali`
- URL fragments: `/checkin/record`, `/checkin/reSign`, `/share/main`
- Preference keys: `game_`, `bangumi_`, `signedcard_`, `share_media`, `error_msg`

### `com/mimikko/mimikkoui/feature_checkin/function/sign/b`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/feature_checkin/function/sign/b.smali`
- URL fragments: `/user/saveLoginInfo`

### `com/mimikko/mimikkoui/feature_launcher_settings/service/HomeWifiService`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/service/HomeWifiService.smali`
- Preference keys: `home_wifi_ssid`

### `com/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService.smali`
- URL fragments: `/launcher/set_default_guide`
- Preference keys: `btn_dialog_confirm`, `btn_dialog_cancel`, `btn_dialog_other`, `not_check_def_launcher`, `set_def_launcher_time`

### `com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity.smali`
- URL fragments: `/launcher_settings/question`, `/user/feedback`, `/launcher_settings/help/list`

### `com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity.smali`
- URL fragments: `/launcher_settings/question`

### `com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity.smali`
- URL fragments: `/launcher_settings/homewifi`
- Preference keys: `key_permission_location`

### `com/mimikko/mimikkoui/feature_launcher_settings/utils/DevelopAppLife`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/utils/DevelopAppLife.smali`
- Preference keys: `settings_key_enable_left_drawer`, `settings_key_enable_game_btn`

### `com/mimikko/mimikkoui/feature_launcher_settings/utils/a`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/utils/a.smali`
- Preference keys: `setting_key_is_develop`, `settings_key_web_shop_url`, `settings_key_shop_detail_url`, `settings_key_news_detail_url`, `settings_key_amway_detail_url`, `settings_key_game_url`

### `com/mimikko/mimikkoui/feature_launcher_settings/utils/b`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/utils/b.smali`
- Preference keys: `settings_key_dock_bar`, `changed_hotseat_drawable`

### `com/mimikko/mimikkoui/feature_store/ui/WebShopActivity`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/feature_store/ui/WebShopActivity.smali`
- Preference keys: `pay_result`, `error_msg`, `extra_msg`

### `com/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a.smali`
- URL fragments: `/store/commodityRecommendation`

### `com/mimikko/mimikkoui/fetaure_note/b`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/fetaure_note/b.smali`
- Preference keys: `fragment_note_list`

### `com/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment.smali`
- URL fragments: `/store/shopcenter`, `/user/verify`

### `com/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity.smali`
- Preference keys: `media_projection`

### `com/mimikko/mimikkoui/float_ball/funs/screen_shoot/b`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/float_ball/funs/screen_shoot/b.smali`
- Preference keys: `media_projection`, `yyyy_MM_dd_hh_mm_ss`

### `com/mimikko/mimikkoui/float_ball/g`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/float_ball/g.smali`
- Preference keys: `key_float_ball_last_location`, `key_float_ball_tint_color`, `key_float_ball_is_show`, `key_float_ball_type`

### `com/mimikko/mimikkoui/information_feature/d`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/information_feature/d.smali`
- URL fragments: `/share/main`

### `com/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity.smali`
- Preference keys: `key_amwayid`

### `com/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$c`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$c.smali`
- URL fragments: `/information/dailyAmwayList`

### `com/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$c`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$c.smali`
- URL fragments: `/information/dailyAmwayDetail`
- Preference keys: `key_amwayid`

### `com/mimikko/mimikkoui/information_feature/function/dailyshare/b`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/information_feature/function/dailyshare/b.smali`
- URL fragments: `/information/dailyShare`

### `com/mimikko/mimikkoui/information_feature/function/news/NewsActivity$b`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/information_feature/function/news/NewsActivity$b.smali`
- URL fragments: `/information/search`

### `com/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity.smali`
- Preference keys: `key_newsid`

### `com/mimikko/mimikkoui/information_feature/function/news/a`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/information_feature/function/news/a.smali`
- Preference keys: `news_type_json`

### `com/mimikko/mimikkoui/information_feature/function/news/b`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/information_feature/function/news/b.smali`
- Preference keys: `arg_news_type`

### `com/mimikko/mimikkoui/information_feature/function/news/b$a`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/information_feature/function/news/b$a.smali`
- Preference keys: `arg_news_type`

### `com/mimikko/mimikkoui/information_feature/function/news/b$b`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/information_feature/function/news/b$b.smali`
- URL fragments: `/information/detail`
- Preference keys: `key_newsid`

### `com/mimikko/mimikkoui/information_feature/function/news/c$c`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/information_feature/function/news/c$c.smali`
- URL fragments: `/information/detail`
- Preference keys: `key_newsid`

### `com/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity.smali`
- URL fragments: `/information/detail`
- Preference keys: `key_newsid`

### `com/mimikko/mimikkoui/information_feature/widgets/a`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/information_feature/widgets/a.smali`
- URL fragments: `/information/dailyAmwayDetail`, `/share/main`
- Preference keys: `suggestion_current_day`, `current_day_flip_card_state_key`, `current_day_front_picture_key`, `lastest_publish_time_key`, `key_amwayid`

### `com/mimikko/mimikkoui/launcher3/Launcher3AppLife`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/Launcher3AppLife.smali`
- Preference keys: `mimikko_sp`

### `com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.smali`
- Preference keys: `home_has_focus`

### `com/mimikko/mimikkoui/launcher3/customization/allapps/e`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/allapps/e.smali`
- Preference keys: `settings_key_applist_per_col`, `settings_key_applist_blur_radius`, `settings_key_applist_background_color`, `settings_key_applist_icon_text_color`, `settings_key_applist_row_per_page`, `settings_key_applist_icon_text_size`

### `com/mimikko/mimikkoui/launcher3/customization/apphider/a`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/apphider/a.smali`
- URL fragments: `/apphider/main`

### `com/mimikko/mimikkoui/launcher3/customization/c`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/launcher3/customization/c.smali`
- URL fragments: `/apphider/main`, `/launcher_init/guide`, `/launcher_init/new_features`
- Preference keys: `key_open_notification`, `key_inited`

### `com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer.smali`
- URL fragments: `/launcher_settings/quick_menu_setting`

### `com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f.smali`
- Preference keys: `key_quick_menu`

### `com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer.smali`
- URL fragments: `/launcher_settings/quick_menu_setting`

### `com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b.smali`
- Preference keys: `settings_key_new_quick_menu_velocity`

### `com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e.smali`
- Preference keys: `key_shortcut_menu`, `today_bangumi`, `key_shortcut_tip`, `settings_key_quick_menu_show_label`

### `com/mimikko/mimikkoui/launcher3/customization/model/a`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/model/a.smali`
- Preference keys: `app_hide`, `is_hide`

### `com/mimikko/mimikkoui/launcher3/customization/model/a$a`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/model/a$a.smali`
- Preference keys: `app_hide`

### `com/mimikko/mimikkoui/launcher3/customization/model/b`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/model/b.smali`
- Preference keys: `generate_new_screen_id`

### `com/mimikko/mimikkoui/launcher3/customization/model/f`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/model/f.smali`
- Preference keys: `create_empty_db`, `load_default_favorites`, `delete_empty_folders`, `remove_ghost_widgets`, `key_servant_page_has_created`, `get_empty_db_flag`

### `com/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar.smali`
- URL fragments: `/launcher_settings/help/main`

### `com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.smali`
- Preference keys: `generate_new_screen_id`

### `com/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity.smali`
- Preference keys: `which_tab`

### `com/mimikko/mimikkoui/launcher_info_assistant/bangumi/a`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher_info_assistant/bangumi/a.smali`
- URL fragments: `/share/main`
- Preference keys: `key_bgm_local_followed_ids`, `mybangumi_`, `bangumi_`, `key_bgm_search_history`

### `com/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a.smali`
- URL fragments: `/schedule/edit`
- Preference keys: `tab_model`

### `com/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b.smali`
- URL fragments: `/bangumi/search`
- Preference keys: `bangumi_`

### `com/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d.smali`
- Preference keys: `mybangumi_`

### `com/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e.smali`
- Preference keys: `tab_model`

### `com/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider.smali`
- URL fragments: `/information/newscenter`, `/wallpaper/main`, `/bangumi/main`, `/schedule/alltasks`, `/information/games`

### `com/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a.smali`
- URL fragments: `/serviceCard/edit`

### `com/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b.smali`
- Preference keys: `sp_key_service_cards`

### `com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.smali`
- URL fragments: `/user/center`, `/user/skin/seleted`, `/launcher_settings/main`, `/user/saveLoginInfo`, `/checkin/sign`, `/store/shopcenter`
- Preference keys: `which_tab`

### `com/mimikko/mimikkoui/note/ui/edit/NoteEditFragment`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/note/ui/edit/NoteEditFragment.smali`
- Preference keys: `key_note_id`, `key_note_parent_id`

### `com/mimikko/mimikkoui/note/ui/pswd/InputPswdView`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/note/ui/pswd/InputPswdView.smali`
- Preference keys: `input_method`

### `com/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment.smali`
- Preference keys: `key_note_id`, `key_note_parent_id`

### `com/mimikko/mimikkoui/photo_process/album/statusview/StatusView`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/album/statusview/StatusView.smali`
- Preference keys: `status_bar_height`

### `com/mimikko/mimikkoui/photo_process/album/statusview/a`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/album/statusview/a.smali`
- Preference keys: `status_bar_height`

### `com/mimikko/mimikkoui/schedule_library/enums/ScheduleType`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/schedule_library/enums/ScheduleType.smali`
- Preference keys: `good_morning`, `good_evening`, `school_go`, `work_go`, `birthday_friend`, `ban_update`

### `com/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils.smali`
- Preference keys: `extra_schedule_id`, `extra_doc`

### `com/mimikko/mimikkoui/servant_library/utils/b`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/servant_library/utils/b.smali`
- Preference keys: `key_servant_pkg_version`, `mimikko_servant_sp`, `mimikko_sp`, `key_servant_id`, `key_servant_has_nml`

### `com/mimikko/mimikkoui/servant_library/utils/c`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/servant_library/utils/c.smali`
- Preference keys: `get_view_matrix`, `save_view_matrix`, `sp_get_boolean`, `has_servant`, `generate_view_id`, `servant_id`

### `com/mimikko/mimikkoui/servant_library/utils/d`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/servant_library/utils/d.smali`
- Preference keys: `key_career`, `key_servant_random_notice_flag`, `key_birthday`, `random_work`, `random_homework`, `random_ask`

### `com/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1.smali`
- Preference keys: `share_media`, `error_msg`

### `com/mimikko/mimikkoui/task/TaskType`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/task/TaskType.smali`
- URL fragments: `/user/my_award`

### `com/mimikko/mimikkoui/task/g`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/task/g.smali`
- Preference keys: `method_update_task_event`, `method_update_task_event_step`, `method_find_task_event`, `method_remove_task_event`

### `com/mimikko/mimikkoui/task/h`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/task/h.smali`
- Preference keys: `mimikko_sp`, `guide_task_shown_`

### `com/mimikko/mimikkoui/weather_widget_feature/WeatherWidgetAppLife`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/weather_widget_feature/WeatherWidgetAppLife.smali`
- Preference keys: `db_version_weather_plugin`

### `com/mimikko/mimikkoui/weather_widget_feature/plugins/base/c`

- Smali: `archived/decoded/smali/com/mimikko/mimikkoui/weather_widget_feature/plugins/base/c.smali`
- Preference keys: `cw_multi_`

### `com/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider`

- Smali: `archived/decoded/smali_classes2/com/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider.smali`
- Preference keys: `picked_city`

### `com/mimikko/schedule/activity/AlarmScreenActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/schedule/activity/AlarmScreenActivity.smali`
- Preference keys: `extra_schedule_id`, `extra_alarm_bundle`

### `com/mimikko/schedule/activity/ScheduleActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/schedule/activity/ScheduleActivity.smali`
- URL fragments: `/schedule/newtask`
- Preference keys: `has_showed_hot_area`

### `com/mimikko/schedule/activity/ScheduleAllTasksActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/schedule/activity/ScheduleAllTasksActivity.smali`
- URL fragments: `/schedule/main`, `/schedule/newtask`

### `com/mimikko/schedule/activity/ScheduleEditActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/schedule/activity/ScheduleEditActivity.smali`
- Preference keys: `defaute_selected_audio_file`

### `com/mimikko/schedule/activity/ScheduleNewTaskActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/schedule/activity/ScheduleNewTaskActivity.smali`
- URL fragments: `/schedule/edit`

### `com/mimikko/schedule/adapters/ScheduleListAdapter`

- Smali: `archived/decoded/smali_classes2/com/mimikko/schedule/adapters/ScheduleListAdapter.smali`
- URL fragments: `/schedule/edit`

### `com/mimikko/schedule/receivers/AlarmReceiver`

- Smali: `archived/decoded/smali_classes2/com/mimikko/schedule/receivers/AlarmReceiver.smali`
- Preference keys: `extra_alarm_bundle`, `delay_schedule_id`, `delay_schedule_doc`, `extra_schedule_id`, `extra_doc`

### `com/mimikko/schedule/utils/audiopicker/AudioPickActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/schedule/utils/audiopicker/AudioPickActivity.smali`
- Preference keys: `defaute_selected_audio_file`

### `com/mimikko/schedule/utils/audiopicker/a`

- Smali: `archived/decoded/smali_classes2/com/mimikko/schedule/utils/audiopicker/a.smali`
- Preference keys: `date_added`

### `com/mimikko/schedule/utils/audiopicker/g`

- Smali: `archived/decoded/smali_classes2/com/mimikko/schedule/utils/audiopicker/g.smali`
- Preference keys: `date_added`

### `com/mimikko/servant/activity/SDCardPermissionActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/activity/SDCardPermissionActivity.smali`
- Preference keys: `key_permission_sdcard`

### `com/mimikko/servant/function/appearance/b`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/function/appearance/b.smali`
- Preference keys: `args_key_appearance_list`, `args_key_appearance_`

### `com/mimikko/servant/function/appearance/b$1`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/function/appearance/b$1.smali`
- Preference keys: `servant_appearance`

### `com/mimikko/servant/function/appearance/b$a`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/function/appearance/b$a.smali`
- Preference keys: `servant_appearance`

### `com/mimikko/servant/function/debug/ServantDebugActivity`

- Smali: `archived/decoded/smali/com/mimikko/servant/function/debug/ServantDebugActivity.smali`
- URL fragments: `/servant/my`
- Preference keys: `tag_for_test`

### `com/mimikko/servant/function/debug/b`

- Smali: `archived/decoded/smali/com/mimikko/servant/function/debug/b.smali`
- URL fragments: `/servant/debug`

### `com/mimikko/servant/function/myservant/MyServantActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/function/myservant/MyServantActivity.smali`
- URL fragments: `/servant/choose`, `/servant/settings`, `/store/shopcenter`
- Preference keys: `key_servant_pkg_version`

### `com/mimikko/servant/function/myservant/b`

- Smali: `archived/decoded/smali/com/mimikko/servant/function/myservant/b.smali`
- Preference keys: `args_key_appearance_list`, `args_key_appearance_`

### `com/mimikko/servant/function/servant/ServantPageActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/function/servant/ServantPageActivity.smali`
- URL fragments: `/bangumi/main`, `/servant/my`, `/schedule/alltasks`

### `com/mimikko/servant/function/setting/MyServantSettingActivity$a`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/function/setting/MyServantSettingActivity$a.smali`
- URL fragments: `/servant/setting/random_notice`
- Preference keys: `key_servant_mute`, `key_servant_dressup_notice`, `key_servant_gravity_notice`, `key_servant_mutual_notice`, `key_servant_battery_notice`, `key_servant_network_notice`

### `com/mimikko/servant/provider/ServantProvider`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/provider/ServantProvider.smali`
- Preference keys: `save_view_matrix`, `get_view_matrix`, `generate_view_id`, `sp_get_string`, `sp_get_boolean`, `has_servant`

### `com/mimikko/servant/receivers/NetworkReceiver`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/receivers/NetworkReceiver.smali`
- Preference keys: `home_wifi_last_time`, `home_wifi_ssid`

### `com/mimikko/servant/receivers/NetworkReceiver$a`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/receivers/NetworkReceiver$a.smali`
- Preference keys: `go_home`, `wifi_yes`, `network_yes`, `network_no`, `wifi_no`

### `com/mimikko/servant/receivers/ServantFileReceiver`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/receivers/ServantFileReceiver.smali`
- Preference keys: `tag_for_test`, `servant_appearance`

### `com/mimikko/servant/service/ServantControllerService`

- Smali: `archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali`
- Preference keys: `sleep_idle`, `order_src`, `action_servant_order`, `action_debug_mode`, `idle_delay`, `reset_pos`

### `com/mimikko/servant/service/filesystem/FileManagerService`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/service/filesystem/FileManagerService.smali`
- Preference keys: `file_system`, `play_and_pause`, `command_cancel_notification`, `extra_file_notification_id`, `delete_file`

### `com/mimikko/servant/utils/ResumeUtils`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/utils/ResumeUtils.smali`
- Preference keys: `key_pause_time`, `key_resume_time`, `key_servant_mute`, `key_servant_random_notice`, `resume_short`, `resume_long`

### `com/mimikko/servant/utils/d`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/utils/d.smali`
- Preference keys: `action_category`, `action_debug_mode`, `action_servant_order`

### `com/mimikko/servant/utils/f`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/utils/f.smali`
- Preference keys: `key_servant_mute`, `key_servant_silent`, `key_servant_notice`, `key_servant_system_silent`, `key_servant_system_notice`, `key_servant_random_silent`

### `com/mimikko/servant/utils/g`

- Smali: `archived/decoded/smali_classes2/com/mimikko/servant/utils/g.smali`
- Preference keys: `key_servant_appearance_id`, `idle_delay`, `order_src`, `reset_pos`, `key_name_skin_hash`

### `com/mimikko/user/UserAppLife`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/UserAppLife.smali`
- URL fragments: `/user/center`
- Preference keys: `which_tab`

### `com/mimikko/user/function/award/MyAwardActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/award/MyAwardActivity.smali`
- URL fragments: `/user/center`
- Preference keys: `which_tab`

### `com/mimikko/user/function/changepsw/ChangePasswordActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/changepsw/ChangePasswordActivity.smali`
- URL fragments: `/user/findpassword/email`, `/user/findpassword/phone`

### `com/mimikko/user/function/feedback/PhotoBrowserActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/feedback/PhotoBrowserActivity.smali`
- Preference keys: `photo_url`

### `com/mimikko/user/function/feedback/detail/FeedbackDetailActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/feedback/detail/FeedbackDetailActivity.smali`
- URL fragments: `/user/feedback_relenish`
- Preference keys: `feebback_issue_id`

### `com/mimikko/user/function/feedback/detail/FeedbackDetailActivity$$ARouter$$Autowired`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/feedback/detail/FeedbackDetailActivity$$ARouter$$Autowired.smali`
- Preference keys: `feebback_issue_id`, `feebback_issue_state`

### `com/mimikko/user/function/feedback/detail/FeedbackDetailActivity$a`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/feedback/detail/FeedbackDetailActivity$a.smali`
- Preference keys: `photo_url`

### `com/mimikko/user/function/feedback/edit/FeedbackActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/feedback/edit/FeedbackActivity.smali`
- URL fragments: `/user/feedback_list`

### `com/mimikko/user/function/feedback/edit/d`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/feedback/edit/d.smali`
- Preference keys: `key_feedback_temp_data`, `key_feedback_temp_data_list`

### `com/mimikko/user/function/feedback/list/FeedbackListActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/feedback/list/FeedbackListActivity.smali`
- URL fragments: `/user/feedback_detail`
- Preference keys: `feebback_issue_id`, `feebback_issue_state`

### `com/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity$$ARouter$$Autowired`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity$$ARouter$$Autowired.smali`
- Preference keys: `feebback_issue_id`

### `com/mimikko/user/function/findpsw/FindPasswordByEmailActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/findpsw/FindPasswordByEmailActivity.smali`
- URL fragments: `/user/findpassword/phone`

### `com/mimikko/user/function/findpsw/FindPasswordByPhoneActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/findpsw/FindPasswordByPhoneActivity.smali`
- URL fragments: `/user/findpassword/email`

### `com/mimikko/user/function/login/LoginActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/login/LoginActivity.smali`
- URL fragments: `/user/bind/oauth`, `/user/register`, `/user/findpassword/phone`

### `com/mimikko/user/function/login/b`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/login/b.smali`
- Preference keys: `key_logintype`

### `com/mimikko/user/function/login/b$4`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/login/b$4.smali`
- Preference keys: `access_token`

### `com/mimikko/user/function/login/c`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/login/c.smali`
- Preference keys: `input_method`

### `com/mimikko/user/function/main/UserCenterActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/main/UserCenterActivity.smali`
- Preference keys: `which_tab`

### `com/mimikko/user/function/main/a`

- Smali: `archived/decoded/smali/com/mimikko/user/function/main/a.smali`
- URL fragments: `/user/info`, `/user/my_award`, `/user/securitycenter`, `/user/invitefriends`, `/user/skin/seleted`, `/user/feedback`
- Preference keys: `path_logout`

### `com/mimikko/user/function/main/c`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/main/c.smali`
- URL fragments: `/store/shopcenter`, `/user/vip_detail`, `/information/dailyAmwayList`, `/information/dailyAmwayDetail`
- Preference keys: `key_amwayid`

### `com/mimikko/user/function/safecenter/SecurityCenterActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/safecenter/SecurityCenterActivity.smali`
- URL fragments: `/user/changebind`, `/user/changepassword`, `/user/bind/email`, `/user/bind/phone`, `/user/findpassword/phone`, `/user/findpassword/email`

### `com/mimikko/user/function/safecenter/b`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/safecenter/b.smali`
- Preference keys: `key_logintype`

### `com/mimikko/user/function/safecenter/b$2`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/safecenter/b$2.smali`
- Preference keys: `access_token`

### `com/mimikko/user/function/skin/SelectedSkinActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/skin/SelectedSkinActivity.smali`
- URL fragments: `/user/skin/custom`, `/servant/sdcard`

### `com/mimikko/user/function/task/b`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/task/b.smali`
- URL fragments: `/user/my_award`

### `com/mimikko/user/function/task/c`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/task/c.smali`
- Preference keys: `args_task_tag_id`, `home_page`, `service_page`

### `com/mimikko/user/function/userinfo/UserInfoActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/userinfo/UserInfoActivity.smali`
- URL fragments: `/user/title`, `/servant/choose`
- Preference keys: `picked_city`

### `com/mimikko/user/function/vipdetail/VipDetailActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/function/vipdetail/VipDetailActivity.smali`
- URL fragments: `/store/shopcenter`

### `com/mimikko/user/provider/UserProvider`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/provider/UserProvider.smali`
- Preference keys: `get_record_sign_info`, `get_title_list`, `get_token`, `method_update_task_event`, `save_skin_info`, `get_user_name`

### `com/mimikko/user/theme/a`

- Smali: `archived/decoded/smali_classes2/com/mimikko/user/theme/a.smali`
- Preference keys: `key_theme_info`, `key_theme_version`

### `com/mimikko/wallpaper/activity/WallpaperCategoryActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperCategoryActivity.smali`
- URL fragments: `/wallpaper/collections`

### `com/mimikko/wallpaper/activity/WallpaperCollectionActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperCollectionActivity.smali`
- URL fragments: `/wallpaper/list`

### `com/mimikko/wallpaper/activity/WallpaperListActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperListActivity.smali`
- URL fragments: `/share/main`, `/wallpaper/picker`
- Preference keys: `data_list`

### `com/mimikko/wallpaper/activity/WallpaperMainActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperMainActivity.smali`
- URL fragments: `/wallpaper/setting`, `/wallpaper/search`, `/wallpaper/special`, `/wallpaper/collections`, `/wallpaper/categories`, `/wallpaper/list`

### `com/mimikko/wallpaper/activity/WallpaperPickerActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperPickerActivity.smali`
- URL fragments: `/share/main`
- Preference keys: `data_list`

### `com/mimikko/wallpaper/activity/WallpaperPickerActivity$2`

- Smali: `archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperPickerActivity$2.smali`
- URL fragments: `/share/main`

### `com/mimikko/wallpaper/activity/WallpaperSearchActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperSearchActivity.smali`
- URL fragments: `/wallpaper/searchresult`

### `com/mimikko/wallpaper/activity/WallpaperSearchResultActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperSearchResultActivity.smali`
- URL fragments: `/wallpaper/list`

### `com/mimikko/wallpaper/activity/WallpaperSpecialActivity`

- Smali: `archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperSpecialActivity.smali`
- URL fragments: `/wallpaper/list`

### `def/aav`

- Smali: `archived/decoded/smali_classes3/def/aav.smali`
- Original class name: `Version`
- URL fragments: `/version.txt`

### `def/abb`

- Smali: `archived/decoded/smali_classes3/def/abb.smali`
- Original class name: `Movie`
- Preference keys: `track_`

### `def/abc`

- Smali: `archived/decoded/smali_classes3/def/abc.smali`
- Original class name: `Mp4TrackImpl`
- URL fragments: `/moof/traf/subs`

### `def/aby`

- Smali: `archived/decoded/smali_classes3/def/aby.smali`
- Original class name: `SequenceParameterSetRbsp`
- Preference keys: `sps_video_parameter_set_id`, `sps_max_sub_layers_minus1`, `sps_temporal_id_nesting_flag`, `sps_seq_parameter_set_id`, `chroma_format_idc`, `pic_width_in_luma_samples`

### `def/abz`

- Smali: `archived/decoded/smali_classes3/def/abz.smali`
- Original class name: `VideoParameterSet`
- Preference keys: `vps_parameter_set_id`, `vps_reserved_three_2bits`, `vps_max_layers_minus1`, `vps_max_sub_layers_minus1`, `vps_temporal_id_nesting_flag`, `vps_reserved_0xffff_16bits`

### `def/acd`

- Smali: `archived/decoded/smali_classes3/def/acd.smali`
- Original class name: `AbstractTrackEncryptionBox`
- Preference keys: `getDefault_KID`, `setDefault_KID`

### `def/acg`

- Smali: `archived/decoded/smali_classes3/def/acg.smali`
- Original class name: `MLPSpecificBox`
- Preference keys: `getFormat_info`, `setFormat_info`, `format_info`, `getPeak_data_rate`, `setPeak_data_rate`, `peak_data_rate`

### `def/adz`

- Smali: `archived/decoded/smali_classes3/def/adz.smali`
- Original class name: `GenericMediaHeaderTextAtom`
- Preference keys: `getUnknown_1`, `setUnknown_1`, `unknown_1`, `getUnknown_6`, `setUnknown_6`, `unknown_6`

### `def/ane`

- Smali: `archived/decoded/smali_classes3/def/ane.smali`
- Original class name: `FileDownloadServiceSharedTransmit`
- Preference keys: `is_foreground`

### `def/apg`

- Smali: `archived/decoded/smali_classes3/def/apg.smali`
- Original class name: `GeoFenceManager`
- Preference keys: `doAddGeoFence_round`, `doAddGeoFence_polygon`, `doAddGeoFence_nearby`, `doAddGeoFence_Keyword`, `doAddGeoFence_district`

### `def/api`

- Smali: `archived/decoded/smali_classes3/def/api.smali`
- Original class name: `AnrLogProcessor`
- URL fragments: `/data/anr/traces.txt`

### `def/arc`

- Smali: `archived/decoded/smali_classes3/def/arc.smali`
- Original class name: `APS`
- Preference keys: `api_serverSDK_130905`

### `def/arl`

- Smali: `archived/decoded/smali_classes3/def/arl.smali`
- Original class name: `CgiManager`
- Preference keys: `phone_msim`

### `def/arm`

- Smali: `archived/decoded/smali_classes3/def/arm.smali`
- Original class name: `WifiManagerWrapper`
- Preference keys: `wifi_scan_always_enabled`

### `def/arv`

- Smali: `archived/decoded/smali_classes3/def/arv.smali`
- Original class name: `LocNetManager`
- Preference keys: `dns_faile_count_total`, `last_ip`

### `def/arz`

- Smali: `archived/decoded/smali_classes3/def/arz.smali`
- Original class name: `AuthUtil`
- Preference keys: `loadConfigData_offlineLoc`, `loadConfigData_OfflineDex`, `loadConfigData_callAMapSer`, `loadConfigData_callAMapPush`, `loadConfigData_openAMap`, `loadConfigData_sdkUpdate`

### `def/asc`

- Smali: `archived/decoded/smali_classes3/def/asc.smali`
- Original class name: `ReportUtil`
- Preference keys: `param_int_first`, `param_int_second`, `reportDex_triggerDownload`, `reportDex_dexLoadClass`, `param_string_first`, `reportDex_dexFunction`

### `def/asn`

- Smali: `archived/decoded/smali_classes3/def/asn.smali`
- Original class name: `GPSLocation`
- Preference keys: `force_xtra_injection`

### `def/asv`

- Smali: `archived/decoded/smali_classes3/def/asv.smali`
- Original class name: `DeviceInfo`
- URL fragments: `/.UTSystemConfig/Global/Alvin2.xml`

### `def/ath`

- Smali: `archived/decoded/smali_classes3/def/ath.smali`
- Original class name: `Keys`
- URL fragments: `/shop_v2/`, `/daily_amway_detail/html/dailyAmway.html`, `/news_detail/html/news.html`, `/shop_activity_detail/html/shopBanner.html`

### `def/atl`

- Smali: `archived/decoded/smali_classes3/def/atl.smali`
- Original class name: `LoginIntercetor`
- URL fragments: `/user/saveLoginInfo`

### `def/aud`

- Smali: `archived/decoded/smali_classes3/def/aud.smali`
- Original class name: `Live2dModel`
- Preference keys: `hit_areas`, `center_x`, `center_y`

### `def/auk`

- Smali: `archived/decoded/smali_classes3/def/auk.smali`
- Original class name: `ModelSettingJson`
- Preference keys: `hit_areas`, `init_param`, `init_parts_visible`, `fade_in`, `fade_out`

### `def/auw`

- Smali: `archived/decoded/smali_classes3/def/auw.smali`
- Original class name: `CompressorUtils`
- URL fragments: `/IMG_`
- Preference keys: `yyyyMMdd_HHmmss`

### `def/avh`

- Smali: `archived/decoded/smali_classes3/def/avh.smali`
- Original class name: `GuideViewBuilder`
- Preference keys: `layout_inflater`

### `def/avp`

- Smali: `archived/decoded/smali_classes3/def/avp.smali`
- Original class name: `PhoneOsMatchUtil`
- Preference keys: `yunos_`

### `def/avs`

- Smali: `archived/decoded/smali_classes3/def/avs.smali`
- Original class name: `SetDefDskModelManager`
- Preference keys: `sl_pop`

### `def/avv`

- Smali: `archived/decoded/smali_classes3/def/avv.smali`
- Original class name: `StartResolverUtil`
- Preference keys: `preferred_app_intent`, `preferred_app_intent_filter`, `preferred_app_label`, `preferred_app_package_name`, `launcher_market`

### `def/aws`

- Smali: `archived/decoded/smali_classes3/def/aws.smali`
- Original class name: `LauncherInitMaster`
- Preference keys: `key_launcher_name`, `key_career`, `key_birthday`, `key_inited`

### `def/axb`

- Smali: `archived/decoded/smali_classes3/def/axb.smali`
- Original class name: `HomeWifiPresenter`
- Preference keys: `location_providers_allowed`

### `def/axc`

- Smali: `archived/decoded/smali_classes3/def/axc.smali`
- Original class name: `SimpleDialog`
- Preference keys: `btn_dialog_confirm`, `btn_dialog_cancel`, `btn_dialog_other`

### `def/axd`

- Smali: `archived/decoded/smali_classes3/def/axd.smali`
- Original class name: `DesktopSettingFragment`
- Preference keys: `settings_key_desktop_grid_size_id`, `method_reload_launcher`, `settings_key_desktop_icon_size_scale`, `settings_key_desktop_icon_text_size_scale`

### `def/axe`

- Smali: `archived/decoded/smali_classes3/def/axe.smali`
- Original class name: `DevelopFragment`
- URL fragments: `/servants`, `/servant/debug`, `/launcher_settings/float_ball`
- Preference keys: `key_servant_local_infos`, `settings_key_enable_game_btn`, `settings_key_enable_left_drawer`, `settings_key_random_probability`, `settings_key_min_trigger_millis`

### `def/axg`

- Smali: `archived/decoded/smali_classes3/def/axg.smali`
- Original class name: `LauncherLabFragment`
- Preference keys: `settings_key_enable_lock_home_key`, `settings_key_enable_scroll_wallpaper`, `toggle_scroll_wallpaper`

### `def/axh`

- Smali: `archived/decoded/smali_classes3/def/axh.smali`
- Original class name: `LauncherSettingFragment`
- URL fragments: `/launcher_settings/desktop_setting`, `/launcher_settings/drawer`, `/launcher_settings/scroll_setting`, `/launcher_settings/float_ball`, `/launcher_settings/quick_menu_setting`, `/launcher_settings/backup_list`
- Preference keys: `settings_key_enable_lock_home_key`, `settings_key_never_show_launcher_default`

### `def/axj`

- Smali: `archived/decoded/smali_classes3/def/axj.smali`
- Original class name: `QuickMenuSettingFragment`
- Preference keys: `settings_key_new_quick_menu_velocity`, `settings_key_quick_menu_type`, `settings_key_quick_menu_show_label`

### `def/axk`

- Smali: `archived/decoded/smali_classes3/def/axk.smali`
- Original class name: `ScrollSettingFragment`
- Preference keys: `settings_key_effect_type`, `settings_key_servant_effect_enable`

### `def/axl`

- Smali: `archived/decoded/smali_classes3/def/axl.smali`
- Original class name: `BackupImpl`
- Preference keys: `db_version_`, `weather_plugin`, `database_temp`

### `def/axn`

- Smali: `archived/decoded/smali_classes3/def/axn.smali`
- Original class name: `MimikkoBackupManager`
- Preference keys: `weather_plugin`

### `def/axv`

- Smali: `archived/decoded/smali_classes3/def/axv.smali`
- Original class name: `ServantMuteProxy`
- Preference keys: `key_servant_mute`

### `def/ayf$1`

- Smali: `archived/decoded/smali_classes3/def/ayf$1.smali`
- Original class name: `MimikkoAllAppContainerPresenter$1`
- URL fragments: `/apphider/password`

### `def/ayg`

- Smali: `archived/decoded/smali/def/ayg.smali`
- Original class name: `MimikkoSearchBarPresenter`
- Preference keys: `input_method`

### `def/ayi`

- Smali: `archived/decoded/smali_classes3/def/ayi.smali`
- Original class name: `GestureLayer`
- Preference keys: `settings_key_quick_menu_type`

### `def/ayu`

- Smali: `archived/decoded/smali_classes3/def/ayu.smali`
- Original class name: `BottomPanelPresenter`
- URL fragments: `/apphider/password`, `/checkin/sign`, `/launcher_settings/main`, `/launcher_settings/help/main`

### `def/azi`

- Smali: `archived/decoded/smali/def/azi.smali`
- Original class name: `ServantViewProxy`
- Preference keys: `key_servant_enable`

### `def/azp`

- Smali: `archived/decoded/smali_classes3/def/azp.smali`
- Original class name: `QuickMenuTaskUtils`
- Preference keys: `settings_key_quick_menu_type`

### `def/bae`

- Smali: `archived/decoded/smali_classes3/def/bae.smali`
- Original class name: `TransitionEffectSwitcher`
- Preference keys: `settings_key_servant_effect_enable`, `settings_key_effect_type`

### `def/bat`

- Smali: `archived/decoded/smali_classes3/def/bat.smali`
- Original class name: `NoteDbManager`
- Preference keys: `note_initail_version`

### `def/bax`

- Smali: `archived/decoded/smali_classes3/def/bax.smali`
- Original class name: `MigrationHelper`
- Preference keys: `sqlite_temp_master`, `sqlite_master`

### `def/bay`

- Smali: `archived/decoded/smali_classes3/def/bay.smali`
- Original class name: `NoteUtils`
- Preference keys: `letter_id`, `sp_locked_pswd`, `sp_locked_user_id`, `key_note_id`, `key_note_parent_id`, `delete_memo_instr`

### `def/bck`

- Smali: `archived/decoded/smali_classes3/def/bck.smali`
- Original class name: `MediaReader`
- Preference keys: `bucket_id`, `bucket_display_name`, `mime_type`, `date_added`, `date_modified`

### `def/bcl`

- Smali: `archived/decoded/smali_classes3/def/bcl.smali`
- Original class name: `MimikkoMediaReader`
- Preference keys: `bucket_display_name`, `date_added`, `bucket_id`, `mime_type`, `date_modified`

### `def/bcv`

- Smali: `archived/decoded/smali_classes3/def/bcv.smali`
- Original class name: `AlbumUtils`
- Preference keys: `yyyyMMdd_HHmmssSSS`

### `def/bdy`

- Smali: `archived/decoded/smali_classes3/def/bdy.smali`
- Original class name: `FileUtils`
- Preference keys: `yyyyMMdd_HHmmSSS`

### `def/beo`

- Smali: `archived/decoded/smali_classes3/def/beo.smali`
- Original class name: `DailyAction`
- Preference keys: `sleep_idle`, `weather_sun`, `weather_cloudy`, `weather_rain`, `weather_snow`, `weather_haze`

### `def/bfc`

- Smali: `archived/decoded/smali_classes3/def/bfc.smali`
- Original class name: `ThemeUpdateManager`
- Preference keys: `sp_key_theme_type`, `sp_key_theme_name`, `sp_key_theme_package_name`, `sp_key_theme_file_path`, `sp_key_theme_version_code`, `sp_key_icon_strategy_version`

### `def/bfm`

- Smali: `archived/decoded/smali_classes3/def/bfm.smali`
- Original class name: `ThemeImpl`
- Preference keys: `sp_key_calendar_day_of_month`, `sp_key_calendar_pkgs`

### `def/bgx`

- Smali: `archived/decoded/smali_classes3/def/bgx.smali`
- Original class name: `InputMethodUtils`
- Preference keys: `input_method`

### `def/bhm`

- Smali: `archived/decoded/smali_classes3/def/bhm.smali`
- Original class name: `SystemBarUtils`
- Preference keys: `status_bar_height`, `config_showNavigationBar`, `navigation_bar_height`, `navigation_bar_height_landscape`, `navigation_bar_width`

### `def/bjo`

- Smali: `archived/decoded/smali_classes3/def/bjo.smali`
- Original class name: `PreferenceUtils`
- Preference keys: `mimikko_servant_sp`, `mimikko_sp`, `mimikko_user_sp`, `mimikko_launcher_setting_sp`, `mimikko_wallpaper`

### `def/bjv`

- Smali: `archived/decoded/smali_classes3/def/bjv.smali`
- Original class name: `UserHelper`
- Preference keys: `mimikko_user_sp`

### `def/bjw`

- Smali: `archived/decoded/smali_classes3/def/bjw.smali`
- Original class name: `UserResolver`
- Preference keys: `get_user_avatar`, `get_title_list`, `get_user_id`, `get_user_name`, `record_sign_time`, `get_record_sign_info`

### `def/bkc`

- Smali: `archived/decoded/smali_classes3/def/bkc.smali`
- Original class name: `StationBoardWeatherTimePlugin`
- URL fragments: `/store/shopcenter`

### `def/bki`

- Smali: `archived/decoded/smali/def/bki.smali`
- Original class name: `StationBoardWeatherTimePluginPresenter`
- Preference keys: `key_servant_mute`, `key_birthday`

### `def/bki$1`

- Smali: `archived/decoded/smali_classes3/def/bki$1.smali`
- Original class name: `StationBoardWeatherTimePluginPresenter$1`
- URL fragments: `/servant/my`

### `def/bkl`

- Smali: `archived/decoded/smali_classes3/def/bkl.smali`
- Original class name: `WeatherPluginDBHelper`
- Preference keys: `weather_plugin`

### `def/bkm`

- Smali: `archived/decoded/smali_classes3/def/bkm.smali`
- Original class name: `WeatherUtils`
- Preference keys: `mimikko_city_weather_sp`

### `def/bkp`

- Smali: `archived/decoded/smali_classes3/def/bkp.smali`
- Original class name: `NotificationUtils`
- Preference keys: `notification_channel`, `delay_schedule_id`, `delay_schedule_doc`

### `def/bkv`

- Smali: `archived/decoded/smali_classes3/def/bkv.smali`
- Original class name: `HistoryDataSource`
- Preference keys: `key_clear_history_day`

### `def/bkw`

- Smali: `archived/decoded/smali_classes3/def/bkw.smali`
- Original class name: `ServantLive2dHelper`
- Preference keys: `hit_areas`

### `def/bkx`

- Smali: `archived/decoded/smali_classes3/def/bkx.smali`
- Original class name: `ServantManager`
- Preference keys: `key_servant_gravity_notice`, `key_servant_locked`, `key_servant_touchable`, `key_servant_SHAKE`

### `def/bkz$1`

- Smali: `archived/decoded/smali_classes3/def/bkz$1.smali`
- Original class name: `ServantViewPresenter$1`
- Preference keys: `key_servant_appearance_id`, `key_servant_color_id`

### `def/bld`

- Smali: `archived/decoded/smali_classes3/def/bld.smali`
- Original class name: `NotificationHandler`
- Preference keys: `file_system`, `play_and_pause`

### `def/ble`

- Smali: `archived/decoded/smali_classes3/def/ble.smali`
- Original class name: `MediaService`
- Preference keys: `media_play`, `media_info`, `media_stop`

### `def/blz`

- Smali: `archived/decoded/smali_classes3/def/blz.smali`
- Original class name: `UserInfoMaster`
- Preference keys: `key_user_information`, `key_launcher_name`, `key_career`, `key_birthday`, `key_latest_login_accounts`

### `def/bma`

- Smali: `archived/decoded/smali/def/bma.smali`
- Original class name: `UserUtils`
- Preference keys: `key_user_id`, `key_local_id`, `local_unlock_user`, `key_local_avatar`, `user_key_request_vip_last_date`

### `def/bmb`

- Smali: `archived/decoded/smali_classes3/def/bmb.smali`
- Original class name: `VerifyUtils`
- Preference keys: `count_down_verify`

### `def/bmc`

- Smali: `archived/decoded/smali_classes3/def/bmc.smali`
- Original class name: `VipProfileUtils`
- Preference keys: `key_vip_privileges`

### `def/bmj`

- Smali: `archived/decoded/smali_classes3/def/bmj.smali`
- Original class name: `FlexboxUtils`
- URL fragments: `/wallpaper/searchresult`

### `def/bml`

- Smali: `archived/decoded/smali_classes3/def/bml.smali`
- Original class name: `UpdateSP`
- URL fragments: `/data/data/`, `/shared_prefs/`, `/shared_prefs`
- Preference keys: `mimikko_wallpaper_info`, `mimikko_wallpaper`, `weekly_`, `weekly_wallpaper_state`, `mimikko_wallpaper_search_history`, `search_history_`

### `def/bmo`

- Smali: `archived/decoded/smali_classes3/def/bmo.smali`
- Original class name: `WallpaperUtils`
- Preference keys: `weekly_`, `random_`, `search_history_`, `current_weekly_wallpaper`, `search_history_0`, `current_wallpaper_is_special`

### `def/bmu`

- Smali: `archived/decoded/smali_classes3/def/bmu.smali`
- Original class name: `HevcConfigurationBox`
- Preference keys: `getGeneral_level_idc`, `getMin_spatial_segmentation_idc`, `getGeneral_profile_space`, `isGeneral_tier_flag`, `getGeneral_profile_idc`, `getGeneral_profile_compatibility_flags`

### `def/bmw`

- Smali: `archived/decoded/smali_classes3/def/bmw.smali`
- Original class name: `PriotityRangeBox`
- Preference keys: `getMin_priorityId`, `setMin_priorityId`, `min_priorityId`, `getMax_priorityId`, `setMax_priorityId`, `max_priorityId`

### `def/bnc`

- Smali: `archived/decoded/smali_classes3/def/bnc.smali`
- Original class name: `TierInfoBox`
- Preference keys: `getProfile_compatibility`, `setProfile_compatibility`, `profile_compatibility`

### `def/bsh`

- Smali: `archived/decoded/smali_classes3/def/bsh.smali`
- Original class name: `Derby`
- Preference keys: `current_date`

### `def/bsm`

- Smali: `archived/decoded/smali_classes3/def/bsm.smali`
- Original class name: `Oracle`
- Preference keys: `current_date`

### `def/cey`

- Smali: `archived/decoded/smali_classes3/def/cey.smali`
- Original class name: `DeclareAnnotationImpl`
- Preference keys: `at_type`, `at_field`, `at_method`, `at_constructor`

### `def/clu`

- Smali: `archived/decoded/smali_classes3/def/clu.smali`
- Original class name: `SkinCompatDrawableManager`
- Preference keys: `appcompat_skip_skip`

### `def/el`

- Smali: `archived/decoded/smali_classes3/def/el.smali`
- Original class name: `MiuiCompatImpl`
- Preference keys: `extra_pkgname`

### `def/gb`

- Smali: `archived/decoded/smali_classes3/def/gb.smali`
- Original class name: `_ARouter`
- URL fragments: `/arouter/service/interceptor`, `/arouter/service/autowired`

### `def/gf`

- Smali: `archived/decoded/smali_classes3/def/gf.smali`
- Original class name: `ClassUtils`
- Preference keys: `code_cache`

### `def/hg`

- Smali: `archived/decoded/smali_classes3/def/hg.smali`
- Original class name: `ImportDataTask`
- Preference keys: `data_import_src_pkg`, `data_import_src_authority`, `get_empty_db_flag`, `clear_empty_db_flag`

### `def/hj`

- Smali: `archived/decoded/smali/def/hj.smali`
- Original class name: `RestoreDbTask`
- Preference keys: `restore_task_pending`, `dflt_value`

### `def/nc`

- Smali: `archived/decoded/smali/def/nc.smali`
- Original class name: `ExternalCacheDiskCacheFactory`
- Preference keys: `image_manager_disk_cache`

### `def/nd`

- Smali: `archived/decoded/smali/def/nd.smali`
- Original class name: `ExternalPreferredCacheDiskCacheFactory`
- Preference keys: `image_manager_disk_cache`

### `def/ne`

- Smali: `archived/decoded/smali/def/ne.smali`
- Original class name: `InternalCacheDiskCacheFactory`
- Preference keys: `image_manager_disk_cache`

### `def/nl`

- Smali: `archived/decoded/smali/def/nl.smali`
- Original class name: `RuntimeCompat`
- URL fragments: `/sys/devices/system/cpu/`

### `def/nq`

- Smali: `archived/decoded/smali/def/nq.smali`
- Original class name: `AssetUriLoader`
- Preference keys: `android_asset`

### `def/sq`

- Smali: `archived/decoded/smali/def/sq.smali`
- Original class name: `PropertyBoxParserImpl`
- URL fragments: `/isoparser-default.properties`

### `def/xw`

- Smali: `archived/decoded/smali/def/xw.smali`
- Original class name: `StorageUtils`
- URL fragments: `/data/data/`, `/cache/`

## Sources

- `archived/decoded/res/values-zh-rCN/strings.xml`, `values-zh/strings.xml`,
  `values-zh-rHK/strings.xml`, `values-zh-rTW/strings.xml` (Chinese UI text)
- `archived/decoded/res/values/strings.xml` (English defaults)
- `archived/decoded/res/values/public.xml` (string id per resource name)
- `archived/decoded/*/{com/mimikko,def}/**/*.smali` (`const-string` operands)
- `data/mappings/class-name-map.json` (recovered class names for `def/` classes)
- `<local>/historical/research/deobfuscation/02_关键词定位表.md` (the prior index this replaces)
