<p align="center">
  <img src="./assets/logo.svg" alt="Codex Clarity logo" width="96" height="96" />
</p>

<h1 align="center">Codex Clarity</h1>

<p align="center">
  <strong>面向跨平台 AI Agent 的 Codex 科研产出审察与去防御清晰化技能：剥离防幻觉免责噪音，100% 严守科研结论与证据边界等价。</strong>
</p>

<p align="center">
  <a href="./README.md">English</a> | <strong>简体中文</strong>
</p>

---

## 为什么做 Codex Clarity？

在硕博科研工作流中，**Codex** 是极强的严谨后台引擎——擅长文献抽取、公式推导、反例构造、对照消融与哈希复现校验。

但它内置的防幻觉安全机制常常把大量**防御性语言模板**直接泄漏到前端正文里，让看自己的研究文档像在做高难度阅读理解：

- **防幻觉免责模板泛滥**：在正文各个小节反复声明“仅属本轮建议，尚未记作确认”“不外推成某类方法普遍无效”“不证明在所有场景下都是最快最省的”。
- **结论被工程审计流水账淹没**：开头先铺半页 SHA-256 哈希核对、CUDA 预热次数、`1e-13` 浮点容差和未重跑说明，真正的核心科学发现反而被埋在段尾。
- **多重否定与自我拆台**：连用“不能把……当作……”“这不否定……只否定……”“不自动蕴含……”，把已经确立的阶段性突破写成冷冰冰的失败报告。
- **语域错位与机械翻译腔**：把学术口头讲稿写成审稿人免责条款，或在中英文切换时残留生硬直译。

**Codex Clarity** 是一个**平台无关的开放 `SKILL.md` 技能包**，可在 **Claude Code、Cursor、Antigravity (AGY)、Codex CLI、Gemini CLI** 或任何支持 Agent Skills 标准的助手中直接运行。它读取 Codex 实际科研文件并按需穿透抽查底层数据/代码/原论文，只切除**伪防御噪音**，输出**硕博级清晰中/英文学术文本**，同时确保 **100% 结论等价性（Conclusion Invariance）**。

---

## 10 秒看懂改前 vs 改后

> **Codex 原文（结论倒置 + 免责模板 + 多重否定）**
>
> “基于小规模合成算例复跑结果（本轮仅核对脚本哈希并重汇总 CSV，未改动参数，容差 `1e-12` 内一致；个人阅读清单未自动更新），整理 $\ell_\infty$ 下贪心边界。需说明：当前判断不外推成某类方法普遍无效，文末顺序仅属本轮建议未获正式确认。结论：在 $\ell_\infty$ 与带独立含零盒约束的受界剩余问题条件最优值函数下，现成弱次模保证给出退化空界，且与贪心实测表现良好同时成立。界退化不表示问题没有结构，也不表示贪心必然失败，更不能把未得非平凡下界当作放弃贪心的充分依据。”

> **经 `codex-clarity` 重构后（结论前置 + 直觉锚点 + 100% 结论等价）**
>
> **核心结论**：在最大误差（$\ell_\infty$）目标下，现有强凸/弱次模理论只能给出退化下界 $0$，无法为贪心提供有效近似保证；但同一批小规模合成实验中，精确贪心仍能逼近最优值。**失灵的是现有充分条件的放缩工具，而非贪心算法本身。**
>
> **机制直觉**：当已选变量存在盒约束（上下界）时，已覆盖方向一旦触及上界就会饱和，新增同向特征仍能补足剩余误差——因此不能直接套用无约束正交投影分解。
>
> **真实边界**：弱次模定理仅为充分条件；当前数值诊断仅覆盖 $n \le 24$ 合成矩阵与受限枚举，尚未在真实工程矩阵上验证。*(哈希校验与 `1e-12` 容差已下沉至文末「核验底账」。)*

查看带 5 项等价性核验表的完整中/英文案例集：[`examples/`](./examples/README.md)。

---

## 工作流架构

```mermaid
flowchart LR
    Codex["Codex 原始科研产出\n研究笔记 · 实验评估 · 推导 · 讲稿"]
    Evidence["底层实证底账\nJSON / CSV · 脚本 · 原论文 · PPT"]
    Skill["codex-clarity (SKILL.md)\nClaude Code · Cursor · Antigravity · Codex · Gemini CLI"]
    Cut["切除 / 下沉\n防幻觉免责腔 · 审计流水账 · 多重否定"]
    Keep["100% 严格等价保留\n命题强度 · 数学前提 · 反例 · 数值口径"]
    Out["硕博级清晰学术产出（中 / 英）\n结论前置 · 机制直觉 · 真边界归位"]

    Codex --> Skill
    Evidence -.->|"存疑/绕口时穿透抽查"| Skill
    Skill --> Cut
    Skill --> Keep
    Keep --> Out
```

---

## 快速安装（跨 Agent 全平台支持）

### 方式一：通过通用 `skills` CLI 一行安装（推荐）

```bash
npx skills add mahirunox/codex-clarity
```

