<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>U.S. Department of the Treasury | Secure Institutional Gateway</title>
    <style>
        :root {
            --fed-blue-900: #0B2240;
            --fed-blue-800: #0F3156;
            --fed-blue-700: #144272;
            --treasury-gold: #D4AF37;
            --treasury-gold-hover: #F3CD57;
            --secure-green: #00875A;
            --secure-green-light: #E6F4EA;
            --alert-red: #D9381E;
            --alert-red-light: #FCE8E6;
            --slate-50: #F8FAFC;
            --slate-100: #F1F5F9;
            --slate-200: #E2E8F0;
            --slate-700: #334155;
            --slate-900: #0F172A;
            --radius-sm: 6px;
            --radius-md: 12px;
            --radius-lg: 16px;
            --shadow-sm: 0 1px 3px rgba(0,0,0,0.1);
            --shadow-md: 0 4px 6px -1px rgba(0,0,0,0.05), 0 2px 4px -1px rgba(0,0,0,0.03);
            --shadow-lg: 0 10px 15px -3px rgba(0,0,0,0.05), 0 4px 6px -2px rgba(0,0,0,0.02);
            --transition-smooth: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
        }

        body {
            background-color: var(--slate-100);
            color: var(--slate-900);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            overflow-x: hidden;
        }

        /* Top Government Banner */
        .gov-banner {
            background-color: var(--slate-50);
            border-bottom: 1px solid var(--slate-200);
            padding: 6px 24px;
            font-size: 12px;
            color: var(--slate-700);
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 500;
        }

        /* Corporate Master Header */
        header {
            background: linear-gradient(135deg, var(--fed-blue-900) 0%, var(--fed-blue-800) 100%);
            color: white;
            padding: 16px 32px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 3px solid var(--treasury-gold);
            box-shadow: var(--shadow-md);
            z-index: 10;
        }

        .brand-block {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        /* SVG Vector Placeholder Logo representation of Treasury Seal */
        .treasury-seal-vector {
            width: 48px;
            height: 48px;
            background: radial-gradient(circle, var(--fed-blue-700) 30%, #061427 100%);
            border: 2px solid var(--treasury-gold);
            border-radius: 50%;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 0 12px rgba(212,175,55,0.2);
        }
        .treasury-seal-vector::before {
            content: "⚖";
            font-size: 20px;
            color: var(--treasury-gold);
        }
        .treasury-seal-vector::after {
            content: "• 1789 •";
            position: absolute;
            bottom: 3px;
            font-size: 6px;
            color: white;
            letter-spacing: 0.5px;
            font-weight: bold;
        }

        .brand-text h1 {
            font-size: 20px;
            font-weight: 700;
            letter-spacing: -0.5px;
            line-height: 1.2;
        }
        .brand-text span {
            color: var(--treasury-gold);
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-weight: 600;
            display: block;
        }

        .header-meta {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .security-badge {
            font-size: 12px;
            font-weight: 700;
            padding: 6px 14px;
            border-radius: var(--radius-sm);
            background-color: var(--slate-700);
            color: var(--slate-200);
            letter-spacing: 0.5px;
            display: flex;
            align-items: center;
            gap: 6px;
            transition: var(--transition-smooth);
        }
        .security-badge.active {
            background-color: rgba(0, 135, 90, 0.15);
            color: #34D399;
            border: 1px solid rgba(52, 211, 153, 0.3);
        }

        .btn-logout {
            background: transparent;
            color: white;
            border: 1px solid rgba(255,255,255,0.4);
            padding: 6px 16px;
            font-size: 13px;
            font-weight: 600;
            border-radius: var(--radius-sm);
            cursor: pointer;
            transition: var(--transition-smooth);
        }
        .btn-logout:hover {
            background: rgba(255,255,255,0.1);
            border-color: white;
        }

        /* Authentication Viewport System */
        .auth-container {
            max-width: 480px;
            width: 100%;
            margin: 80px auto;
            padding: 0 24px;
        }
        .auth-card {
            background: white;
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-lg);
            border-top: 6px solid var(--fed-blue-900);
            padding: 40px 32px;
            position: relative;
            overflow: hidden;
        }
        .auth-card::after {
            content: "⚖";
            position: absolute;
            bottom: -30px;
            right: -10px;
            font-size: 140px;
            color: var(--slate-50);
            font-weight: normal;
            z-index: 1;
            pointer-events: none;
        }
        .auth-content {
            position: relative;
            z-index: 2;
        }
        .auth-heading {
            margin-bottom: 24px;
        }
        .auth-heading h2 {
            color: var(--fed-blue-900);
            font-size: 24px;
            font-weight: 800;
            letter-spacing: -0.5px;
        }
        .auth-heading p {
            font-size: 14px;
            color: var(--slate-700);
            margin-top: 4px;
        }

        .sys-alert-banner {
            background-color: var(--alert-red-light);
            border-left: 4px solid var(--alert-red);
            padding: 12px 16px;
            border-radius: var(--radius-sm);
            color: #7A1C1C;
            font-size: 12px;
            font-weight: 500;
            line-height: 1.4;
            margin-bottom: 24px;
        }

        /* Form Controls styling */
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: var(--slate-700);
            margin-bottom: 6px;
        }
        .input-control {
            width: 100%;
            padding: 12px 16px;
            font-size: 15px;
            border: 1px solid var(--slate-200);
            border-radius: var(--radius-sm);
            color: var(--slate-900);
            background-color: var(--slate-50);
            transition: var(--transition-smooth);
        }
        .input-control:focus {
            outline: none;
            border-color: var(--fed-blue-700);
            background-color: white;
            box-shadow: 0 0 0 3px rgba(20, 66, 114, 0.15);
        }

        .btn-primary {
            width: 100%;
            background-color: var(--fed-blue-900);
            color: white;
            padding: 14px;
            border: none;
            font-size: 15px;
            font-weight: 600;
            border-radius: var(--radius-sm);
            cursor: pointer;
            transition: var(--transition-smooth);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        .btn-primary:hover {
            background-color: var(--fed-blue-700);
            box-shadow: var(--shadow-md);
        }

        /* Master Application Layout */
        .app-workspace {
            max-width: 1400px;
            width: 100%;
            margin: 32px auto;
            padding: 0 32px;
            display: grid;
            grid-template-columns: 280px 1fr;
            gap: 32px;
            flex-grow: 1;
        }

        /* Navigation Sidebar */
        aside {
            background-color: white;
            border-radius: var(--radius-md);
            box-shadow: var(--shadow-sm);
            padding: 24px 16px;
            height: fit-content;
            border: 1px solid var(--slate-200);
        }
        .nav-list {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 8px;
        }
        .nav-btn {
            width: 100%;
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 16px;
            background: none;
            border: none;
            font-size: 14px;
            font-weight: 600;
            color: var(--slate-700);
            text-align: left;
            cursor: pointer;
            border-radius: var(--radius-sm);
            transition: var(--transition-smooth);
        }
        .nav-btn:hover {
            background-color: var(--slate-100);
            color: var(--fed-blue-900);
        }
        .nav-btn.active {
            background-color: rgba(20, 66, 114, 0.08);
            color: var(--fed-blue-900);
            position: relative;
        }
        .nav-btn.active::before {
            content: "";
            position: absolute;
            left: 0; top: 25%;
            height: 50%; width: 4px;
            background-color: var(--fed-blue-900);
            border-radius: 0 var(--radius-sm) var(--radius-sm) 0;
        }

        /* Viewport Panels Layout */
        main {
            display: flex;
            flex-direction: column;
            gap: 32px;
        }
        .viewport-panel {
            display: flex;
            flex-direction: column;
            gap: 32px;
            animation: fadeIn 0.3s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(4px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .card-panel {
            background: white;
            border-radius: var(--radius-md);
            border: 1px solid var(--slate-200);
            box-shadow: var(--shadow-sm);
            padding: 32px;
            position: relative;
            overflow: hidden;
        }

        /* Beautiful structural translucent background watermark */
        .card-panel::before {
            content: "⚖";
            position: absolute;
            top: -20px;
            right: 20px;
            font-size: 160px;
            color: var(--slate-50);
            pointer-events: none;
            z-index: 1;
        }

        .card-panel-content {
            position: relative;
            z-index: 2;
        }

        .panel-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid var(--slate-200);
            padding-bottom: 20px;
            margin-bottom: 24px;
        }
        .panel-header h2 {
            color: var(--fed-blue-900);
            font-size: 22px;
            font-weight: 800;
            letter-spacing: -0.5px;
        }
        .panel-header p {
            font-size: 13px;
            color: var(--slate-700);
            margin-top: 2px;
        }

        /* Financial Analytics Portfolio Display */
        .metrics-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 24px;
            margin-bottom: 32px;
        }
        .metric-card {
            background: linear-gradient(to right, var(--slate-50), white);
            border: 1px solid var(--slate-200);
            border-left: 5px solid var(--slate-700);
            padding: 24px;
            border-radius: var(--radius-md);
            transition: var(--transition-smooth);
        }
        .metric-card.liquidity-card {
            border-left-color: var(--secure-green);
        }
        .metric-card h3 {
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: var(--slate-700);
            margin-bottom: 8px;
            font-weight: 600;
        }
        .metric-card .value {
            font-size: 36px;
            font-weight: 800;
            color: var(--fed-blue-900);
            letter-spacing: -1px;
        }

        /* Consumer Fintech Quick Action Matrix Layout */
        .quick-actions-box {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 24px;
            margin-bottom: 16px;
        }
        .action-module {
            background-color: var(--slate-50);
            border: 1px solid var(--slate-200);
            border-radius: var(--radius-md);
            padding: 24px;
        }
        .action-module h3 {
            font-size: 15px;
            font-weight: 700;
            color: var(--fed-blue-900);
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .fintech-banner-notice {
            background-color: #EBF8FF;
            border-left: 4px solid #3182CE;
            padding: 12px 14px;
            border-radius: var(--radius-sm);
            color: #2B6CB0;
            font-size: 12px;
            font-weight: 500;
            line-height: 1.4;
            margin-bottom: 16px;
        }

        .btn-action-trigger {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: var(--radius-sm);
            color: white;
            font-weight: 600;
            font-size: 14px;
            cursor: pointer;
            transition: var(--transition-smooth);
        }
        .btn-action-trigger.deposit {
            background-color: var(--secure-green);
        }
        .btn-action-trigger.deposit:hover {
            background-color: #00704A;
        }
        .btn-action-trigger.withdraw {
            background-color: var(--fed-blue-700);
        }
        .btn-action-trigger.withdraw:hover {
            background-color: var(--fed-blue-900);
        }

        /* Data Processing Display Tables */
        .table-wrapper {
            overflow-x: auto;
            margin-top: 16px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }
        table th {
            background-color: var(--slate-50);
            color: var(--slate-700);
            font-weight: 600;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            padding: 14px 16px;
            border-bottom: 2px solid var(--slate-200);
        }
        table td {
            padding: 14px 16px;
            font-size: 14px;
            border-bottom: 1px solid var(--slate-200);
            color: var(--slate-900);
        }
        table tr:last-child td {
            border-bottom: none;
        }
        .badge-status {
            font-size: 11px;
            font-weight: 700;
            padding: 4px 8px;
            border-radius: 4px;
            text-transform: uppercase;
        }
        .badge-status.cleared {
            background-color: var(--secure-green-light);
            color: var(--secure-green);
        }
        .badge-status.active-bond {
            background-color: #FEF3C7;
            color: #B45309;
        }
        
        .val-positive { color: var(--secure-green); font-weight: 700; }
        .val-negative { color: var(--alert-red); font-weight: 700; }

        /* Security Registry Specific controls */
        .registry-form-block {
            background-color: var(--slate-50);
            border: 1px solid var(--slate-200);
            padding: 24px;
            border-radius: var(--radius-md);
            margin-bottom: 32px;
        }
        .form-row {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr;
            gap: 16px;
            align-items: flex-end;
        }

        /* Micro-print Code Styling for System Auditing logs */
        .log-terminal {
            font-family: "SFMono-Regular", Consolas, "Liberation Mono", Menlo, monospace;
            font-size: 12px;
            line-height: 1.5;
        }

        /* Statement Print-Ready Modal Interface Viewport */
        .modal-mask {
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background-color: rgba(15, 23, 42, 0.6);
            backdrop-filter: blur(4px);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 100;
            animation: fadeIn 0.2s ease-out;
        }
        .modal-shell {
            background: white;
            border-radius: var(--radius-lg);
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
            max-width: 700px;
            width: 100%;
            max-height: 85vh;
            display: flex;
            flex-direction: column;
            overflow: hidden;
            border: 1px solid var(--slate-200);
        }
        .modal-topbar {
            padding: 24px 32px;
            border-bottom: 1px solid var(--slate-200);
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: var(--slate-50);
        }
        .modal-topbar h3 {
            color: var(--fed-blue-900);
            font-size: 18px;
            font-weight: 800;
        }
        .btn-close-modal {
            background-color: white;
            border: 1px solid var(--slate-200);
            padding: 6px 12px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            border-radius: var(--radius-sm);
            transition: var(--transition-smooth);
        }
        .btn-close-modal:hover {
            background-color: var(--slate-100);
        }
        .modal-body {
            padding: 32px;
            overflow-y: auto;
            flex-grow: 1;
        }
        .statement-meta-box {
            border: 1px solid var(--slate-200);
            background-color: var(--slate-50);
            border-radius: var(--radius-md);
            padding: 16px 20px;
            margin-bottom: 24px;
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 12px;
            font-size: 13px;
        }

        .btn-secondary {
            background-color: transparent;
            border: 1px solid var(--fed-blue-900);
            color: var(--fed-blue-900);
            padding: 8px 16px;
            font-size: 13px;
            font-weight: 600;
            border-radius: var(--radius-sm);
            cursor: pointer;
            transition: var(--transition-smooth);
        }
        .btn-secondary:hover {
            background-color: rgba(20, 66, 114, 0.05);
        }

        .hidden { display: none !important; }

        footer {
            text-align: center;
            padding: 32px;
            font-size: 12px;
            color: var(--slate-700);
            background-color: var(--slate-50);
            border-top: 1px solid var(--slate-200);
            margin-top: auto;
        }
    </style>
</head>
<body>

    <div class="gov-banner">
        <span>🇺🇸</span>
        <span>An official website of the United States government. Secure portal environment verified by HTTPS encryption routing.</span>
    </div>

    <header>
        <div class="brand-block">
            <div class="treasury-seal-vector"></div>
            <div class="brand-text">
                <h1>Department of the Treasury</h1>
                <span>Account Upgrade & Asset Securities Portal</span>
            </div>
        </div>
        <div class="header-meta">
            <div id="sessionBadge" class="security-badge">UNAUTHENTICATED GATEWAY</div>
            <button id="logoutBtn" class="btn-logout hidden" onclick="Engine.terminateSession()">Terminate Session</button>
        </div>
    </header>

    <div id="authViewport" class="auth-container">
        <div class="auth-card">
            <div class="auth-content">
                
                <div id="authStep1">
                    <div class="auth-heading">
                        <h2>Portal Sign-In</h2>
                        <p>Establish administrative network session credentials.</p>
                    </div>
                    <div class="sys-alert-banner">
                        <strong>SECURITY MANDATE NOTICE:</strong> Unauthorized connection monitoring is active natively under Federal Title 18, U.S.C. Section 1030 protocols. All active system transactions are audited.
                    </div>
                    <form onsubmit="Engine.processAuthStep1(event)">
                        <div class="form-group">
                            <label for="authEmail">Official Identity Email</label>
                            <input type="email" id="authEmail" class="input-control" value="karan@agency.gov" required>
                        </div>
                        <div class="form-group">
                            <label for="authPassword">Access Password</label>
                            <input type="password" id="authPassword" class="input-control" value="••••••••••••••" required>
                        </div>
                        <button type="submit" class="btn-primary">Verify Credentials</button>
                    </form>
                </div>

                <div id="authStep2" class="hidden">
                    <div class="auth-heading">
                        <h2>Multi-Factor Challenge</h2>
                        <p>Input generated secure session verification asset token.</p>
                    </div>
                    <form onsubmit="Engine.processAuthStep2(event)">
                        <div class="form-group">
                            <label for="authMfa">Dynamic Token Code (Any 6 Digits)</label>
                            <input type="text" id="authMfa" class="input-control" maxlength="6" pattern="\d{6}" placeholder="000000" style="text-align: center; font-size: 24px; letter-spacing: 6px; font-weight: bold;" required autofocus>
                        </div>
                        <button type="submit" class="btn-primary">Establish Secure Uplink</button>
                    </form>
                </div>

            </div>
        </div>
    </div>

    <div id="appWorkspace" class="app-workspace hidden">
        
        <aside>
            <ul class="nav-list">
                <li><button id="nav-overview" class="nav-btn active" onclick="Engine.activateViewport('overview')">Account Overview</button></li>
                <li><button id="nav-registry" class="nav-btn" onclick="Engine.activateViewport('registry')">Security Registry</button></li>
                <li><button id="nav-auditing" class="nav-btn" onclick="Engine.activateViewport('auditing')">System Auditing</button></li>
            </ul>
        </aside>

        <main id="viewportManager">
            
            <div id="panel-overview" class="viewport-panel">
                <div class="card-panel">
                    <div class="card-panel-content">
                        <div class="panel-header">
                            <div>
                                <h2 id="greetHeader">Institutional Account Context</h2>
                                <p>Federal Clearing Net Liquidity Node: ACH-0098412-T2</p>
                            </div>
                            <button class="btn-secondary" onclick="Engine.summonStatementView()">View Statement</button>
                        </div>

                        <div class="metrics-grid">
                            <div class="metric-card liquidity-card">
                                <h3>Available Cash Liquidity</h3>
                                <div id="displayLiquidity" class="value">$0.00</div>
                            </div>
                            <div class="metric-card">
                                <h3>Active Security Positions</h3>
                                <div id="displaySecurities" class="value">$0.00</div>
                            </div>
                        </div>

                        <div class="quick-actions-box">
                            
                            <div class="action-module">
                                <h3>📥 Instant Liquidity Deposit</h3>
                                <div class="fintech-banner-notice">
                                    ⚠️ <strong>Notice:</strong> Your designated deposit account routing parameters will be explicitly generated once the provided deposit address target tracking data has been verified by the federal clearing desks.
                                </div>
                                <form onsubmit="Engine.handleDepositAllocation(event)">
                                    <div class="form-group">
                                        <label for="depositValue">Funding Volume (USD)</label>
                                        <input type="number" id="depositValue" class="input-control" min="1" step="0.01" placeholder="$0.00" required>
                                    </div>
                                    <button type="submit" class="btn-action-trigger deposit">Post Clearing Stream</button>
                                </form>
                            </div>

                            <div class="action-module">
                                <h3>📤 Federal Asset Withdrawal</h3>
                                <form onsubmit="Engine.handleWithdrawAllocation(event)" style="margin-top: 54px;">
                                    <div class="form-group">
                                        <label for="withdrawValue">Disbursement Volume (USD)</label>
                                        <input type="number" id="withdrawValue" class="input-control" min="1" step="0.01" placeholder="$0.00" required>
                                    </div>
                                    <button type="submit" class="btn-action-trigger withdraw">Execute Asset Wire Outflow</button>
                                </form>
                            </div>

                        </div>
                    </div>
                </div>

                <div class="card-panel">
                    <div class="card-panel-content">
                        <div class="panel-header" style="border-bottom: none; margin-bottom: 0;">
                            <h2>Real-Time Session Transaction Ledger</h2>
                        </div>
                        <div class="table-wrapper">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Reference ID</th>
                                        <th>Transaction Description Context</th>
                                        <th>Execution Time</th>
                                        <th>Status</th>
                                        <th style="text-align: right;">Value Metric</th>
                                    </tr>
                                </thead>
                                <tbody id="ledgerTarget">
                                    <tr id="ledgerPlaceholder"><td colspan="5" style="text-align: center; color: var(--slate-700); padding: 24px;">No security transaction clearings parsed within this communication frame.</td></tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <div id="panel-registry" class="viewport-panel hidden">
                <div class="card-panel">
                    <div class="card-panel-content">
                        <div class="panel-header">
                            <div>
                                <h2>U.S. Security Investment Registry</h2>
                                <p>Exchange available liquidity allocations for sovereign high-yield debt instruments.</p>
                            </div>
                        </div>

                        <div class="registry-form-block">
                            <form onsubmit="Engine.handleSecurityAcquisition(event)">
                                <div class="form-row">
                                    <div class="form-group" style="margin-bottom: 0;">
                                        <label for="registryAssetClass">Sovereign Debt Asset Target Class</label>
                                        <select id="registryAssetClass" class="input-control">
                                            <option value="US-TBILL-4W">U.S. Short-Term Treasury Bill (4-Week Issue / 5.25% Yield)</option>
                                            <option value="US-BOND-10Y">U.S. Sovereign Treasury Bond (10-Year Index / 4.10% Yield)</option>
                                        </select>
                                    </div>
                                    <div class="form-group" style="margin-bottom: 0;">
                                        <label for="registryAmount">Capital Cost (USD)</label>
                                        <input type="number" id="registryAmount" class="input-control" min="100" step="100" placeholder="Min $100" required>
                                    </div>
                                    <button type="submit" class="btn-primary" style="background-color: var(--treasury-gold); color: var(--slate-900); padding: 13px;">Acquire Position</button>
                                </div>
                            </form>
                        </div>

                        <h3>Active Securities Book Value Inventory</h3>
                        <div class="table-wrapper">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Asset Registration Serial Code</th>
                                        <th>Principal Valuation</th>
                                        <th>Yield Structure Status</th>
                                    </tr>
                                </thead>
                                <tbody id="registryTableTarget">
                                    <tr id="registryPlaceholder"><td colspan="3" style="text-align: center; color: var(--slate-700); padding: 24px;">No active sovereign debt instruments held inside current account context frame.</td></tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <div id="panel-auditing" class="viewport-panel hidden">
                <div class="card-panel">
                    <div class="card-panel-content">
                        <div class="panel-header">
                            <div>
                                <h2>NIST SP 800-53 Administrative Session Logs</h2>
                                <p>Immutable micro-transaction telemetry captures for federal systemic audit compliance.</p>
                            </div>
                        </div>
                        <div class="table-wrapper">
                            <table class="log-terminal">
                                <thead>
                                    <tr>
                                        <th>Event Type</th>
                                        <th>System Vector</th>
                                        <th>Timestamp</th>
                                        <th>Payload Message Context Metadata String</th>
                                    </tr>
                                </thead>
                                <tbody id="auditLogsTarget">
                                    </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

        </main>
    </div>

    <div id="statementModalMask" class="modal-mask hidden">
        <div class="modal-shell">
            <div class="modal-topbar">
                <h3>Official Account Statement Record</h3>
                <button class="btn-close-modal" onclick="Engine.dismissStatementView()">Dismiss Overlay View</button>
            </div>
            <div class="modal-body">
                <div style="text-align: center; margin-bottom: 24px;">
                    <h4 style="color: var(--fed-blue-900); font-size: 16px; font-weight: bold;">BUREAU OF THE FISCAL SERVICE</h4>
                    <p style="font-size: 11px; color: var(--slate-700); text-transform: uppercase; letter-spacing: 0.5px;">Federal Accounting & Reserve Verification Node</p>
                </div>
                <div class="statement-meta-box">
                    <div><strong>Account Custodian Identifier:</strong> <span id="stmtUser"></span></div>
                    <div><strong>Profile Verification Scope:</strong> Institutional Tier 2</div>
                    <div><strong>Report Cycle Window:</strong> Dynamic Session Generation</div>
                    <div><strong>Closing Vault Capital Balance:</strong> <span id="stmtBalance" style="font-weight: 700; color: var(--secure-green);"></span></div>
                </div>
                <h4 style="font-size: 14px; color: var(--fed-blue-900); margin-bottom: 12px; font-weight: 700;">Account Activity Ledger Streams</h4>
                <div class="table-wrapper">
                    <table>
                        <thead>
                            <tr>
                                <th>Timestamp Frame</th>
                                <th>Allocation Direction Type</th>
                                <th style="text-align: right;">Delta Value Change</th>
                            </tr>
                        </thead>
                        <tbody id="statementTableTarget">
                            </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <footer>
        <p>United States Department of the Treasury • Bureau of the Fiscal Service Division • Secure Sandbox Platform Node 2026</p>
    </footer>

    <script>
        /**
         * Pure Reactive Financial Framework Engine Instance Object
         */
        const Engine = (() => {
            
            // Internal Reactive Memory Stack Encapsulation
            const state = {
                profile: { name: "Karan", email: "karan@agency.gov" },
                balances: { liquid: 0.00, security: 0.00 },
                ledgers: [],
                registry: [],
                auditLogs: []
            };

            // Dynamic Asset Number Formatter engine
            const formatCurrency = (amount) => {
                return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(amount);
            };

            // System Logging Mechanism bound directly to internal auditing arrays
            const writeAuditEntry = (eventType, logText) => {
                const stamp = new Date().toLocaleTimeString();
                state.auditLogs.push({ type: eventType, vector: "127.0.0.1//SECURE_SSL", timestamp: stamp, payload: logText });
            };

            // Domestic State Sync DOM update cycle orchestration loop
            const synchronizeUserInterface = () => {
                // Apply Liquidity metrics elements
                document.getElementById('displayLiquidity').textContent = formatCurrency(state.balances.liquid);
                document.getElementById('displaySecurities').textContent = formatCurrency(state.balances.security);

                // Render Main Real-time Ledger Rows
                const ledgerTarget = document.getElementById('ledgerTarget');
                const ledgerPlaceholder = document.getElementById('ledgerPlaceholder');
                
                if(state.ledgers.length === 0) {
                    ledgerPlaceholder.classList.remove('hidden');
                } else {
                    ledgerPlaceholder.classList.add('hidden');
                    // Strip old dynamically attached structural elements down
                    Array.from(ledgerTarget.children).forEach(el => { if(el.id !== 'ledgerPlaceholder') el.remove(); });
                    
                    // Remap states inside DOM reverse Chronologically
                    state.ledgers.slice().reverse().forEach(tx => {
                        const tr = document.createElement('tr');
                        const isCredit = tx.direction === 'INBOUND';
                        tr.innerHTML = `
                            <td><code>${tx.id}</code></td>
                            <td>${tx.desc}</td>
                            <td>${tx.time}</td>
                            <td><span class="badge-status cleared">Cleared</span></td>
                            <td style="text-align: right;" class="${isCredit ? 'val-positive' : 'val-negative'}">
                                ${isCredit ? '+' : '-'}${formatCurrency(tx.val)}
                            </td>
                        `;
                        ledgerTarget.appendChild(tr);
                    });
                }

                // Render Securities Register Panel Table Rows
                const regTarget = document.getElementById('registryTableTarget');
                const regPlaceholder = document.getElementById('registryPlaceholder');

                if(state.registry.length === 0) {
                    regPlaceholder.classList.remove('hidden');
                } else {
                    regPlaceholder.classList.add('hidden');
                    Array.from(regTarget.children).forEach(el => { if(el.id !== 'registryPlaceholder') el.remove(); });
                    
                    state.registry.forEach(bond => {
                        const tr = document.createElement('tr');
                        tr.innerHTML = `
                            <td><code>${bond.serial}</code></td>
                            <td><strong>${formatCurrency(bond.principal)}</strong></td>
                            <td><span class="badge-status active-bond">Compounding Yield</span></td>
                        `;
                        regTarget.appendChild(tr);
                    });
                }

                // Render Security Audit Log Node tables
                const auditTarget = document.getElementById('auditLogsTarget');
                auditTarget.innerHTML = '';
                state.auditLogs.slice().reverse().forEach(log => {
                    const tr = document.createElement('tr');
                    tr.innerHTML = `
                        <td><strong>[${log.type}]</strong></td>
                        <td><code>${log.vector}</code></td>
                        <td>${log.timestamp}</td>
                        <td style="color: var(--slate-700);">${log.payload}</td>
                    `;
                    auditTarget.appendChild(tr);
                });
            };

            return {
                // Initial Authentication Multi-factor challenges handlers
                processAuthStep1: (e) => {
                    e.preventDefault();
                    const incomingEmail = document.getElementById('authEmail').value;
                    
                    if(incomingEmail !== state.profile.email) {
                        alert("Access Denied: Specified profile mapping does not exist inside active sandbox database frame.");
                        return;
                    }
                    
                    document.getElementById('authStep1').classList.add('hidden');
                    document.getElementById('authStep2').classList.remove('hidden');
                    writeAuditEntry("AUTH_CHALLENGE_1_PASSED", `Profile context mapped securely to user target email: ${incomingEmail}`);
                },

                processAuthStep2: (e) => {
                    e.preventDefault();
                    // Advance through authorization wall regardless of digits provided for sandbox efficiency
                    document.getElementById('authViewport').classList.add('hidden');
                    document.getElementById('appWorkspace').classList.remove('hidden');
                    document.getElementById('logoutBtn').classList.remove('hidden');
                    
                    const badge = document.getElementById('sessionBadge');
                    badge.textContent = "🔒 SECURE ACCOUNT LINK ACTIVE";
                    badge.classList.add('active');

                    document.getElementById('greetHeader').textContent = `System Context Holder: ${state.profile.name}`;
                    
                    writeAuditEntry("AUTH_GATE_CLEARED", `Session verification initialized. Operational privileges authorized.`);
                    synchronizeUserInterface();
                },

                // Dynamic Navigation System Architecture routing maps
                activateViewport: (targetId) => {
                    document.querySelectorAll('.viewport-panel').forEach(p => p.classList.add('hidden'));
                    document.querySelectorAll('.nav-btn').forEach(b => b.classList.remove('active'));
                    
                    document.getElementById(`panel-${targetId}`).classList.remove('hidden');
                    document.getElementById(`nav-${targetId}`).classList.add('active');
                    
                    writeAuditEntry("NAVIGATION_EVENT", `User workspace node tracking focused to: panel-${targetId}`);
                    synchronizeUserInterface();
                },

                // Real-time Liquidity Control Execution Core Logic
                handleDepositAllocation: (e) => {
                    e.preventDefault();
                    const input = document.getElementById('depositValue');
                    const amt = parseFloat(input.value);

                    if(amt > 0) {
                        state.balances.liquid += amt;
                        const refCode = "TX-ACH-" + Math.floor(100000 + Math.random() * 900000);
                        
                        state.ledgers.push({
                            id: refCode,
                            direction: "INBOUND",
                            desc: "Direct Consumer Liquidity Core ACH Settlement Node",
                            time: new Date().toLocaleTimeString(),
                            val: amt
                        });

                        writeAuditEntry("DEPOSIT_POSTED", `Balance adjusted. Liquid volume delta increase: +$${amt}. Ref trace code: ${refCode}`);
                        input.value = '';
                        synchronizeUserInterface();
                    }
                },

                handleWithdrawAllocation: (e) => {
                    e.preventDefault();
                    const input = document.getElementById('withdrawValue');
                    const amt = parseFloat(input.value);

                    if(amt > state.balances.liquid) {
                        alert(`CRITICAL EXECUTION REFUSAL:\nRequested allocation value ($${amt}) exceeds currently held cleared balance boundaries.`);
                        writeAuditEntry("DISBURSEMENT_FAILED", `Withdrawal blocked. Insufficient cleared funds. Requested: $${amt}`);
                        return;
                    }

                    if(amt > 0) {
                        state.balances.liquid -= amt;
                        const refCode = "TX-WIRE-" + Math.floor(100000 + Math.random() * 900000);
                        
                        state.ledgers.push({
                            id: refCode,
                            direction: "OUTBOUND",
                            desc: "External Systemic Liquidity Wire Outflow Transaction",
                            time: new Date().toLocaleTimeString(),
                            val: amt
                        });

                        writeAuditEntry("WITHDRAWAL_POSTED", `Balance adjusted. Liquid volume delta decrease: -$${amt}. Ref trace code: ${refCode}`);
                        input.value = '';
                        synchronizeUserInterface();
                    }
                },

                // Securities Desk Operations Allocation Engines logic
                handleSecurityAcquisition: (e) => {
                    e.preventDefault();
                    const asset = document.getElementById('registryAssetClass').value;
                    const input = document.getElementById('registryAmount');
                    const value = parseFloat(input.value);

                    if(value > state.balances.liquid) {
                        alert("SECURITY ALLOCATION FAILED:\nInsufficient cleared liquidity reserves to transition into asset class position ledger certificates.");
                        return;
                    }

                    state.balances.liquid -= value;
                    state.balances.security += value;

                    const serialCode = `${asset}-${Math.floor(10000000 + Math.random() * 90000000)}`;
                    state.registry.push({ serial: serialCode, principal: value });

                    state.ledgers.push({
                        id: "TX-REG-" + Math.floor(100000 + Math.random() * 900000),
                        direction: "OUTBOUND",
                        desc: `Liquidity exchange conversion for ${asset} Bond Certificate`,
                        time: new Date().toLocaleTimeString(),
                        val: value
                    });

                    writeAuditEntry("SECURITY_REGISTRY_ACQUISITION", `Issued Serial ${serialCode} principal book value recorded at: $${value}`);
                    input.value = '';
                    synchronizeUserInterface();
                },

                // Compiled Bank Statement Interface actions
                summonStatementView: () => {
                    document.getElementById('stmtUser').textContent = `${state.profile.name} (${state.profile.email})`;
                    document.getElementById('stmtBalance').textContent = formatCurrency(state.balances.liquid);
                    
                    const tableTarget = document.getElementById('statementTableTarget');
                    tableTarget.innerHTML = '';

                    if(state.ledgers.length === 0) {
                        tableTarget.innerHTML = `<tr><td colspan="3" style="text-align: center; color: var(--slate-700); padding: 16px;">No dynamic session entries tracked for this reporting timeline array.</td></tr>`;
                    } else {
                        state.ledgers.forEach(tx => {
                            const tr = document.createElement('tr');
                            tr.innerHTML = `
                                <td>${tx.time}</td>
                                <td><strong>${tx.desc}</strong></td>
                                <td style="text-align: right;" class="${tx.direction === 'INBOUND' ? 'val-positive' : 'val-negative'}">
                                    ${tx.direction === 'INBOUND' ? '+' : '-'}${formatCurrency(tx.val)}
                                </td>
                            `;
                            tableTarget.appendChild(tr);
                        });
                    }

                    document.getElementById('statementModalMask').classList.remove('hidden');
                    writeAuditEntry("STATEMENT_RENDERED", "Dynamic ledger frame printed to layout screen overlay context view.");
                },

                dismissStatementView: () => {
                    document.getElementById('statementModalMask').classList.add('hidden');
                },

                // Complete state deletion logic sequence
                terminateSession: () => {
                    state.balances.liquid = 0.00;
                    state.balances.security = 0.00;
                    state.ledgers = [];
                    state.registry = [];
                    state.auditLogs = [];

                    document.getElementById('appWorkspace').classList.add('hidden');
                    document.getElementById('logoutBtn').classList.add('hidden');
                    document.gaetElementById('authStep2').classList.add('hidden');
                    document.getElementById('authStep1').classList.remove('hidden');
                    document.getElementById('authViewport').classList.remove('hidden');

                    const badge = document.getElementById('sessionBadge');
                    badge.textContent = "UNAUTHENTICATED GATEWAY";
                    badge.classList.remove('active');

                    Engine.activateViewport('overview');
                }
            };
        })();
    </script>
</body>
</html>
