# HazelLearning

跟着 The Cherno 的 Hazel 系列从零写引擎的学习仓库。

## 目录结构

```
HazelLearning/              仓库根
├─ Hazel/                   引擎（DynamicLibrary，输出 Hazel.dll）
│  ├─ Hazel.vcxproj
│  ├─ Hazel.vcxproj.filters
│  └─ Hazel.vcxproj.user
├─ Sandbox/                 沙盒应用（Application，用来验证引擎）
│  ├─ Sandbox.vcxproj
│  ├─ Sandbox.vcxproj.filters
│  └─ Sandbox.vcxproj.user
├─ Hazel.slnx               解决方案，包含上面两个项目
├─ bin/                     构建产物（已 gitignore）
├─ bin-int/                 中间文件（已 gitignore）
├─ save.cmd / save.ps1      一键提交并推送
└─ .gitignore
```

两个项目共用同一套输出目录约定：

```
bin\<Configuration>-<Platform>\<ProjectName>\
bin-int\<Configuration>-<Platform>\<ProjectName>\
```

所以 `Hazel.dll` 和 `Sandbox.exe` 会落在 `bin\Debug-x64\Hazel\` 与 `bin\Debug-x64\Sandbox\`，
和原版 Hazel 仓库的布局一致。

## 构建

- Visual Studio：打开 `Hazel.slnx`，选 `Debug | x64` 或 `Release | x64`，生成解决方案。
- 命令行：

```powershell
msbuild Hazel.slnx /p:Configuration=Debug /p:Platform=x64
```

## 保存学习进度

```powershell
.\save.cmd                        # 自动提交信息「学习记录 日期 时间」，并 push
.\save.cmd "Ep.1 - 日志系统"       # 自定义提交信息
.\save.cmd "Ep.1 - 日志系统" -NoPush   # 只本地提交
```