### 方式二：多平台安装脚本 `install.sh`

```bash
git clone https://github.com/mahirunox/codex-clarity.git
cd codex-clarity

# 默认安装至跨平台通用目录（~/.agents/skills/codex-clarity），兼容 Codex、Cursor、Antigravity、Gemini CLI
bash install.sh

# 按需指定特定平台（支持多参数组合）：
bash install.sh --claude        # Claude Code 全局技能（~/.claude/skills/codex-clarity）
bash install.sh --codex         # Codex CLI 全局技能（${CODEX_HOME:-~/.codex}/skills/codex-clarity）
bash install.sh --cursor        # Cursor 全局技能（~/.cursor/skills/codex-clarity）
bash install.sh --antigravity   # Antigravity 完整插件（~/.gemini/config/plugins/codex-clarity）
bash install.sh --all           # 一键安装至上述全部 5 个全局目录

# 或仅安装到单个科研项目内部（随项目共享）：
bash install.sh --project /path/to/your-research-repo
bash install.sh --project /path/to/your-research-repo --claude

# 先预览安装路径，不写入任何文件：
bash install.sh --all --dry-run
```

### 方式三：原生插件清单支持

- **Antigravity (AGY)**：运行 `bash install.sh --antigravity` 会将完整插件包（`plugin.json`、图标与 `skills/codex-clarity/`）部署到 `~/.gemini/config/plugins/codex-clarity`，支持热加载，无需重启。
- **Claude Code**：仓库内置标准 [`.claude-plugin/plugin.json`](./.claude-plugin/plugin.json) 并遵循根目录 `skills/codex-clarity/SKILL.md` 自动发现规范，也可直接运行 `bash install.sh --claude`。

---

## 核心设计原则

1. **结论等价性红线（Conclusion Invariance）**：绝不为了“读着顺畅”而升级命题强度（如充分条件改写成充要条件）、把“未观察到显著提升”偷换成“方法无效”、把小规模合成算例泛化为普遍结论或淡化负面切片。每次深度审察均须通过 **5 项结论等价性闸门**（[`invariance-checklist.md`](./skills/codex-clarity/references/invariance-checklist.md)）。
2. **黄金二分矩阵：「真科学边界」vs「伪防御噪音」**：精准分离决定科学有效性的前提/反例与泄漏到正文的防幻觉免责话术、工程哈希日志（[`defensive-patterns.md`](./skills/codex-clarity/references/defensive-patterns.md)）。
3. **单技能中英双语原生适配**：核心指令英文通用化，自动匹配输入文档与用户提问语言——无需拆成两个技能，同时精准处理英文学术过度免责/自我拆台与中文防幻觉模板/机械翻译腔。
4. **基于底层文件穿透核验（零个人工作流硬编码）**：自动兼容项目内已有协议文件（如 `AGENTS.md`、`CLAUDE.md` 或入口索引）；当 Codex 某段表述异常绕口时，主动抽查底层 JSON、脚本、论文或 PPT，拒绝在二手迷雾表面做浅层改写。
5. **默认非破坏性**：审察解读默认仅在对话中输出；改稿严格受限于授权文件，绝不改动 `.pptx` / `.pdf` / 原始实验数据或定稿报告。

---

## 四种内置模式

| 模式 | 适用场景 | 交付内容 |
| :--- | :--- | :--- |
| **Mode A：科研文档审察与清晰化解读** *(默认)* | 1–3 篇 Codex 研究状态、理论推导、实验评估、文献综述 | 结论前置摘要 + 机制与证据链 + 「真边界 vs 伪防御」分拣 + 待决问题 + 文末核验底账 |
| **Mode B：讲稿 / 报告 / 草稿去防御化修订** | 顶会口头讲稿、组会汇报、论文初稿、课题报告 | 关键修订对照表（含学术等价依据）+ 可直接使用的流畅成品 + 文件保护声明 |
| **Mode C：多文件科研脉络综合** | 汇总目录内多篇阶段笔记，重建全局或准备组会 | 去噪研究演进主线 + 导师/审稿人防追问边界清单 + 约 3 分钟口头汇报提纲 |
| **Mode D：伴生清晰版落盘** | 明确要求写入 Markdown 仓库或 Obsidian 笔记库 | 生成带来源 frontmatter 的独立伴生文件，链接回 Codex 原始底账，绝不覆盖原始审计记录 |

---

## 使用示例

安装后在任意支持的 Agent 中直接用**中文或英文**发起对话即可触发：

- “用 `codex-clarity` 读取当前目录里 Codex 最新写的研究状态和实验评估，剥离防御性免责话术，保留全部数学前提与反例，按硕博标准整理出清晰结论。”
- “对照原始论文和 PPT，用 `codex-clarity`（Mode B）审察这份 Codex 写的英文口头讲稿，去掉优势页上的自我拆台和中式直译，注意不要修改 `.pptx` 文件。”
- “用 Mode C 通读 `experiments/` 里 Codex 产出的系列日志，梳成一份 3 分钟组会汇报提纲外加防追问边界清单。”
- *"Use `codex-clarity` to audit `notes/ablation_v4.md`: cut defensive boilerplate, sink hash logs to a Verification Ledger, and verify all 5 invariance gates."*

