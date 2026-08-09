# BlueWhale CTF 出题模板

## 出题

请修改题目目录名，填写 [题目信息](./Challenge-Name/README.md) 和 [配置信息](./Challenge-Name/config.yml)
- 如果这是一个容器题目，请将容器编译相关文件放置在 [<Challenge-Name>/build/](./Challenge-Name/build/) 目录下，如果这个题目还有附件，请将附件放置于 [<Challenge-name>/attachments/](./Challenge-Name/attachments/) 中.
- 如果这是一个附件题目，请将附件放置于 [<Challenge-name>/attachments/](./Challenge-Name/attachments/) 中.

### 题目类型

- 容器：平台向选手下发容器（统一为动态容器,即每个选手拥有一个容器）解题
- 静态附件：可以有多个附件，但只有 **1** 个 Flag
- 动态附件：**每个附件（这意味着多个附件需要打包）**对应一个 Flag

### Flag 设置

**如非必要，使用动态 Flag.**

如果 Flag 是写死在题目中的（即静态 Flag），那么请在 [题目信息](./Challenge-Name/README.md) 中提供 Flag.

想要使用动态 Flag，平台会向容器中注入 `GZCTF_FLAG`，因此你需要在容器启动时，读取环境变量，最好在读取后将环境变量置空（避免出现非预期答题），如果题目的 Flag 存在于某个文件中，比如 `/flag`，那么需要在容器的启动脚本中，使用类似于 `echo $GZCTF_FLAG > /flag` 的命令将 `flag` 写入文件.

> [!TIP]
> **测试 Flag 环境变量正确读取**
> 可以使用 `docker run -e GZCTF_FLAG=flag{your-flag}` 注入环境变量来测试.

### 题解

你可以用 *PDF* 或者 *Markdown*. 如果是 *Markdown*，请按照 [Solutions.md](./Challenge-Name/Solutions.md) 中的格式要求放置图片.

## 分享题目

如果要分享你的题目，请将 `Challenge-Name/` 这个目录打包成 `.zip` 发送.

> [!TIP]
> 如果 Docker 编译过于复杂，可以在 POSIX Shell 中使用 `docker save <image:tag> | gzip > image.tar.gz` 命令打包镜像，并放置到 `Challenge-Name/` 目录中. 或者使用你自己常用的工具打包.

