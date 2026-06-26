# uv 本地环境

本仓库的后端环境由 uv 创建和安装，仍保留原来的 CPU/GPU 两套虚拟环境名称，减少对启动脚本的影响：

- CPU: `.venv_paddle`
- GPU: `.venv_paddle_gpu`

## Windows 最小 GPU 环境

如果只想下载 GPU 后端，不额外安装 CPU 兜底环境，运行：

```powershell
powershell -ExecutionPolicy Bypass -File scripts\setup_backend_gpu_uv.ps1
```

启动时强制使用 GPU：

```powershell
powershell -ExecutionPolicy Bypass -File scripts\start_backend.ps1 -Mode gpu
```

如果使用 `one-click-start.cmd` 的 `auto` 模式，它仍会保持原行为：优先 GPU，必要时安装 CPU 兜底环境。想保持下载量最小，就用上面的 GPU 专用安装和启动命令。

## 镜像源

uv 兼容原来的 `--pip-arg` 参数。例如：

```powershell
powershell -ExecutionPolicy Bypass -File scripts\setup_backend_gpu_uv.ps1 -PipArg "-i","https://pypi.tuna.tsinghua.edu.cn/simple"
```

## 重新创建环境

```powershell
powershell -ExecutionPolicy Bypass -File scripts\setup_backend_gpu_uv.ps1 -Recreate
```

## GPU 注意事项

当前 GPU 依赖仍来自 `requirements-backend-gpu.txt`，核心是 `paddlepaddle-gpu==2.6.2` 和 CUDA 11.8 相关 wheel。RTX 50 系等需要 CUDA 12.8/cuDNN 9 的显卡暂时不适合这套 GPU 环境，建议先使用 CPU 模式。

