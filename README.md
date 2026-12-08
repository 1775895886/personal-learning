# Med-Eng Lab | 临床医学 × 软硬机电 × 网页与网安 实操成长库

> 🎯 **阶段目标**：2026.12 — 2027.12 打下扎实的数理、编程、电路硬件、信号处理与工程实操基础；2028 年投入医工交叉项目与竞赛；2029 年冲刺跨保/跨考。
>
> 💡 **学习原则**：不死磕枯燥网课，坚持 **「先动手跑通 → 遇现象/踩坑 → 定点补理论 → 沉淀实操心得笔记」**。

---

## 📁 仓库目录结构

```text
med-eng-lab/
├── README.md                    # 总览与开源项目索引（本文件）
├── ROADMAP_2027.md              # 2026.12 — 2027.12 分阶段时间规划与日常用法
├── 14_DAY_SPRINT.md             # 未来 14 天启动打卡表
├── KNOWLEDGE_MAP.md             # 理论拼图清单（防止实操碎片化）
├── templates/
│   └── lab_note_template.md     # 实操倒推理论笔记模板
├── scripts/
│   └── clone_all_repos.ps1      # Windows 一键拉取开源项目脚本
├── 00-coding-basics/            # 编程与工具基础（Python 打底、NumPy、Git/命令行笔记）
├── 01-math-python/              # 高数 & 线代（Python 可视化实验与心得）
├── 02-c-cpp/                    # C / C++ 闯关与手搓项目心得
├── 03-circuits-hardware/        # 电路 / 数电 / 模电 / 单片机与机械调试笔记
├── 04-signals-dsp/              # 信号与系统（Python DSP 实验与滤波心得）
├── 05-web-packaging/            # 网页开发与作品包装实践
├── 06-cybersecurity/            # 本地合法靶场通关记录与漏洞原理笔记
├── 07-med-eng-projects/         # 医工交叉综合实战项目
└── external_repos/              # 本地拉取的外部开源学习项目（.gitignore 忽略）
```

---

## 🚀 精选 GitHub 开源实操项目清单

| 模块 | 开源项目 | 推荐玩法 |
| :--- | :--- | :--- |
| **Python 交互闯关** | [jerry-git/learn-python3](https://github.com/jerry-git/learn-python3) | 纯小白首选：Jupyter Notebook 填空 + `assert` 自动判题，夯实列表/字典/函数/类 |
| **Python 科学起步** | [Visualize-ML/Book1_Python-For-Beginners](https://github.com/Visualize-ML/Book1_Python-For-Beginners) | 《编程不难》，与 `Book3`/`Book4` 同系列，零基础过渡到绘图与数值计算 |
| **Python 中文大全** | [jackfrued/Python-100-Days](https://github.com/jackfrued/Python-100-Days) | 中文经典教程，前 20 天打牢基础语法，后面随时查阅办公/数据/Web 实战 |
| **NumPy 刷题** | [rougier/numpy-100](https://github.com/rougier/numpy-100) | 100 道 NumPy 阶梯练习，做完前 30~40 题即可顺畅衔接高数、线代与 DSP |
| **工程工具通识** | [missing-semester-cn/missing-semester-cn.github.io](https://github.com/missing-semester-cn/missing-semester-cn.github.io) | MIT《计算机教育中缺失的一课》中文版，补齐命令行、Git、调试等通用基本功 |
| **高数** | [Visualize-ML/Book3_Elements-of-Mathematics](https://github.com/Visualize-ML/Book3_Elements-of-Mathematics) | 跑 Jupyter Notebook，改函数参数看 2D/3D 图像理解微积分 |
| **线代** | [Visualize-ML/Book4_Power-of-Matrix](https://github.com/Visualize-ML/Book4_Power-of-Matrix) | 用 Python 可视化理解矩阵变换、特征值与向量空间 |
| **C 语言入门** | [wangdoc/clang-tutorial](https://github.com/wangdoc/clang-tutorial) | 阮一峰中文《C 语言教程》，纯小白零门槛过渡到指针与内存 |
| **C 语言闯关** | [exercism/c](https://github.com/exercism/c) | 测试驱动闯关练语法、指针与内存 |
| **C 语言手搓** | [snaptoken/kilo-tutorial](https://github.com/snaptoken/kilo-tutorial) | 1000 行纯 C 从零写终端文本编辑器 |
| **数据结构** | [krahets/hello-algo](https://github.com/krahets/hello-algo) | 动画图解 + Python/C/C++ 一键运行 |
| **综合手搓** | [codecrafters-io/build-your-own-x](https://github.com/codecrafters-io/build-your-own-x) | 手搓数据库、Web 服务器、Git 等轮子大全 |
| **电路 & 模电** | [paulfalstad/circuitjs1](https://github.com/paulfalstad/circuitjs1) | 浏览器实时电流动画 + 虚拟示波器搭电路 |
| **数字电路** | [hneemann/Digital](https://github.com/hneemann/Digital) / [nand2tetris](https://github.com/nand2tetris) | 从与非门亲手拼出加法器、内存与极简 CPU |
| **信号与系统** | [AllenDowney/ThinkDSP](https://github.com/AllenDowney/ThinkDSP) | 用 Python 玩声音、做 FFT 频谱分析与滤波 |
| **物联网硬件** | [microsoft/IoT-For-Beginners](https://github.com/microsoft/IoT-For-Beginners) | 传感器与嵌入式实战入门 |
| **网页开发** | [microsoft/Web-Dev-For-Beginners](https://github.com/microsoft/Web-Dev-For-Beginners) / [TheOdinProject](https://github.com/TheOdinProject) | 纯项目驱动做网页与全栈包装 |
| **网络安全** | [ProbiusOfficial/Hello-CTF](https://github.com/ProbiusOfficial/Hello-CTF) / [ctf-wiki/ctf-wiki](https://github.com/ctf-wiki/ctf-wiki) | 中文网安入门技能树与百科 |
| **本地安全靶场** | [juice-shop/juice-shop](https://github.com/juice-shop/juice-shop) / [digininja/DVWA](https://github.com/digininja/DVWA) | 本地 Docker 搭合法靶场，边攻防边懂 Web 安全 |

---

## 🛠️ 快速开始（Windows PowerShell）

1. **一键拉取你想学的开源项目到本地 `external_repos/`**（不会撑爆你自己的 GitHub 仓库）：
   ```powershell
   .\scripts\clone_all_repos.ps1
   ```
   或者只拉指定模块（例如只拉数学和信号）：
   ```powershell
   .\scripts\clone_all_repos.ps1 -Modules math,dsp
   ```
2. **每完成一次实操，复制一份笔记模板记录心得**：
   将 `templates/lab_note_template.md` 复制到对应模块目录（如 `01-math-python/2026-12-derivative-visual.md`），写完后在 `KNOWLEDGE_MAP.md` 中勾选对应理论点并附上链接。
3. **提交并同步到你的 GitHub**：
   ```powershell
   git add .
   git commit -m "notes: 完成第一次实操与理论复盘"
   git push
   ```
