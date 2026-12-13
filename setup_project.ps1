# KurtForge Studio - Otomatik Klasor ve Dosya Olusturucu (piyasarobotu)
$ErrorActionPreference = "Stop"

$dirs = @("www", ".github/workflows")
foreach ($d in $dirs) {
  if (-not [string]::IsNullOrWhiteSpace($d)) {
    New-Item -ItemType Directory -Force -Path $d | Out-Null
  }
}

@'
<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no, viewport-fit=cover" />
  <title>KurtFinans Pro — Dolar • Euro • Altın Düşünen Karar &amp; Risk Asistanı</title>
  <style>
    :root {
      --bg: #0b0e14;
      --panel: #131722;
      --card: #1a202e;
      --input-bg: #0e121b;
      --border: #283044;
      --border-hover: #3a4563;
      --text: #f1f5f9;
      --muted: #94a3b8;
      --dim: #64748b;
      --usd: #10b981;
      --eur: #3b82f6;
      --gold: #f59e0b;
      --wait: #a855f7;
      --danger: #ef4444;
      --radius: 14px;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      -webkit-tap-highlight-color: transparent;
    }

    body {
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Inter, sans-serif;
      background: var(--bg);
      color: var(--text);
      min-height: 100vh;
      min-height: 100dvh;
      line-height: 1.45;
      padding: 14px;
      padding-bottom: calc(32px + env(safe-area-inset-bottom, 0px));
    }

    .container {
      max-width: 1120px;
      margin: 0 auto;
      display: flex;
      flex-direction: column;
      gap: 14px;
    }

    .topbar {
      background: var(--panel);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      padding: 14px 16px;
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: space-between;
      gap: 10px;
    }

    .brand-title {
      font-size: 17px;
      font-weight: 800;
      letter-spacing: -0.01em;
      display: flex;
      align-items: center;
      gap: 9px;
    }

    .status-dot {
      width: 10px;
      height: 10px;
      border-radius: 50%;
      display: inline-block;
      flex-shrink: 0;
    }
    .dot-live { background: var(--usd); box-shadow: 0 0 10px var(--usd); }
    .dot-fallback { background: var(--gold); box-shadow: 0 0 10px var(--gold); }

    .brand-sub {
      font-size: 12px;
      color: var(--muted);
      margin-top: 3px;
      display: flex;
      align-items: center;
      gap: 8px;
      flex-wrap: wrap;
    }

    .source-pill {
      font-size: 10.5px;
      font-weight: 800;
      padding: 2px 8px;
      border-radius: 999px;
      text-transform: uppercase;
      letter-spacing: 0.03em;
    }
    .pill-live { background: rgba(16, 185, 129, 0.16); color: #6ee7b7; border: 1px solid rgba(16, 185, 129, 0.4); }
    .pill-fallback { background: rgba(245, 158, 11, 0.16); color: #fcd34d; border: 1px solid rgba(245, 158, 11, 0.4); }
    .pill-ai { background: rgba(168, 85, 247, 0.18); color: #d8b4fe; border: 1px solid rgba(168, 85, 247, 0.4); }

    .btn {
      min-height: 38px;
      padding: 8px 13px;
      border-radius: 10px;
      border: 1px solid var(--border);
      background: var(--card);
      color: var(--text);
      font-size: 12.5px;
      font-weight: 700;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 6px;
      transition: transform 0.1s, background 0.15s, border-color 0.15s;
    }
    .btn:hover:not(:disabled) { border-color: var(--border-hover); background: #22293b; }
    .btn:active:not(:disabled) { transform: scale(0.98); }
    .btn:disabled { opacity: 0.48; cursor: not-allowed; }

    .btn-primary {
      background: var(--gold);
      border-color: var(--gold);
      color: #0b0e14;
      font-weight: 800;
    }
    .btn-primary:hover:not(:disabled) { background: #fbbf24; }

    .btn-ai {
      background: linear-gradient(135deg, #7c3aed, #a855f7);
      border-color: #a855f7;
      color: #ffffff;
      font-weight: 800;
    }
    .btn-ai:hover:not(:disabled) { filter: brightness(1.08); }

    .btn-big {
      width: 100%;
      min-height: 48px;
      font-size: 14.5px;
    }

    .action-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 8px;
    }
    @media (max-width: 600px) {
      .action-grid { grid-template-columns: 1fr; }
    }

    .btn-sm {
      min-height: 32px;
      padding: 5px 10px;
      font-size: 11.5px;
    }

    .grid-main {
      display: grid;
      grid-template-columns: 1.25fr 0.75fr;
      gap: 14px;
      align-items: start;
    }

    @media (max-width: 900px) {
      .grid-main {
        grid-template-columns: 1fr;
      }
    }

    .col {
      display: flex;
      flex-direction: column;
      gap: 14px;
      min-width: 0;
    }

    .card {
      background: var(--panel);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      padding: 16px;
      display: flex;
      flex-direction: column;
      gap: 12px;
    }

    .card-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 8px;
      flex-wrap: wrap;
    }

    .card-title {
      font-size: 14px;
      font-weight: 800;
      color: #ffffff;
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .badge {
      font-size: 11px;
      font-weight: 700;
      padding: 3px 9px;
      border-radius: 999px;
      background: var(--card);
      border: 1px solid var(--border);
      color: var(--muted);
    }

    .decision-box {
      background: var(--panel);
      border: 2px solid var(--border);
      border-radius: var(--radius);
      padding: 18px;
      display: flex;
      flex-direction: column;
      gap: 13px;
      transition: border-color 0.25s, box-shadow 0.25s;
    }
    .decision-box.mode-USD { border-color: var(--usd); box-shadow: 0 10px 28px rgba(16, 185, 129, 0.14); }
    .decision-box.mode-EUR { border-color: var(--eur); box-shadow: 0 10px 28px rgba(59, 130, 246, 0.14); }
    .decision-box.mode-GOLD { border-color: var(--gold); box-shadow: 0 10px 28px rgba(245, 158, 11, 0.16); }
    .decision-box.mode-WAIT { border-color: var(--wait); box-shadow: 0 10px 28px rgba(168, 85, 247, 0.14); }

    .decision-verdict {
      font-size: 25px;
      font-weight: 900;
      letter-spacing: -0.02em;
      line-height: 1.2;
    }
    .verdict-USD { color: var(--usd); }
    .verdict-EUR { color: var(--eur); }
    .verdict-GOLD { color: var(--gold); }
    .verdict-WAIT { color: #d8b4fe; }

    .decision-reason {
      font-size: 13px;
      color: #cbd5e1;
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: 10px;
      padding: 12px;
    }

    .score-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 9px;
    }
    @media (max-width: 540px) {
      .score-grid { grid-template-columns: 1fr; }
    }

    .score-card {
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: 10px;
      padding: 9px 11px;
      display: flex;
      flex-direction: column;
      gap: 6px;
    }

    .score-top {
      display: flex;
      align-items: center;
      justify-content: space-between;
      font-size: 12px;
      font-weight: 700;
    }

    .bar-track {
      width: 100%;
      height: 7px;
      background: #0d1018;
      border-radius: 999px;
      overflow: hidden;
    }
    .bar-fill {
      height: 100%;
      width: 50%;
      border-radius: 999px;
      transition: width 0.3s ease;
    }

    .thinking-box {
      background: #0f131d;
      border: 1px solid rgba(168, 85, 247, 0.35);
      border-radius: 12px;
      padding: 13px;
      display: flex;
      flex-direction: column;
      gap: 10px;
    }

    .thinking-step {
      font-size: 12.5px;
      color: #e2e8f0;
      padding-left: 10px;
      border-left: 2px solid var(--wait);
    }
    .thinking-step strong {
      color: #d8b4fe;
      display: block;
      font-size: 11.5px;
      text-transform: uppercase;
      letter-spacing: 0.03em;
      margin-bottom: 2px;
    }

    .input-row {
      display: flex;
      gap: 8px;
      flex-wrap: wrap;
    }

    input[type="text"],
    input[type="password"],
    input[type="number"],
    select {
      min-height: 40px;
      padding: 8px 11px;
      border-radius: 10px;
      border: 1px solid var(--border);
      background: var(--input-bg);
      color: var(--text);
      font-size: 13px;
      outline: none;
    }
    input[type="text"]:focus,
    input[type="password"]:focus,
    input[type="number"]:focus,
    select:focus {
      border-color: var(--gold);
    }

    .flex-1 { flex: 1 1 200px; }

    .alloc-grid {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 8px;
    }
    @media (max-width: 540px) {
      .alloc-grid { grid-template-columns: repeat(2, 1fr); }
    }

    .alloc-item label {
      display: block;
      font-size: 11px;
      font-weight: 700;
      color: var(--muted);
      margin-bottom: 4px;
    }
    .alloc-item input {
      width: 100%;
    }

    .risk-alerts {
      display: flex;
      flex-direction: column;
      gap: 7px;
    }

    .alert-pill {
      padding: 9px 11px;
      border-radius: 9px;
      font-size: 12px;
      border: 1px solid var(--border);
      background: var(--card);
    }
    .alert-warn { border-color: rgba(245, 158, 11, 0.45); background: rgba(245, 158, 11, 0.1); color: #fde68a; }
    .alert-danger { border-color: rgba(239, 68, 68, 0.45); background: rgba(239, 68, 68, 0.1); color: #fecaca; }
    .alert-ok { border-color: rgba(16, 185, 129, 0.45); background: rgba(16, 185, 129, 0.1); color: #a7f3d0; }

    .news-list {
      display: flex;
      flex-direction: column;
      gap: 8px;
      max-height: 440px;
      overflow-y: auto;
    }

    .news-item {
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: 10px;
      padding: 11px 12px;
      display: flex;
      align-items: flex-start;
      justify-content: space-between;
      gap: 10px;
    }
    .news-item.disabled-item { opacity: 0.45; }

    .news-left {
      display: flex;
      align-items: flex-start;
      gap: 10px;
      flex: 1;
      min-width: 0;
    }

    .news-check {
      width: 18px;
      height: 18px;
      margin-top: 2px;
      accent-color: var(--gold);
      cursor: pointer;
      flex-shrink: 0;
    }

    .news-headline {
      font-size: 13px;
      font-weight: 600;
      color: var(--text);
      word-break: break-word;
    }

    .news-meta {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      gap: 6px;
      margin-top: 5px;
      font-size: 11px;
      color: var(--muted);
    }

    .tag {
      padding: 2px 7px;
      border-radius: 6px;
      font-weight: 700;
      font-size: 10.5px;
    }
    .tag-up { background: rgba(16, 185, 129, 0.16); color: #6ee7b7; }
    .tag-down { background: rgba(239, 68, 68, 0.16); color: #fca5a5; }
    .tag-gold { background: rgba(245, 158, 11, 0.16); color: #fcd34d; }
    .tag-eur { background: rgba(59, 130, 246, 0.16); color: #93c5fd; }

    .modal-drawer {
      background: #0e121b;
      border: 1px solid var(--border-hover);
      border-radius: 12px;
      padding: 13px;
      display: none;
      flex-direction: column;
      gap: 10px;
    }
    .modal-drawer.open { display: flex; }

    .disclaimer {
      font-size: 11px;
      color: var(--dim);
      text-align: center;
      padding: 4px 8px;
    }
  </style>
</head>
<body>
  <div class="container">
    <header class="topbar">
      <div>
        <div class="brand-title">
          <span id="statusDot" class="status-dot dot-fallback"></span>
          <span>KurtFinans Pro — Düşünen Karar &amp; Risk Asistanı</span>
        </div>
        <div class="brand-sub">
          <span id="sourcePill" class="source-pill pill-fallback">YEDEK ÖZET AKIŞ</span>
          <span id="aiModePill" class="source-pill pill-ai">YEREL MANTIK MOTORU</span>
          <span id="feedStatusText">Başlıklar hazırlanıyor...</span>
        </div>
      </div>

      <div style="display:flex; gap:8px; flex-wrap:wrap; align-items:center;">
        <select id="autoRefreshSelect" aria-label="Otomatik Yenileme">
          <option value="0" selected>Oto-Yenile: Kapalı</option>
          <option value="900000">Oto-Yenile: 15 dk</option>
          <option value="1800000">Oto-Yenile: 30 dk</option>
        </select>
        <button id="btnToggleApiDrawer" type="button" class="btn">🔑 Gemini API Key</button>
        <button id="btnFetchLive" type="button" class="btn">↻ Haberleri Yenile</button>
      </div>
    </header>

    <section id="apiDrawer" class="modal-drawer">
      <div class="card-header">
        <span style="font-size:13px; font-weight:800;">İsteğe Bağlı Gemini API Anahtarı (Derin Akıl Yürütme İçin)</span>
        <span id="apiKeyStatusBadge" class="badge">Anahtar Girilmedi (Yerel Motor Aktif)</span>
      </div>
      <div style="font-size:12px; color:var(--muted);">
        API anahtarı olmadan da uygulama tam çalışır. Gemini API anahtarı eklerseniz <strong>"Düşünen Asistan"</strong> haberlerin arasındaki çelişkileri, merkez bankası satır aralarını ve portföy dağılımınızı doğrudan yapay zekâ ile yorumlar. Anahtar yalnızca tarayıcınızın yerel hafızasında (<code>localStorage</code>) saklanır.
      </div>
      <div class="input-row">
        <input id="apiKeyInput" type="password" class="flex-1" placeholder="AIzaSy... şeklindeki Gemini API anahtarınızı yapıştırın" />
        <button id="btnSaveApiKey" type="button" class="btn btn-primary">Kaydet</button>
        <button id="btnClearApiKey" type="button" class="btn">Temizle</button>
      </div>
    </section>

    <div class="grid-main">
      <div class="col">
        <section id="decisionBox" class="decision-box mode-WAIT">
          <div class="card-header">
            <span class="badge">NET KARAR ÇIKTISI</span>
            <span id="analyzedCountBadge" class="badge">0 Haber Değerlendirildi</span>
          </div>

          <div id="decisionVerdict" class="decision-verdict verdict-WAIT">
            DUR, BİR ŞEY YAPMA (BEKLE)
          </div>

          <div id="decisionReason" class="decision-reason">
            Başlıkları kontrol edin ve <strong>"TOTALDE OLAN HABERLERİ DEĞERLENDİR"</strong> butonuna basın.
          </div>

          <div class="score-grid">
            <div class="score-card">
              <div class="score-top">
                <span style="color:var(--usd);">DOLAR (USD)</span>
                <span id="scoreUsdText">0 Puan</span>
              </div>
              <div class="bar-track"><div id="barUsd" class="bar-fill" style="background:var(--usd); width:50%;"></div></div>
            </div>

            <div class="score-card">
              <div class="score-top">
                <span style="color:var(--eur);">EURO (EUR)</span>
                <span id="scoreEurText">0 Puan</span>
              </div>
              <div class="bar-track"><div id="barEur" class="bar-fill" style="background:var(--eur); width:50%;"></div></div>
            </div>

            <div class="score-card">
              <div class="score-top">
                <span style="color:var(--gold);">ALTIN (ONS/GRAM)</span>
                <span id="scoreGoldText">0 Puan</span>
              </div>
              <div class="bar-track"><div id="barGold" class="bar-fill" style="background:var(--gold); width:50%;"></div></div>
            </div>
          </div>

          <div class="action-grid">
            <button id="btnEvaluateTotal" type="button" class="btn btn-primary btn-big">
              ⚡ TOTALDE OLAN HABERLERİ DEĞERLENDİR
            </button>
            <button id="btnDeepThink" type="button" class="btn btn-ai btn-big">
              🧠 DÜŞÜNEN ASİSTAN YORUMLASIN
            </button>
          </div>
        </section>

        <section class="card">
          <div class="card-header">
            <span class="card-title">Toplanan Başlıklar &amp; Veri Girişi</span>
            <span id="newsCountBadge" class="badge">0 Başlık</span>
          </div>

          <div class="input-row">
            <input id="customHeadlineInput" type="text" class="flex-1" placeholder="Yeni haber veya veri yazın (Örn: ECB faiz indirdi / Orta Doğu'da ateşkes)..." />
            <button id="btnAddHeadline" type="button" class="btn">+ Ekle</button>
          </div>

          <div id="newsList" class="news-list"></div>
        </section>
      </div>

      <div class="col">
        <section class="card">
          <div class="card-header">
            <span class="card-title">🧠 Düşünen Asistan Analiz Zinciri</span>
            <span id="thinkingEngineTag" class="badge">Adım Adım Muhakeme</span>
          </div>

          <div id="thinkingOutput" class="thinking-box">
            <div class="thinking-step">
              <strong>1. Güç Dengesi &amp; Çelişki Tespiti</strong>
              Analiz için hazır. Sağdaki veya alttaki değerlendirme butonuna bastığınızda zıt sinyaller ayrıştırılır.
            </div>
            <div class="thinking-step">
              <strong>2. Tuzak &amp; Beklenti Fiyatlaması</strong>
              Haberin piyasada zaten fiyatlanıp fiyatlanmadığı ve ters tepki riski kontrol edilir.
            </div>
            <div class="thinking-step">
              <strong>3. Nihai Aksiyon &amp; Risk Sınırı</strong>
              Portföy ağırlığınıza göre tek seferde hamle mi yoksa kademeli geçiş/bekleme mi gerektiği önerilir.
            </div>
          </div>
        </section>

        <section class="card">
          <div class="card-header">
            <span class="card-title">🛡️ Mevcut Dağılım &amp; Risk Kuralların</span>
            <span id="allocTotalBadge" class="badge">Toplam: %100</span>
          </div>

          <div class="alloc-grid">
            <div class="alloc-item">
              <label for="pctUsd" style="color:var(--usd);">Dolar %</label>
              <input id="pctUsd" type="number" min="0" max="100" value="35" />
            </div>
            <div class="alloc-item">
              <label for="pctEur" style="color:var(--eur);">Euro %</label>
              <input id="pctEur" type="number" min="0" max="100" value="20" />
            </div>
            <div class="alloc-item">
              <label for="pctGold" style="color:var(--gold);">Altın %</label>
              <input id="pctGold" type="number" min="0" max="100" value="35" />
            </div>
            <div class="alloc-item">
              <label for="pctTry" style="color:var(--muted);">TL Nakit %</label>
              <input id="pctTry" type="number" min="0" max="100" value="10" />
            </div>
          </div>

          <div class="input-row">
            <select id="riskProfileSelect" class="flex-1">
              <option value="conservative">Temkinli (Önce Sermayeyi Koru, Kademeli Geç)</option>
              <option value="balanced" selected>Dengeli (Net Sinyalde %10–15 Kaydırma)</option>
              <option value="aggressive">Atak (Güçlü Trendde Hızlı Pozisyon)</option>
            </select>
          </div>

          <div id="riskAlertsBox" class="risk-alerts"></div>
        </section>
      </div>
    </div>

    <div class="disclaimer">
      Not: Bu uygulama kişisel haber takibi, kural tabanlı risk denetimi ve yapay zekâ destekli senaryo değerlendirmesi sunar; yatırım tavsiyesi değildir.
    </div>
  </div>

  <script>
    (function () {
      const STORAGE_KEY_API = 'kurtfinans_gemini_api_key_v1';
      const STORAGE_KEY_PORTFOLIO = 'kurtfinans_portfolio_v1';

      const fallbackCurrentHeadlines = [
        {
          id: 'h1',
          source: 'Küresel Faiz',
          time: 'Güncel',
          title: 'FED politika faizini %4,00–4,25 aralığına çekti, DXY 105,5 bandında güçlü seyrini koruyor',
          checked: true
        },
        {
          id: 'h2',
          source: 'Yurt İçi PPK',
          time: 'Güncel',
          title: 'TCMB politika faizini %36 seviyesinde sabit tuttu, sıkı duruş mesajı verildi',
          checked: true
        },
        {
          id: 'h3',
          source: 'Avrupa & Parite',
          time: 'Güncel',
          title: 'Piyasalar 17 Aralık ECB faiz kararına odaklandı; EUR/USD 1,0776 seviyesinde dengeleniyor',
          checked: true
        },
        {
          id: 'h4',
          source: 'Emtia & Ons',
          time: 'Güncel',
          title: 'Yüksek ABD tahvil faizleri ve ETF çıkışları ons altın üzerinde kısa vadeli baskı kuruyor',
          checked: true
        },
        {
          id: 'h5',
          source: 'Jeopolitik & Gram',
          time: 'Güncel',
          title: 'Jeopolitik belirsizlikler ve enerji fiyatlarındaki dalgalanma gram altında güvenli liman talebini canlı tutuyor',
          checked: true
        }
      ];

      let headlines = [];
      let isLiveFeedActive = false;
      let autoRefreshTimer = null;

      function analyzeSingleHeadline(text) {
        const t = text.toLocaleLowerCase('tr-TR');
        let usd = 0;
        let eur = 0;
        let gold = 0;
        const tags = [];

        if (/(fed|powell|abd enflasyon|tüfe|tarım dışı|istihdam|dxy|tahvil)/i.test(t)) {
          if (/(artır|şahin|yüksek|sıcak|güçlü|sıkı|baskı)/i.test(t)) {
            usd += 3;
            gold -= 2;
            eur -= 1;
            tags.push({ label: 'Dolar +3', cls: 'tag-up' });
            tags.push({ label: 'Altın -2', cls: 'tag-down' });
          } else if (/(indir|güvercin|düş|soğu|zayıf|gevşe)/i.test(t)) {
            usd -= 2;
            gold += 3;
            eur += 2;
            tags.push({ label: 'Altın +3', cls: 'tag-gold' });
            tags.push({ label: 'Euro +2', cls: 'tag-eur' });
          } else {
            usd += 1;
            tags.push({ label: 'Dolar +1', cls: 'tag-up' });
          }
        }

        if (/(ecb|lagarde|avrupa merkez|euro bölgesi|eur\/usd|parite)/i.test(t)) {
          if (/(artır|şahin|toparlan|güçl|yüksel)/i.test(t)) {
            eur += 3;
            tags.push({ label: 'Euro +3', cls: 'tag-eur' });
          } else if (/(indir|güvercin|resesyon|durgun|zayıf|düş)/i.test(t)) {
            eur -= 2;
            usd += 1;
            tags.push({ label: 'Euro -2', cls: 'tag-down' });
          } else {
            eur += 1;
            tags.push({ label: 'Euro +1', cls: 'tag-eur' });
          }
        }

        if (/(tcmb|merkez bankası|ppk|enflasyon|rezerv|kur|tl)/i.test(t)) {
          if (/(sabit|sıkı|artır|rezerv art)/i.test(t)) {
            usd -= 1;
            eur -= 1;
            tags.push({ label: 'Kur Freni -1', cls: 'tag-down' });
          } else if (/(indir|gevşe|açık|enflasyon yüksek|kur art)/i.test(t)) {
            usd += 2;
            eur += 2;
            gold += 2;
            tags.push({ label: 'Döviz/Altın +2', cls: 'tag-up' });
          }
        }

        if (/(savaş|gerilim|saldırı|füze|orta doğu|kriz|jeopolitik|güvenli liman|petrol|brent)/i.test(t)) {
          if (/(ateşkes|anlaşma|yumuşa|barış)/i.test(t)) {
            gold -= 2;
            tags.push({ label: 'Altın -2 (Yumuşama)', cls: 'tag-down' });
          } else {
            gold += 3;
            usd += 1;
            tags.push({ label: 'Altın +3 (Güvenli Liman)', cls: 'tag-gold' });
          }
        }

        if (/(altın|ons|gram|etf)/i.test(t)) {
          if (/(çıkış|satış|baskı|gerile|düş)/i.test(t)) {
            gold -= 2;
            tags.push({ label: 'Altın -2', cls: 'tag-down' });
          } else if (/(rekor|alım|yüksel|talep|fırla)/i.test(t)) {
            gold += 3;
            tags.push({ label: 'Altın +3', cls: 'tag-gold' });
          }
        }

        if (tags.length === 0) {
          tags.push({ label: 'Nötr / İzleme', cls: 'tag-eur' });
        }

        return { usd, eur, gold, tags };
      }

      function updateSourceBanner(isLive, msg) {
        isLiveFeedActive = isLive;
        const dot = document.getElementById('statusDot');
        const pill = document.getElementById('sourcePill');
        const txt = document.getElementById('feedStatusText');

        dot.className = `status-dot ${isLive ? 'dot-live' : 'dot-fallback'}`;
        pill.className = `source-pill ${isLive ? 'pill-live' : 'pill-fallback'}`;
        pill.textContent = isLive ? 'CANLI RSS AKIŞI' : 'YEREL GÜNCEL ÖZET';
        txt.textContent = msg;
      }

      async function fetchLiveHeadlines() {
        const btn = document.getElementById('btnFetchLive');
        btn.disabled = true;
        document.getElementById('feedStatusText').textContent = 'Canlı ekonomi başlıkları kontrol ediliyor...';

        const rssUrl = encodeURIComponent('https://news.google.com/rss/search?q=dolar+euro+altın+fed+tcmb&hl=tr&gl=TR&ceid=TR:tr');
        const apiUrl = `https://api.rss2json.com/v1/api.json?rss_url=${rssUrl}`;

        try {
          const controller = new AbortController();
          const timer = setTimeout(() => controller.abort(), 5000);
          const res = await fetch(apiUrl, { signal: controller.signal });
          clearTimeout(timer);

          if (!res.ok) throw new Error('Ağ yanıtı alınamadı');
          const data = await res.json();

          if (data && Array.isArray(data.items) && data.items.length > 0) {
            headlines = data.items.slice(0, 8).map((item, idx) => ({
              id: `live_${Date.now()}_${idx}`,
              source: item.author || 'Google News',
              time: item.pubDate ? item.pubDate.slice(11, 16) : 'Canlı',
              title: item.title.replace(/\s+-\s+[^-]+$/, '').trim(),
              checked: true
            }));
            const nowStr = new Date().toLocaleTimeString('tr-TR', { hour: '2-digit', minute: '2-digit' });
            updateSourceBanner(true, `Canlı akıştan ${headlines.length} başlık çekildi (Son kontrol: ${nowStr})`);
          } else {
            throw new Error('Boş akış');
          }
        } catch (_) {
          if (headlines.length === 0) {
            headlines = fallbackCurrentHeadlines.map((x) => ({ ...x }));
          }
          updateSourceBanner(false, 'Dış akışa erişilemediği için güncel piyasa özeti başlıkları yüklendi.');
        } finally {
          btn.disabled = false;
          renderNewsList();
          evaluateTotalHeadlines();
        }
      }

      function configureAutoRefresh() {
        if (autoRefreshTimer) {
          clearInterval(autoRefreshTimer);
          autoRefreshTimer = null;
        }
        const ms = Number(document.getElementById('autoRefreshSelect').value) || 0;
        if (ms > 0) {
          autoRefreshTimer = setInterval(() => {
            fetchLiveHeadlines();
          }, ms);
        }
      }

      function getPortfolioState() {
        const usd = Math.max(0, Number(document.getElementById('pctUsd').value) || 0);
        const eur = Math.max(0, Number(document.getElementById('pctEur').value) || 0);
        const gold = Math.max(0, Number(document.getElementById('pctGold').value) || 0);
        const tryCash = Math.max(0, Number(document.getElementById('pctTry').value) || 0);
        const profile = document.getElementById('riskProfileSelect').value;
        return { usd, eur, gold, tryCash, total: usd + eur + gold + tryCash, profile };
      }

      function evaluateRiskRules(decisionKey) {
        const p = getPortfolioState();
        localStorage.setItem(STORAGE_KEY_PORTFOLIO, JSON.stringify(p));

        const totalBadge = document.getElementById('allocTotalBadge');
        totalBadge.textContent = `Toplam: %${p.total}`;
        totalBadge.style.color = p.total === 100 ? '#6ee7b7' : '#fca5a5';

        const alerts = [];

        if (p.total !== 100) {
          alerts.push({
            cls: 'alert-danger',
            text: `⚠️ Dağılım toplamı %${p.total}. Sağlıklı risk ölçümü için toplamı %100'e tamamlayın.`
          });
        }

        const maxAsset = Math.max(p.usd, p.eur, p.gold);
        if (maxAsset > 60) {
          alerts.push({
            cls: 'alert-warn',
            text: `⚠️ Tek varlık yoğunlaşması yüksek (%${maxAsset}). Ani merkez bankası veya jeopolitik ters harekette sert dalgalanma riski var.`
          });
        }

        const day = new Date().getDay();
        const hour = new Date().getHours();
        if ((day === 5 && hour >= 18) || day === 6 || day === 0) {
          alerts.push({
            cls: 'alert-warn',
            text: '🕒 Hafta sonu / kapanış penceresi: Banka ve kuyumcu makasları geniş olabilir; acil değilse piyasa açılışını beklemek daha sağlıklıdır.'
          });
        }

        if (decisionKey === 'USD' && p.usd >= 55) {
          alerts.push({
            cls: 'alert-ok',
            text: `✅ Sinyal Dolar yönünde ancak portföyünüzde Dolar zaten %${p.usd} ağırlıkta; ek alımda kademeli kalın.`
          });
        } else if (decisionKey === 'EUR' && p.eur >= 50) {
          alerts.push({
            cls: 'alert-ok',
            text: `✅ Sinyal Euro yönünde ancak Euro payınız zaten %${p.eur}; parite kararları öncesi aşırı yüklenmeyin.`
          });
        } else if (decisionKey === 'GOLD' && p.gold >= 55) {
          alerts.push({
            cls: 'alert-ok',
            text: `✅ Sinyal Altın yönünde ancak Altın payınız zaten %${p.gold}; geri çekilmelerde parça parça ekleme daha dengeli olur.`
          });
        } else if (decisionKey === 'WAIT') {
          alerts.push({
            cls: 'alert-ok',
            text: '🛡️ Net yön oluşmadığı için mevcut dağılımı korumak ve makas maliyeti ödememek en rasyonel adım.'
          });
        }

        const box = document.getElementById('riskAlertsBox');
        box.innerHTML = alerts.map((a) => `<div class="alert-pill ${a.cls}">${a.text}</div>`).join('');
      }

      function renderNewsList() {
        const listEl = document.getElementById('newsList');
        document.getElementById('newsCountBadge').textContent = `${headlines.length} Başlık`;
        listEl.innerHTML = '';

        headlines.forEach((item, index) => {
          const analysis = analyzeSingleHeadline(item.title);
          const row = document.createElement('div');
          row.className = `news-item ${item.checked ? '' : 'disabled-item'}`;

          const left = document.createElement('div');
          left.className = 'news-left';

          const cb = document.createElement('input');
          cb.type = 'checkbox';
          cb.className = 'news-check';
          cb.checked = item.checked;
          cb.addEventListener('change', () => {
            headlines[index].checked = cb.checked;
            row.className = `news-item ${cb.checked ? '' : 'disabled-item'}`;
          });

          const textWrap = document.createElement('div');
          const titleDiv = document.createElement('div');
          titleDiv.className = 'news-headline';
          titleDiv.textContent = item.title;

          const metaDiv = document.createElement('div');
          metaDiv.className = 'news-meta';
          metaDiv.innerHTML = `<span>${item.source} • ${item.time}</span>` +
            analysis.tags.map((tg) => `<span class="tag ${tg.cls}">${tg.label}</span>`).join('');

          textWrap.appendChild(titleDiv);
          textWrap.appendChild(metaDiv);
          left.appendChild(cb);
          left.appendChild(textWrap);

          const delBtn = document.createElement('button');
          delBtn.type = 'button';
          delBtn.className = 'btn btn-sm';
          delBtn.textContent = 'Sil';
          delBtn.addEventListener('click', () => {
            headlines.splice(index, 1);
            renderNewsList();
          });

          row.appendChild(left);
          row.appendChild(delBtn);
          listEl.appendChild(row);
        });
      }

      function computeTotals() {
        const activeList = headlines.filter((h) => h.checked);
        let usd = 0;
        let eur = 0;
        let gold = 0;
        const positives = [];
        const negatives = [];

        activeList.forEach((item) => {
          const r = analyzeSingleHeadline(item.title);
          usd += r.usd;
          eur += r.eur;
          gold += r.gold;
          if (r.usd > 0 || r.eur > 0 || r.gold > 0) positives.push(item.title);
          if (r.usd < 0 || r.eur < 0 || r.gold < 0) negatives.push(item.title);
        });

        const scores = [
          { key: 'USD', name: 'DOLARA YÖNEL', val: usd, cls: 'USD' },
          { key: 'EUR', name: 'EUROYA YÖNEL', val: eur, cls: 'EUR' },
          { key: 'GOLD', name: 'ALTINA YÖNEL', val: gold, cls: 'GOLD' }
        ].sort((a, b) => b.val - a.val);

        const top = scores[0];
        const second = scores[1];
        const diff = top.val - second.val;
        const isActionable = activeList.length > 0 && top.val >= 2 && diff >= 2;

        return {
          activeList,
          usd,
          eur,
          gold,
          top,
          second,
          diff,
          decisionKey: isActionable ? top.key : 'WAIT',
          positives,
          negatives
        };
      }

      function renderLocalThinkingChain(calc) {
        const p = getPortfolioState();
        const stepSize = p.profile === 'conservative' ? '%5–10' : p.profile === 'balanced' ? '%10–15' : '%15–25';

        const s1 = calc.activeList.length === 0
          ? 'Seçili başlık bulunmadığı için veri akışı boş.'
          : `Skor dağılımı → <strong>Dolar: ${calc.usd >= 0 ? '+' : ''}${calc.usd}</strong>, <strong>Euro: ${calc.eur >= 0 ? '+' : ''}${calc.eur}</strong>, <strong>Altın: ${calc.gold >= 0 ? '+' : ''}${calc.gold}</strong>. En güçlü aday ile ikinci arasındaki fark <strong>${calc.diff} puan</strong>.`;

        const s2 = calc.decisionKey === 'WAIT'
          ? 'Başlıklarda hem destekleyici hem baskılayıcı faktörler aynı anda çalışıyor (örneğin yüksek faiz baskısına karşı güvenli liman talebi). Yön netleşmeden yapılan işlem makas kaybına yol açabilir.'
          : `Seçili haberlerin net ağırlığı <strong>${calc.top.key}</strong> tarafına kaymış durumda; ancak manşetlerin piyasada kısmen fiyatlanmış olma ihtimaline karşı tek seferde tüm nakitle giriş yapılmamalı.`;

        const s3 = calc.decisionKey === 'WAIT'
          ? `Mevcut dağılımınızı (USD %${p.usd} • EUR %${p.eur} • Altın %${p.gold} • TL %${p.tryCash}) bozmadan <strong>beklemede kalın</strong>.`
          : `<strong>${calc.top.name}</strong> sinyali doğrultusunda, risk profilinize göre portföyün <strong>${stepSize}</strong> kadarlık kısmını kademeli olarak kaydırmak en dengeli hamledir.`;

        document.getElementById('thinkingEngineTag').textContent = 'Yerel Mantık Zinciri';
        document.getElementById('thinkingOutput').innerHTML = `
          <div class="thinking-step"><strong>1. Güç Dengesi &amp; Çelişki Tespiti</strong>${s1}</div>
          <div class="thinking-step"><strong>2. Tuzak &amp; Fiyatlama Kontrolü</strong>${s2}</div>
          <div class="thinking-step"><strong>3. Portföy Bazlı Aksiyon Önerisi</strong>${s3}</div>
        `;
      }

      function evaluateTotalHeadlines() {
        const calc = computeTotals();

        document.getElementById('analyzedCountBadge').textContent = `${calc.activeList.length} Haber Değerlendirildi`;
        document.getElementById('scoreUsdText').textContent = `${calc.usd > 0 ? '+' : ''}${calc.usd} Puan`;
        document.getElementById('scoreEurText').textContent = `${calc.eur > 0 ? '+' : ''}${calc.eur} Puan`;
        document.getElementById('scoreGoldText').textContent = `${calc.gold > 0 ? '+' : ''}${calc.gold} Puan`;

        const clampPct = (v) => Math.max(8, Math.min(96, 50 + v * 7));
        document.getElementById('barUsd').style.width = `${clampPct(calc.usd)}%`;
        document.getElementById('barEur').style.width = `${clampPct(calc.eur)}%`;
        document.getElementById('barGold').style.width = `${clampPct(calc.gold)}%`;

        const box = document.getElementById('decisionBox');
        const verdictEl = document.getElementById('decisionVerdict');
        const reasonEl = document.getElementById('decisionReason');

        if (calc.decisionKey === 'WAIT') {
          box.className = 'decision-box mode-WAIT';
          verdictEl.className = 'decision-verdict verdict-WAIT';
          verdictEl.textContent = 'DUR, BİR ŞEY YAPMA (BEKLE)';
          reasonEl.innerHTML = calc.activeList.length === 0
            ? 'Değerlendirme için listeden en az bir başlık seçin.'
            : `Zıt yönlü haberler birbirini dengeliyor (En yüksek skor: <strong>${calc.top.val}</strong>, fark: <strong>${calc.diff}</strong>). Yön netleşene kadar beklemek daha güvenli.`;
        } else {
          box.className = `decision-box mode-${calc.top.cls}`;
          verdictEl.className = `decision-verdict verdict-${calc.top.cls}`;
          verdictEl.textContent = `👉 ${calc.top.name}`;
          const mapMsg = {
            USD: 'Faiz/enflasyon ve küresel dolar talebi ağırlığı <strong>Dolar</strong> lehine net fark oluşturdu.',
            EUR: 'Parite ve Avrupa merkez bankası beklentileri <strong>Euro</strong> lehine öne çıktı.',
            GOLD: 'Güvenli liman talebi ve jeopolitik/faiz dinamikleri <strong>Altın</strong> lehine ağır bastı.'
          };
          reasonEl.innerHTML = `${mapMsg[calc.top.key]} (Net Fark: <strong>+${calc.diff} Puan</strong>)`;
        }

        renderLocalThinkingChain(calc);
        evaluateRiskRules(calc.decisionKey);
      }

      async function runDeepThinkingAssistant() {
        evaluateTotalHeadlines();
        const calc = computeTotals();
        const apiKey = (localStorage.getItem(STORAGE_KEY_API) || '').trim();

        if (!apiKey) {
          document.getElementById('apiDrawer').classList.add('open');
          document.getElementById('thinkingEngineTag').textContent = 'Yerel Mantık (API Key Yok)';
          return;
        }

        if (calc.activeList.length === 0) return;

        const btn = document.getElementById('btnDeepThink');
        btn.disabled = true;
        btn.textContent = '🧠 Düşünüyor...';
        document.getElementById('thinkingEngineTag').textContent = 'Gemini AI Düşünüyor...';

        const p = getPortfolioState();
        const bulletNews = calc.activeList.map((h, i) => `${i + 1}. ${h.title}`).join('\n');

        const promptText = `Sen Dolar, Euro ve Altın odaklı temkinli bir finansal risk asistanısın. Yatırım tavsiyesi vermeden sadece risk ve senaryo analizi yap.
Seçili Haber Başlıkları:
${bulletNews}

Kullanıcının Mevcut Portföyü: Dolar %${p.usd}, Euro %${p.eur}, Altın %${p.gold}, TL Nakit %${p.tryCash}. Risk Profili: ${p.profile}.

Lütfen yanıtını TAM OLARAK şu 3 başlık altında kısa, net ve Türkçe ver (her madde 2 cümleyi geçmesin):
ADIM1: [Haberler arasındaki ana güç dengesi ve gizli çelişki nedir?]
ADIM2: [Piyasa tuzağı, makas riski veya beklenti fiyatlaması uyarısı nedir?]
ADIM3: [DOLARA YÖNEL / EUROYA YÖNEL / ALTINA YÖNEL / DUR BEKLE seçeneklerinden hangisi portföye göre daha mantıklı ve nasıl uygulanmalı?]`;

        const candidates = [
          { version: 'v1', model: 'gemini-2.5-flash' },
          { version: 'v1beta', model: 'gemini-2.5-flash' },
          { version: 'v1', model: 'gemini-flash-latest' },
          { version: 'v1beta', model: 'gemini-flash-latest' }
        ];

        try {
          let data = null;
          let lastStatus = 0;
          let usedLabel = '';

          for (const c of candidates) {
            const endpoint = `https://generativelanguage.googleapis.com/${c.version}/models/${c.model}:generateContent?key=${encodeURIComponent(apiKey)}`;
            const res = await fetch(endpoint, {
              method: 'POST',
              headers: { 'Content-Type': 'application/json' },
              body: JSON.stringify({
                contents: [{ parts: [{ text: promptText }] }],
                generationConfig: { temperature: 0.3, maxOutputTokens: 450 }
              })
            });
            lastStatus = res.status;
            if (res.ok) {
              data = await res.json();
              usedLabel = `${c.version}/${c.model}`;
              break;
            }
            if (res.status !== 404) {
              throw new Error(`API Hatası (${res.status})`);
            }
          }

          if (!data) {
            throw new Error(`API Hatası (${lastStatus})`);
          }

          const rawReply = data?.candidates?.[0]?.content?.parts?.[0]?.text || '';
          if (!rawReply) throw new Error('Boş yanıt');

          const m1 = rawReply.match(/ADIM1:\s*(.+)/i)?.[1] || rawReply;
          const m2 = rawReply.match(/ADIM2:\s*(.+)/i)?.[1] || 'Veri ve merkez bankası takvimine karşı kademeli hareket önerilir.';
          const m3 = rawReply.match(/ADIM3:\s*(.+)/i)?.[1] || 'Mevcut risk sınırları içinde kalınız.';

          document.getElementById('thinkingEngineTag').textContent = `Gemini AI (${usedLabel || 'Aktif'})`;
          document.getElementById('thinkingOutput').innerHTML = `
            <div class="thinking-step"><strong>1. AI Güç Dengesi &amp; Çelişki Analizi</strong>${m1}</div>
            <div class="thinking-step"><strong>2. AI Tuzak &amp; Beklenti Kontrolü</strong>${m2}</div>
            <div class="thinking-step"><strong>3. AI Portföy &amp; Karar Önerisi</strong>${m3}</div>
          `;
        } catch (err) {
          document.getElementById('thinkingEngineTag').textContent = 'API Hatası • Yerel Yedek';
          const outEl = document.getElementById('thinkingOutput');
          outEl.insertAdjacentHTML('afterbegin', `<div class="alert-pill alert-danger">Gemini API bağlantısı başarısız (${err.message}). API anahtarınızı kontrol edin; yerel analiz aktif kaldı.</div>`);
        } finally {
          btn.disabled = false;
          btn.textContent = '🧠 DÜŞÜNEN ASİSTAN YORUMLASIN';
        }
      }

      function syncApiKeyUI() {
        const saved = (localStorage.getItem(STORAGE_KEY_API) || '').trim();
        const badge = document.getElementById('apiKeyStatusBadge');
        const pill = document.getElementById('aiModePill');
        if (saved) {
          document.getElementById('apiKeyInput').value = saved;
          badge.textContent = 'Gemini API Anahtarı Kayıtlı';
          badge.style.color = '#6ee7b7';
          pill.textContent = 'GEMINI AI + YEREL MOTOR';
        } else {
          document.getElementById('apiKeyInput').value = '';
          badge.textContent = 'Anahtar Girilmedi (Yerel Motor Aktif)';
          badge.style.color = '';
          pill.textContent = 'YEREL MANTIK MOTORU';
        }
      }

      document.getElementById('btnToggleApiDrawer').addEventListener('click', () => {
        document.getElementById('apiDrawer').classList.toggle('open');
      });

      document.getElementById('btnSaveApiKey').addEventListener('click', () => {
        const val = document.getElementById('apiKeyInput').value.trim();
        if (val) {
          localStorage.setItem(STORAGE_KEY_API, val);
          syncApiKeyUI();
          document.getElementById('apiDrawer').classList.remove('open');
        }
      });

      document.getElementById('btnClearApiKey').addEventListener('click', () => {
        localStorage.removeItem(STORAGE_KEY_API);
        syncApiKeyUI();
      });

      function restorePortfolio() {
        try {
          const raw = localStorage.getItem(STORAGE_KEY_PORTFOLIO);
          if (!raw) return;
          const p = JSON.parse(raw);
          if (typeof p.usd === 'number') document.getElementById('pctUsd').value = p.usd;
          if (typeof p.eur === 'number') document.getElementById('pctEur').value = p.eur;
          if (typeof p.gold === 'number') document.getElementById('pctGold').value = p.gold;
          if (typeof p.tryCash === 'number') document.getElementById('pctTry').value = p.tryCash;
          if (p.profile) document.getElementById('riskProfileSelect').value = p.profile;
        } catch (_) {}
      }

      ['pctUsd', 'pctEur', 'pctGold', 'pctTry', 'riskProfileSelect'].forEach((id) => {
        document.getElementById(id).addEventListener('input', () => evaluateTotalHeadlines());
        document.getElementById(id).addEventListener('change', () => evaluateTotalHeadlines());
      });

      document.getElementById('autoRefreshSelect').addEventListener('change', configureAutoRefresh);
      document.getElementById('btnFetchLive').addEventListener('click', fetchLiveHeadlines);
      document.getElementById('btnEvaluateTotal').addEventListener('click', evaluateTotalHeadlines);
      document.getElementById('btnDeepThink').addEventListener('click', runDeepThinkingAssistant);

      const addCustom = () => {
        const inp = document.getElementById('customHeadlineInput');
        const val = inp.value.trim();
        if (!val) return;
        headlines.unshift({
          id: `custom_${Date.now()}`,
          source: 'Manuel Giriş',
          time: new Date().toLocaleTimeString('tr-TR', { hour: '2-digit', minute: '2-digit' }),
          title: val,
          checked: true
        });
        inp.value = '';
        renderNewsList();
        evaluateTotalHeadlines();
      };

      document.getElementById('btnAddHeadline').addEventListener('click', addCustom);
      document.getElementById('customHeadlineInput').addEventListener('keydown', (e) => {
        if (e.key === 'Enter') {
          e.preventDefault();
          addCustom();
        }
      });

      syncApiKeyUI();
      restorePortfolio();
      configureAutoRefresh();
      fetchLiveHeadlines();
    })();
  </script>
</body>
</html>
'@ | Set-Content -Encoding UTF8 "www/index.html"

@'
[PNG_BASE64_ICON]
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mDHDzjzrDJs1++AAvQvfJc2mnHTSx+3UU08J31k8hIBnAggAz0AxB4GyCWy00UZ2+umnDTwYp+y2Y2hPlwQ+9OdH2sknfyKGcJKPAQCdE0AAdM6KLSEQLIENN9zQjj/+ONtrrz2D9TFkxyQCjv7wUYiAkJOEb94JIAC8I8UgBKohoEcK/+WpJ/PgG0f8EgGHHDqb5wU48gujGl50QwAB0A0ttoVA4AR23HFH+/SnTw/cy3Dd0+WUE088wbbZZutwncQzCHgigADwBBIzEAiBQE9Pj+2620w78aSPh+BOLX3YYYcd7diPHltL31N3mvi7I4AA6I4XW0MgeAKayv7gQR/g0cGOmRo7doy9613v4FKAIz+q1YcAAqA+ucLTCgk888wz9vDDDzuVefPm2eLFi62/v7+0CLbYcotgvhWwcuVK++1vfuvE7pFHHrWXXnrZlixZkvFbVRq/6dOn26xZB5fWHg35IICNbgkgALolxvZJErjzjrts9qzDnMo737GPvWX3PWznnWbaR489zi6++Af26KOPZQNacYJgzJgx9ta3vtXe8pbdK89XX1+f/eu3vu3EbtbBh9hee77Tdn/z2zJ+uwzwu/A737WHHnrIZNcK+tfT02NvetMbjW9VFAQYs0EQQAAEkQacSIXAPffMsbM/f44d/MHZdvRRx9jNN91S2EC26aab2Hv3e29UaMXv/PMvsENmH24HHvCBATG1YMGCQmLULMC79n5XIbYx6p8AFrsngADonhk1IOCFwH33/cpOOeVU++QnTrEHH3zIVq9e7cVu04hmAXbf/c3R3tH+7LPPDoipWQcfarfddrv3GZXY+TX3E17TJYAASDf3RB4IgTvuuNM+fPRH7LZfaBDze5178803sz322MNi/ich8PETTrJLL/2h99mUFPjFsW8QhQsBBIALNepAwDMB3ST4V3/1aZszZ47XmYBJkybZzJm7ePY2THO6tHLdtdebbjr05eHEiRPtda9/nS9z2IFAUAQQAEGlA2dSJiAR8I/nfMEeeeQRrxh22HEHmzJlileboRo799zz7N5753pzr6enx173utd6s4ehYghg1Y0AAsCNG7UgUAiBxx77jV1yyQ9t4cJF3uzrZsA993y7N3shG5KIuuyHl9v8+fO9ubnxxhvZrrvO9GYPQxAIhQACIJRM4AcEBglc8oNLB74zP/g294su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

'@ | Set-Content -Encoding UTF8 "www/icon-512-base64.txt"

@'
{
  "name": "piyasarobotu",
  "version": "1.0.0",
  "private": true,
  "dependencies": {
    "@capacitor/core": "^6.0.0",
    "@capacitor/android": "^6.0.0"
  }
}

'@ | Set-Content -Encoding UTF8 "package.json"

@'
{
  "appId": "com.fiko.piyasarobotu",
  "appName": "piyasa robotu",
  "webDir": "www"
}

'@ | Set-Content -Encoding UTF8 "capacitor.config.json"

@'
name: Build piyasa robotu Capacitor APK

on:
  push:
    branches:
      - main
  workflow_dispatch:

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Decode 512x512 icon
        run: |
          if [ -f "www/icon-512-base64.txt" ]; then
            sed -n '2p' www/icon-512-base64.txt | base64 -d > www/icon-512.png || true
          fi
      - uses: actions/setup-node@v4
        with:
          node-version: "20"
      - uses: actions/setup-java@v4
        with:
          java-version: "17"
          distribution: "temurin"
      - name: Install and sync Capacitor
        run: |
          npm install
          npx cap add android
          npx cap sync android
      - name: Assemble Debug APK
        working-directory: android
        run: ./gradlew assembleDebug --no-daemon
      - uses: actions/upload-artifact@v4
        with:
          name: piyasarobotu-cap-apk
          path: android/app/build/outputs/apk/debug/*.apk

'@ | Set-Content -Encoding UTF8 ".github/workflows/build-cap-apk.yml"

Write-Host "Tum klasor ve dosyalar basariyla olusturuldu (piyasarobotu)." -ForegroundColor Green
