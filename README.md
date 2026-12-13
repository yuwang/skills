# skills

## 技能列表

| 技能                                                             | 说明                                          | prompt 示例                                                     |
| -------------------------------------------------------------- | ------------------------------------------- | ------------------------------------------------------------- |
| [humanizer-docs](skills/humanizer-docs/)                       | 去除课程、需求文档、技术方案中的 AI 味，支持写前指导和重构已有文档       | `帮我去掉这篇技术方案里的 AI 味`<br>`写这门新技术课程前，先给我写作约束`<br>`重构这份需求文档，读起来要顺畅，不要口语化` |
| [json-csv-xlsx-converter](skills/json-csv-xlsx-converter/)     | 在 JSON、JSONL、CSV、XLSX 之间转换表格数据              | `把 customers.json 转换为 Excel`<br>`将 report.xlsx 的 Data 工作表导出为 JSONL` |
| [mermaid-drawing](skills/mermaid-drawing/)                     | 绘制高质量 Mermaid 图表（流程图/时序图/ER图/架构图等）          | `画一张系统架构图`<br>`帮我画个时序图描述登录流程`<br>`画个状态机图表示订单状态流转`                         |
| [organizing-bookmarks](skills/organizing-bookmarks/)           | 跨平台整理/合并/同步/去重 Chrome、Edge 等浏览器书签，支持规则分类、标题清理与扩展免退出操作 | `整理下我的 Chrome 书签`<br>`把这条链接放到合适的分类`<br>`同步 Chrome 和 Edge 的书签` |
| [req-brainstorm](skills/req-brainstorm/)                       | 通过逐个提问澄清需求、范围、约束、边界情况和验收标准                  | `我想增加团队管理功能，先帮我聊清楚需求`<br>`这个想法还比较模糊，帮我梳理成明确需求`                      |
| [reverse-java-microservice](skills/reverse-java-microservice/) | 逆向梳理 Java/Spring 微服务完整链路，生成带 Mermaid 图的中文文档 | `帮我梳理支付模块的完整链路`                                               |
| [writing-tech-doc](skills/writing-tech-doc/)                   | 为新增功能、系统改造或技术评审编写结构化技术方案文档        | `为新功能编写技术设计方案`<br>`梳理系统改造与上线评审文档`                   |

## 让技能生效

把本仓库技能链接到 `~/.agents/skills`（或 `AGENTS_HOME` 指定目录），仓库更新即时生效。

```powershell
# Windows，无需管理员
powershell -ExecutionPolicy Bypass -File .\link-skills-to-agents.ps1
```

```bash
# macOS / Linux（pwsh 7+），自动用符号链接
pwsh ./link-skills-to-agents.ps1
```

新增技能后重跑一次；已链接的跳过，失效的自动重建。
