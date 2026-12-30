# stm32Environment

`packageAPP.7z` 离线安装包因 Gitee 免费仓库单文件限制（100MB），已拆分为 5 个分卷：

```text
packageAPP.7z.001
packageAPP.7z.002
packageAPP.7z.003
packageAPP.7z.004
packageAPP.7z.005
```

## 合并还原

把 5 个分卷下载到同一个目录后：

- Windows：双击运行 `join_packageAPP.bat`
- 或 PowerShell：

```powershell
$out = [IO.File]::Create("packageAPP.7z")
foreach ($i in 1..5) {
    $in = [IO.File]::OpenRead(("packageAPP.7z.{0:D3}" -f $i))
    $in.CopyTo($out)
    $in.Close()
}
$out.Close()
```

- 或 CMD：

```bat
copy /b packageAPP.7z.001+packageAPP.7z.002+packageAPP.7z.003+packageAPP.7z.004+packageAPP.7z.005 packageAPP.7z
```

合并后 `packageAPP.7z` 大小应为 `399450185` 字节，SHA256：

```text
030debf1ef6b794741bc15b4781ba9fdd535e28af2520315ff2362b5482314da
```

校验命令：

```powershell
Get-FileHash -Algorithm SHA256 .\packageAPP.7z
```

解压后按包内的 `README.md` 安装即可。