---

## 公开对照案例与红队自测

在 [`examples/`](./examples/README.md) 中可查看完整端到端输入、诊断、重构输出与 5 项等价性核验表：

- [案例 1（英文 · Mode A）](./examples/01-experiment-evaluation-en.md)：机器学习稀疏注意力实验评估——从哈希日志与免责套话中剥离出 8k–16k 加速结论，同时严格保留 32k 中段检索退步切片。
- [案例 2（中文 · Mode A）](./examples/02-theory-counterexample-zh.md)：$\ell_\infty$ 弱次模理论界退化与二维正交反例——为密集优化术语补足机制直觉锚点，同时严守“充分条件过松 ≠ 算法失效”。
- [案例 3（英文 · Mode B）](./examples/03-conference-talk-script-en.md)：3 页学术口头汇报英文讲稿——清除“优势页”的律师式自我拆台与中式翻译腔，把真实局限干净归位至“局限性页”。
- [红队测试「什么时候绝对不能切」](./skills/codex-clarity/references/invariance-checklist.md)：6 组极易翻车的科研边界句，对比「普通 LLM 润色失真（FAIL）」与「Codex Clarity 等价改写（PASS）」。

---

## 常见问题

**为什么不直接让大模型“帮我润色得简洁一点”？**
普通润色提示词在科研文本上极易造成隐蔽的科学失真：顺手删掉随机种子数、为了行文流畅抹平某一个退步的 OOD 切片、把“充分条件退化”错写成“算法不可靠”，或者把未获确认的建议改写成既定计划。`codex-clarity` 通过「真边界 vs 伪防御」二分矩阵与 5 项结论等价性闸门专门兜底这类风险。

**可以直接用 Codex 自己调用 `codex-clarity` 吗，还是必须换另一个 Agent？**
两种方式都可行，但效果有明确分工：
- **最佳效果（推荐：异构双 Agent 协作）**：由 **Codex** 在项目目录内产出原始研究笔记与实验底账，再在同一工作区用 **Claude Code、Cursor、Antigravity 或 Gemini CLI** 调用 `codex-clarity`。不同模型家族没有 Codex 的防幻觉模板反射，去防御最彻底，机制直觉补足和英文/中文口头讲稿的自然度也最好。
- **单用 Codex 方案（新开独立会话二次审察）**：手头只开 Codex CLI 时也可直接调用，但强烈建议**新开一个干净会话专门读取已落盘文件做二阶段改写**，不要在刚做完重度实验审计的同一长对话里边算边改。这样结构清晰度提升明显且结论几乎零失真，只是文风与口语顺滑度仍略逊于跨模型前端。

**除了 Codex，能用在 Claude Code 或 Deep Research 的输出上吗？**
可以。尽管其中的六大病灶分类专门针对 Codex 特别突出的前端防御模板做了深度校准，但整套方法同样适用于任何过度免责、结论倒置的 AI 科研长文档。

---

## 仓库结构

```text
codex-clarity/
├── skills/
│   └── codex-clarity/
│       ├── SKILL.md                               # 跨平台统一主技能（英文内核，原生适配中/英文科研文本）
│       └── references/
│           ├── defensive-patterns.md              # 黄金二分矩阵 + 六大防御病灶（中/英文规则）
│           ├── output-templates.md                # Mode A–D 中英自适应模板与非破坏落盘规范
│           └── invariance-checklist.md            # 5 项结论等价性核查表 + 6 组红队防失真用例
├── examples/
│   ├── README.md
│   ├── 01-experiment-evaluation-en.md             # Mode A 英文案例（ML 实验评估）+ 等价性核验
│   ├── 02-theory-counterexample-zh.md             # Mode A 中文案例（理论界退化与反例）+ 等价性核验
│   └── 03-conference-talk-script-en.md            # Mode B 英文案例（学术口头讲稿去防御）+ 等价性核验
├── plugin.json                                    # Antigravity (AGY) 插件清单
├── .claude-plugin/
│   └── plugin.json                                # Claude Code 插件清单
├── assets/
│   └── logo.svg
├── install.sh                                     # 跨平台全局 & 项目级安装脚本
├── uninstall.sh                                   # 配套跨平台卸载脚本
├── README.md                                      # 英文主文档
├── README.zh-CN.md                                # 中文完整文档
└── LICENSE                                        # MIT License
```

---

## 卸载

```bash
bash uninstall.sh              # 卸载通用 Agent Skill（~/.agents/skills/codex-clarity）
bash uninstall.sh --claude     # 卸载 Claude Code 技能
bash uninstall.sh --all        # 从全部 5 个全局位置卸载
bash uninstall.sh --project /path/to/repo
```

## License

MIT License © 2026 [mahirunox](https://github.com/mahirunox)
