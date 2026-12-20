# 示例集

共 14 条，全部由内部编译器 v1.5 真实生成（Stub 或手填路径），提示词正文逐字取自
其导出输出，未经人工改写。编译器代码未随本包发布；示例供对照方法使用。
状态说明见《已知局限》。注意：下表状态是生成当时（编译器 v1.5）的历史记录，不是当前版本的行为；无人物示例当时的 `blocked` 已在后续版本修复，示例原文保留不改，供对照。

| # | 示例 | 模式 | 轨道 | 风格 | 写手 | 状态 |
|---|---|---|---|---|---|---|
| 01 | 韩系写真 · 落地窗 | explore | fixed | STY_015 | writer=stub, | awaiting_confirmation |
| 02 | 国风 · 中式庭院 | finalize | fixed | STY_016 | writer=stub, | awaiting_confirmation |
| 03 | 霓虹青橙电影感 · 深夜街头 | explore | fixed | STY_018 | writer=stub, | awaiting_confirmation |
| 04 | 江湖武侠电影感 · 竹林 | finalize | fixed | STY_019 | writer=stub, | awaiting_confirmation |
| 05 | 自然色彩科学 · 山间湖泊（手填） | explore | noperson | STY_003 | writer=manual, | blocked |
| 06 | 自然色彩科学 · 雨夜城市（Stub 局限演示） | explore | noperson | STY_003 | writer=stub, | blocked |
| 07 | 叙事环境肖像 · 双人咖啡馆 | explore | fixed | STY_010 | writer=stub, | awaiting_confirmation |
| 08 | 细颗粒暖粉胶片 · 海边堤岸 | explore | fixed | STY_004 | writer=stub, | awaiting_confirmation |
| 09 | 溶光柔焦 · 晨光卧室 | explore | fixed | STY_017 | writer=stub, | awaiting_confirmation |
| 10 | 蓝天华丽商业 · 沙漠跑车 | explore | nofixed | STY_006 | writer=stub, | awaiting_confirmation |
| 11 | 无修饰黑白纪实 · 老街抓拍 | finalize | fixed | STY_005 | writer=stub, | awaiting_confirmation |
| 12 | 梦幻柔焦私密写真 · 窗边旧书 | explore | fixed | STY_013 | writer=stub, | awaiting_confirmation |
| 13 | 游戏引擎写实渲染 · 城市天台（手填） | explore | fixed | STY_002 | writer=manual, | ok |
| 14 | 时装封面大片 · 影棚红裙（手填） | explore | fixed | STY_011 | writer=manual, | ok |

## 怎么读

- 每条示例一个文件：中文简报 + 状态 + 一句说明（这条练的是哪几环）+ 完整英文提示词。
- 状态 `awaiting_confirmation`：Stub 路径下 R7/R11 取了模板默认，默认超 1 环，
  编译器停在出图前等人工确认——这是设计行为，不是错误；手填全部环后状态为 `ok`。
- 状态 `blocked`：只出现在无人物示例上，是当前版本的已知问题（见《已知局限》第 3 条）。
- 示例 06 是有意的反面示例：Stub 写手不读简报场景，无人物简报仍会写出人物内容。
  无人物请用手填路径（示例 05）或接真写手。
