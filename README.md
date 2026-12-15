# CMCC-feature-local1st-preview-extension

CMCC=Cicori Media Creation Cloud

面向 OMP 和 CGS CLI 的一次性本地音乐创作预览版，计划支持乐谱编辑、钢琴渲染和混音。

当前仓库仅提供分发骨架和打包脚本，尚无可安装的扩展。产品实现保持闭源。仓库不包含产品源码、内部 Skill、音源或运行时。

## 打包分发骨架

在仓库根目录使用 Bun 和 tar 执行以下命令。

```sh
bun run pack
```

输出为 `dist/CMCC-feature-local1st-preview-extension-skeleton.tar.gz`。归档仅包含本说明、`package.json` 和打包脚本。打包过程无需访问产品仓库。
