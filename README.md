# HTML Slides Kit — AI 協作簡報範本與多格式匯出工作流

一套專為 **AI Agent 協作** 設計的 16:9 簡報範本與自動化工作流：以**單檔離線自包含 HTML** 作為單一來源，同時支援瀏覽器投影播放、無邊界 16:9 PDF 匯出，以及透過 DOM 測量轉換為 **PowerPoint 原生可編輯 `.pptx`**。

本專案亦內建標準化的 Agent Skill（`.agents/skills/html-slides/`），讓你可以直接提供 Markdown 大綱，由 AI Agent 依統一視覺規範產出簡報並一鍵匯出三種格式。

---

## 核心特色

- **單檔離線自包含（Zero CDN）**：所有 CSS、JS、向量 `<svg>` 與去透明邊品牌 Logo 皆內嵌於單一 `.html` 檔，無網路會議室可直接投影。
- **12 種完整商務與工程頁型**：涵蓋傳統 PowerPoint 基礎頁型、現代卡片網格，以及工程專案常用的甘特圖與循序圖。
- **會議室投影字級規範**：針對 `1280×720`（對應 PPT `13.333" × 7.5"`）最佳化字體大小與 15% 安全留白，防止轉檔換行溢位。
- **一鍵匯出 PDF 與原生可編輯 PPTX**：內附 Windows PowerShell 腳本，自動呼叫本機 Chrome/Edge 輸出無邊界 PDF，並透過 `dom-to-pptx` 重建原生可編輯 PPTX 物件。
- **即插即用 Agent Skill**：內含 `.agents/skills/html-slides/` 規範檔、母片與 Markdown 範例大綱，相容 Antigravity Workspace Skills。

---

## 內建 12 種範本頁型（`slide-template.html`）

| 頁碼 | 頁型類別 | 頁型名稱 | 建議用途 / Markdown 標籤 |
| :---: | :--- | :--- | :--- |
| 01 | 基礎 | 封面頁（Cover） | 主副標題、部門、簡報人、日期與品牌識別 |
| 02 | 基礎 | 議程總覽（Agenda） | 左側核心摘要＋右側 4 項編號議程 |
| 03 | 經典 PPT | 章節分隔頁（Section Divider） | `[章節頁]` 長簡報大段落切換 |
| 04 | 經典 PPT | 標準階層條列頁（Bullets） | `[條列頁]` 頂部結論列＋兩層項目符號 |
| 05 | 經典 PPT | 左文右圖並排頁（Text + Visual） | `[左文右圖]` 左側條列＋右側內嵌 SVG 圖表或截圖 |
| 06 | 經典 PPT | 全寬數據報表頁（Full Table） | `[大表格]` 多欄財務／營運數據表＋合計列與註解 |
| 07 | 現代版面 | 2 列 × 3 欄卡片網格（2×3 Grid） | `[2x3卡片]` 六大模組、系統架構與核心特色 |
| 08 | 現代版面 | KPI 指標＋雙欄對比 | `[KPI+雙欄]` 4 張量化指標卡＋現況／方案對照 |
| 09 | 現代版面 | 專案時程＋交付規格表 | `[時程+表格]` 4 階段水平步驟＋精簡規格矩陣 |
| 10 | 工程圖表 | 專案排程甘特圖（Gantt Chart） | `[甘特圖]` 純 CSS Grid 8 週排程（PPTX 原生可編輯） |
| 11 | 工程圖表 | 系統互動循序圖（Sequence Diagram） | `[循序圖]` 離線向量 SVG 角色生命線與非同步流程 |
| 12 | 基礎 | 結語 / Q&A（Closing） | `[結語]` 感謝聆聽、聯絡窗口與 Email |

---

## 快速開始

### 1. 直接用瀏覽器播放
直接雙擊開啟 [`slide-template.html`](./slide-template.html)：
- 支援方向鍵（`←` / `→`）、`Space`、`PageUp` / `PageDown`（相容簡報筆）、`Home` / `End`。
- 右下角提供翻頁、列印 PDF 與全螢幕按鈕（列印 PDF 與轉換 PPTX 時自動隱藏）。

### 2. 一鍵匯出 PDF 與原生可編輯 PPTX（Windows）
事前準備：本機需安裝 **Google Chrome（或 Edge）** 與 **Node.js**。

```powershell
# 同時產出同名 .pdf 與 .pptx
powershell -ExecutionPolicy Bypass -File .\.agents\skills\html-slides\scripts\export-slides.ps1 -HtmlPath .\slide-template.html

# 僅匯出 PDF 或僅匯出 PPTX
powershell -ExecutionPolicy Bypass -File .\.agents\skills\html-slides\scripts\export-slides.ps1 -HtmlPath .\slide-template.html -PdfOnly
powershell -ExecutionPolicy Bypass -File .\.agents\skills\html-slides\scripts\export-slides.ps1 -HtmlPath .\slide-template.html -PptxOnly
```

### 3. 搭配 AI Agent 從 Markdown 產出新簡報
1. 參考 [`.agents/skills/html-slides/examples/sample-outline.md`](./.agents/skills/html-slides/examples/sample-outline.md) 撰寫你的 `.md` 大綱。
2. 在本工作區向 AI Agent 下達指令：
   > 「請使用 `html-slides` skill，將 `my-outline.md` 轉成 HTML 簡報，並匯出 PDF 與 PPTX。」

---

## 自訂品牌 Logo 與色系

- 替換 `LOGO/brand_icon.png` 與 `LOGO/brand_wordmark.png`（建議先去除圖片四周透明留白），再更新 `slide-template.html` 內嵌的 Base64 與 `:root` 品牌色變數（`--brand-navy`、`--brand-blue`）。
- 完整工作流原理與避坑規範可參閱 [`AI協作簡報工作流：HTML匯出PDF與PPTX.md`](./AI協作簡報工作流：HTML匯出PDF與PPTX.md)。

---

## 專案目錄結構

```text
.
├── README.md
├── AI協作簡報工作流：HTML匯出PDF與PPTX.md   # 工作流原理與設計筆記
├── slide-template.html                       # 12 頁自包含 HTML 簡報範本
├── slide-template.pdf                        # 匯出成品：無邊界 16:9 PDF
├── slide-template.pptx                       # 匯出成品：原生可編輯 PPTX
├── LOGO/
│   ├── brand_icon.png                        # 原創幾何圖標（無版權）
│   └── brand_wordmark.png                    # 個人字標（無版權）
└── .agents/
    └── skills/
        └── html-slides/                      # AI Agent Workspace Skill
            ├── SKILL.md
            ├── examples/sample-outline.md
            ├── resources/
            └── scripts/export-slides.ps1
```

---

## Author

- **Pai-Yu Liu** (`paiyuliu@gmail.com`)
