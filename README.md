# dsh-pet-naiwa 🐸

面向 [PC2005-cloud/dsh-pet](https://github.com/PC2005-cloud/dsh-pet)（v0.4.14+）的 **奶蛙宠物包（Pet Pack）**——外观采用经典奶蛙形象，完整复用 `dsh-pet` 的物理引擎、拖拽跟手、甩抛重力抛物线、四壁高弹力反弹、双击弹弓、多开与可视化配置面板，且全程静音不乱笑。

## 包含内容

- `pet/naiwa-config.json`：奶蛙宠物包配置（含高弹性物理预设 `restitution: 0.86`、`throwPower: 1.25` 与 6 套动画池）
- `pet/naiwa-avatar.png`：奶蛙头像（用于对话与设置面板）
- `pet/naiwa-animation/*.webm`：6 套 640×360 VP9-Alpha 透明动画
  - `待机呼吸.webm`（待机呼吸 + 自然眨眼）
  - `转眼张望.webm`（左右转眼张望）
  - `被拎起来.webm`（拖拽悬空摆动）
  - `弹跳回应.webm`（点击 Q 弹跳跃回应）
  - `撞墙眩晕.webm`（撞击屏幕边界挤压回弹）
  - `蹦跶漫游.webm`（桌面蹦跶漫游）
- `main-config.jsonc`：可选主配置（默认隐藏内置蓝毛女仆，只显示奶蛙；可随时在设置页切回）
- `install.sh`：macOS / Linux 一键安装脚本

## 快速安装（macOS / Linux）

### 1. 安装 `dsh-pet`（如尚未安装）

```bash
npm install -g dsh-pet --legacy-peer-deps
```

国内用户可加镜像加速：

```bash
npm install -g dsh-pet --legacy-peer-deps --registry=https://registry.npmmirror.com
```

### 2. 一键安装奶蛙宠物包

```bash
git clone https://github.com/flase666/dsh-pet-naiwa.git
cd dsh-pet-naiwa
./install.sh
```

> 默认会将 `pet/` 安装到 `~/.dsh/dsh-pet/pet/`。如果你想同时隐藏默认的蓝毛女仆、只保留奶蛙，可运行：
> ```bash
> ./install.sh --only-naiwa
> ```

### 3. 启动独立桌面模式（无需 DSH）

```bash
dsh-pet-standalone
```

启动后可在浏览器打开设置页 `http://127.0.0.1:3080/dsh-pet-7340/config` 自由调整大小、弹力、重力、多开与显示方式。

## 版权与致谢

- **奶蛙美术素材原作者**：[**yugh6**](https://github.com/yugh6/Naiwa)（抖音：握石竹；抖音号：`45357131546`）。本项目仅将原透明帧打包适配为 `dsh-pet` 所需的 VP9-Alpha `.webm` 宠物包格式，全部奶蛙美术版权归原作者所有，严禁搬运冒充原创；如需用于短视频公开发布，请联系原作者取得许可。
- **macOS 移植参考**：[k7tmiz/Naiwa-macOS](https://github.com/k7tmiz/Naiwa-macOS)
- **桌宠引擎**：[PC2005-cloud/dsh-pet](https://github.com/PC2005-cloud/dsh-pet)
