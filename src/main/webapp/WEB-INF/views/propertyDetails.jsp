<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>View Property Details – Vijayapura City Corporation</title>
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
<style>

* { margin: 0; padding: 0; box-sizing: border-box; }

body {
    font-family: 'Roboto', sans-serif;
    background: #f4f6fb;
    color: #1e293b;
}

/* ── TOP BLUE BAR ── */
.top-blue-bar {
    background: #1a3a7c;
    height: 7px;
}

/* ── HEADER ── */
.page-header {
    background: white;
    padding: 22px 50px;
    border-bottom: 2px solid #e2e8f0;
    display: flex;
    align-items: center;
    gap: 20px;
}

.header-accent {
    width: 6px;
    height: 50px;
    background: #e07b00;
    border-radius: 4px;
}

.header-text h1 {
    font-size: 26px;
    font-weight: 700;
    color: #1a3a7c;
    letter-spacing: 1.5px;
    text-transform: uppercase;
}

.header-text p {
    font-size: 12px;
    color: #94a3b8;
    letter-spacing: 2px;
    text-transform: uppercase;
    margin-top: 4px;
    font-weight: 500;
}

/* ── DIVIDER LINE ── */
.header-divider {
    border: none;
    border-top: 2.5px solid #1a3a7c;
    margin: 0;
}

/* ── MAIN LAYOUT ── */
.main-container {
    display: grid;
    grid-template-columns: 480px 1fr;
    gap: 0;
    min-height: calc(100vh - 100px);
}

/* ── LEFT PANEL ── */
.left-panel {
    padding: 50px 40px;
    background: white;
    border-right: 1px solid #e2e8f0;
}

.left-panel h2 {
    font-size: 22px;
    font-weight: 700;
    color: #0f172a;
    margin-bottom: 28px;
}

.instruction-list {
    list-style: none;
    margin-bottom: 35px;
}

.instruction-list li {
    display: flex;
    gap: 14px;
    margin-bottom: 20px;
    font-size: 14px;
    line-height: 1.7;
    color: #374151;
}

.bullet-dot {
    width: 10px;
    height: 10px;
    border-radius: 50%;
    background: #1a3a7c;
    flex-shrink: 0;
    margin-top: 6px;
}

.bullet-dot.red { background: #dc2626; }

.note-box {
    background: #fff5f5;
    border-left: 4px solid #dc2626;
    padding: 14px 16px;
    border-radius: 4px;
    margin-bottom: 10px;
}

.note-box p {
    color: #dc2626;
    font-weight: 600;
    font-size: 14px;
    margin-bottom: 4px;
}

.note-box small {
    color: #6b7280;
    font-size: 12.5px;
    line-height: 1.6;
}

/* ── TEST CREDENTIALS BOX ── */
.credentials-box {
    background: #f8faff;
    border: 1.5px solid #c7d8f8;
    border-radius: 10px;
    padding: 20px 22px;
    margin-top: 30px;
}

.credentials-box .cred-header {
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 13px;
    font-weight: 700;
    color: #1a3a7c;
    margin-bottom: 14px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.cred-header .info-icon {
    width: 18px;
    height: 18px;
    border-radius: 50%;
    background: #1a3a7c;
    color: white;
    font-size: 11px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: 700;
}

.cred-item {
    font-size: 13px;
    color: #374151;
    margin-bottom: 7px;
}

.cred-item span {
    color: #e07b00;
    font-weight: 600;
}

/* ── RIGHT PANEL ── */
.right-panel {
    padding: 50px 60px;
    background: #f4f6fb;
}

/* ── MANDATORY NOTE ── */
.mandatory-note {
    font-size: 13px;
    color: #dc2626;
    font-weight: 600;
    margin-bottom: 28px;
    letter-spacing: 0.3px;
}

.mandatory-note::before {
    content: '* ';
}

/* ── RADIO TABS ── */
.search-tabs {
    display: flex;
    gap: 0;
    background: white;
    border: 1.5px solid #e2e8f0;
    border-radius: 10px;
    padding: 18px 24px;
    margin-bottom: 36px;
    flex-wrap: wrap;
    gap: 10px;
}

.radio-label {
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 14px;
    font-weight: 500;
    color: #374151;
    cursor: pointer;
    padding: 6px 16px;
    border-radius: 6px;
    transition: 0.2s;
}

.radio-label input[type="radio"] {
    accent-color: #1a3a7c;
    width: 16px;
    height: 16px;
    cursor: pointer;
}

.radio-label:has(input:checked) {
    color: #1a3a7c;
    font-weight: 600;
}

/* ── FORM GRID ── */
.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 24px 40px;
}

.form-group {
    display: flex;
    flex-direction: column;
    gap: 8px;
}

.form-group label {
    font-size: 13.5px;
    font-weight: 500;
    color: #374151;
}

.form-group label .required {
    color: #dc2626;
    margin-left: 3px;
}

.form-group select,
.form-group input {
    padding: 13px 16px;
    border: 1.5px solid #d1d5db;
    border-radius: 8px;
    font-size: 14px;
    font-family: 'Roboto', sans-serif;
    color: #374151;
    background: white;
    transition: border-color 0.2s, box-shadow 0.2s;
    outline: none;
}

.form-group select:focus,
.form-group input:focus {
    border-color: #1a3a7c;
    box-shadow: 0 0 0 3px rgba(26, 58, 124, 0.08);
}

.form-group input::placeholder {
    color: #cbd5e1;
}

/* ── BUTTONS ── */
.form-buttons {
    display: flex;
    gap: 16px;
    margin-top: 36px;
    align-items: center;
}

.btn-search {
    background: #1a3a7c;
    color: white;
    border: none;
    padding: 14px 36px;
    border-radius: 8px;
    font-size: 15px;
    font-weight: 600;
    cursor: pointer;
    display: flex;
    align-items: center;
    gap: 10px;
    letter-spacing: 0.5px;
    transition: background 0.2s;
}

.btn-search:hover { background: #142d63; }

.btn-search svg {
    width: 18px;
    height: 18px;
}

.btn-clear {
    background: white;
    color: #374151;
    border: 1.5px solid #d1d5db;
    padding: 13px 30px;
    border-radius: 8px;
    font-size: 15px;
    font-weight: 500;
    cursor: pointer;
    transition: 0.2s;
}

.btn-clear:hover {
    background: #f1f5f9;
    border-color: #94a3b8;
}

/* ── RESULTS TABLE (hidden by default) ── */
.results-section {
    margin-top: 40px;
    display: none;
}

.results-section.visible { display: block; }

.results-section h3 {
    font-size: 17px;
    font-weight: 700;
    color: #1a3a7c;
    margin-bottom: 18px;
    padding-bottom: 10px;
    border-bottom: 2px solid #e2e8f0;
}

.result-table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 2px 12px rgba(0,0,0,0.06);
}

.result-table th {
    background: #1a3a7c;
    color: white;
    padding: 14px 16px;
    font-size: 13px;
    font-weight: 600;
    text-align: left;
    letter-spacing: 0.3px;
}

.result-table td {
    padding: 13px 16px;
    font-size: 13.5px;
    color: #374151;
    border-bottom: 1px solid #f1f5f9;
}

.result-table tr:last-child td { border-bottom: none; }
.result-table tr:hover td { background: #f8faff; }

.pay-btn {
    background: #e07b00;
    color: white;
    border: none;
    padding: 8px 18px;
    border-radius: 6px;
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
    transition: background 0.2s;
}

.pay-btn:hover { background: #b85f00; }

/* ── RESPONSIVE ── */
@media (max-width: 900px) {
    .main-container { grid-template-columns: 1fr; }
    .right-panel { padding: 30px 20px; }
    .form-grid { grid-template-columns: 1fr; }
    .left-panel { border-right: none; border-bottom: 1px solid #e2e8f0; }
    .page-header { padding: 18px 20px; }
}

</style>
</head>
<body>
<!-- NAVBAR -->
<nav style="background:#0f172a; padding:0 40px;">
    <ul style="display:flex; list-style:none; align-items:center; flex-wrap:wrap;">
        <li>
            <a href="/" style="display:block; color:white; text-decoration:none; 
               padding:18px 24px; font-size:14px; font-weight:600; 
               transition:0.3s;" 
               onmouseover="this.style.background='#a16207'" 
               onmouseout="this.style.background='transparent'">
                ← HOME
            </a>
        </li>
        <li>
            <a href="/property-details" style="display:block; color:white; 
               text-decoration:none; padding:18px 24px; font-size:14px; 
               font-weight:600; background:#a16207;">
                Property Details
            </a>
        </li>
        <li>
            <a href="#" style="display:block; color:white; text-decoration:none; 
               padding:18px 24px; font-size:14px; font-weight:600; 
               transition:0.3s;"
               onmouseover="this.style.background='#a16207'" 
               onmouseout="this.style.background='transparent'">
                Pay Water Charges
            </a>
        </li>
    </ul>
</nav>
<!-- TOP BLUE BAR -->
<div class="top-blue-bar"></div>

<!-- HEADER -->
<div class="page-header">
    <div class="header-accent"></div>
    <div class="header-text">
        <h1>View Property Details</h1>
        <p>Official Search Portal</p>
    </div>
</div>
<hr class="header-divider">

<!-- MAIN LAYOUT -->
<div class="main-container">

    <!-- LEFT: INSTRUCTIONS -->
    <div class="left-panel">
        <h2>Manual Instructions</h2>

        <ul class="instruction-list">
            <li>
                <span class="bullet-dot"></span>
                <span>
                    If you don't know your <strong>PID</strong>, then use search by criteria i.e, your
                    <strong>Ward No</strong> and <strong>Property No</strong>, then click the Search button.
                    You will get the property details.
                </span>
            </li>
            <li>
                <span class="bullet-dot"></span>
                <span>
                    ನಿಮ್ಮ ಪಿ.ಐ.ಡಿ ಗೊತ್ತಿಲ್ಲದಿದ್ದಲ್ಲಿ, ನಿಮ್ಮ ಹಳೆಯ ಅಸೆಸ್‌ಮೆಂಟ್ ಸಂಖ್ಯೆಯನ್ನು ಅಥವಾ
                    ಹೊಸ ಅಸೆಸ್‌ಮೆಂಟ್ ಸಂಖ್ಯೆಯನ್ನು ಕೆಳಗೆ ಕಾಣಿಸಿದ ಬರಹ ಪೆಟ್ಟಿಗೆಯಲ್ಲಿ ನಮೂದಿಸಿ ಆಸ್ತಿ
                    ವಿವರ ಹುಡುಕಬಹುದು.
                </span>
            </li>
            <li>
                <span class="bullet-dot red"></span>
                <div>
                    <div class="note-box">
                        <p>NOTE: SUBJECT TO CHANGE / ಬದಲಾವಣೆಗೆ ಒಳಪಟ್ಟಿರುತ್ತದೆ.</p>
                        <small>
                            (ನಿಮ್ಮ ಯಾವುದೇ ತಕರಾರುಗಳಿದ್ದಲ್ಲಿ, ಕಂದಾಯ ಇಲಾಖೆಗೆ ಅಥವಾ ಅದಕ್ಕೆ ಸಂಬಂಧಪಟ್ಟ
                            ದಾಖಲೆಗಳನ್ನು ITSTAFF_ULB_BIJAPUR@YAHOO.CO.IN ಗೆ ಕಳಿಸಿ.)
                        </small>
                    </div>
                </div>
            </li>
        </ul>

        <!-- TEST CREDENTIALS -->
        <div class="credentials-box">
            <div class="cred-header">
                <div class="info-icon">i</div>
                TEST CREDENTIALS
            </div>
            <div class="cred-item">PID: <span>102-005-001</span></div>
            <div class="cred-item">Aadhar: <span>123456789012</span></div>
            <div class="cred-item">Voter ID: <span>ABC1234567</span></div>
        </div>
    </div>

    <!-- RIGHT: SEARCH FORM -->
    <div class="right-panel">

        <p class="mandatory-note">FIELDS ARE MANDATORY.</p>

        <!-- RADIO TABS -->
        <div class="search-tabs">
            <label class="radio-label">
                <input type="radio" name="searchType" value="criteria" checked onchange="toggleFields(this.value)">
                Search by Criteria
            </label>
            <label class="radio-label">
                <input type="radio" name="searchType" value="pid" onchange="toggleFields(this.value)">
                Search by PID
            </label>
            <label class="radio-label">
                <input type="radio" name="searchType" value="aadhar" onchange="toggleFields(this.value)">
                Search by Aadhar
            </label>
            <label class="radio-label">
                <input type="radio" name="searchType" value="voter" onchange="toggleFields(this.value)">
                Search by Voter ID
            </label>
        </div>

        <!-- FORM -->
        <form id="searchForm">

            <!-- CRITERIA FIELDS -->
            <div id="criteriaFields" class="form-grid">
                <div class="form-group">
                    <label>Select Ward <span class="required">*</span></label>
                    <select id="wardSelect">
                        <option value="">--Select--</option>
                        <option>Ward 1 – Nehru Nagar</option>
                        <option>Ward 2 – Gandhi Chowk</option>
                        <option>Ward 3 – Basaveshwar Circle</option>
                        <option>Ward 4 – Station Road</option>
                        <option>Ward 5 – Old Town</option>
                        <option>Ward 6 – Solapur Road</option>
                        <option>Ward 7 – Aliyabad</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Property No <span class="required">*</span></label>
                    <input type="text" id="propertyNo" placeholder="e.g. 005-001">
                </div>
                <div class="form-group">
                    <label>Owner Name</label>
                    <input type="text" id="ownerName" placeholder="Enter owner name">
                </div>
                <div class="form-group">
                    <label>Mobile No.</label>
                    <input type="text" id="mobileNo" placeholder="Enter mobile number" maxlength="10">
                </div>
            </div>

            <!-- PID FIELD -->
            <div id="pidFields" class="form-grid" style="display:none;">
                <div class="form-group">
                    <label>PID Number <span class="required">*</span></label>
                    <input type="text" id="pidNo" placeholder="e.g. 102-005-001">
                </div>
            </div>

            <!-- AADHAR FIELD -->
            <div id="aadharFields" class="form-grid" style="display:none;">
                <div class="form-group">
                    <label>Aadhar Number <span class="required">*</span></label>
                    <input type="text" id="aadharNo" placeholder="12-digit Aadhar number" maxlength="12">
                </div>
            </div>

            <!-- VOTER ID FIELD -->
            <div id="voterFields" class="form-grid" style="display:none;">
                <div class="form-group">
                    <label>Voter ID <span class="required">*</span></label>
                    <input type="text" id="voterId" placeholder="e.g. ABC1234567">
                </div>
            </div>

            <!-- BUTTONS -->
            <div class="form-buttons">
                <button type="button" class="btn-search" onclick="doSearch()">
                    <svg fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                        <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
                    </svg>
                    SEARCH
                </button>
                <button type="button" class="btn-clear" onclick="clearForm()">CLEAR</button>
            </div>

        </form>

        <!-- RESULTS -->
        <div class="results-section" id="resultsSection">
            <h3>Search Results</h3>
            <table class="result-table">
                <thead>
                    <tr>
                        <th>PID</th>
                        <th>Owner Name</th>
                        <th>Ward</th>
                        <th>Property No</th>
                        <th>Area (sqft)</th>
                        <th>Due Amount</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody id="resultBody"></tbody>
            </table>
        </div>

    </div>
</div>

<script>

// Toggle form fields based on search type
function toggleFields(val) {
    document.getElementById('criteriaFields').style.display = val === 'criteria' ? 'grid' : 'none';
    document.getElementById('pidFields').style.display     = val === 'pid'      ? 'grid' : 'none';
    document.getElementById('aadharFields').style.display  = val === 'aadhar'   ? 'grid' : 'none';
    document.getElementById('voterFields').style.display   = val === 'voter'    ? 'grid' : 'none';
    document.getElementById('resultsSection').classList.remove('visible');
}

// Mock data
var mockData = [
    { pid:'102-005-001', owner:'Rajesh Kumar Patil',   ward:'Ward 2 – Gandhi Chowk',    propNo:'005-001', area:'1200', due:'₹ 4,850' },
    { pid:'103-007-002', owner:'Sunita Basavaraj',     ward:'Ward 3 – Basaveshwar Circle', propNo:'007-002', area:'950',  due:'₹ 2,200' },
    { pid:'104-001-003', owner:'Mohammed Irfan Shaikh',ward:'Ward 1 – Nehru Nagar',     propNo:'001-003', area:'1800', due:'₹ 8,100' },
];

function doSearch() {
    var type = document.querySelector('input[name="searchType"]:checked').value;
    var results = [];

    if (type === 'pid') {
        var pid = document.getElementById('pidNo').value.trim();
        if (!pid) { alert('Please enter PID number.'); return; }
        results = mockData.filter(function(d){ return d.pid === pid; });
    } else if (type === 'aadhar') {
        var aadhar = document.getElementById('aadharNo').value.trim();
        if (!aadhar) { alert('Please enter Aadhar number.'); return; }
        results = aadhar === '123456789012' ? [mockData[0]] : [];
    } else if (type === 'voter') {
        var voter = document.getElementById('voterId').value.trim();
        if (!voter) { alert('Please enter Voter ID.'); return; }
        results = voter === 'ABC1234567' ? [mockData[1]] : [];
    } else {
        var ward = document.getElementById('wardSelect').value;
        if (!ward) { alert('Please select a ward.'); return; }
        results = mockData;
    }

    renderResults(results);
}

function renderResults(data) {
    var tbody = document.getElementById('resultBody');
    tbody.innerHTML = '';

    if (data.length === 0) {
        tbody.innerHTML = '<tr><td colspan="7" style="text-align:center;color:#94a3b8;padding:30px;">No records found.</td></tr>';
    } else {
        data.forEach(function(d) {
            var row = '<tr>' +
                '<td>' + d.pid  + '</td>' +
                '<td>' + d.owner + '</td>' +
                '<td>' + d.ward  + '</td>' +
                '<td>' + d.propNo + '</td>' +
                '<td>' + d.area  + '</td>' +
                '<td style="color:#e07b00;font-weight:600;">' + d.due + '</td>' +
                '<td><button class="pay-btn" onclick="payNow(\'' + d.pid + '\')">Pay Now</button></td>' +
                '</tr>';
            tbody.innerHTML += row;
        });
    }

    document.getElementById('resultsSection').classList.add('visible');
    document.getElementById('resultsSection').scrollIntoView({ behavior: 'smooth', block: 'start' });
}

function payNow(pid) {
    alert('Redirecting to payment for PID: ' + pid);
    // window.location.href = '/pay?pid=' + pid;
}

function clearForm() {
    document.getElementById('searchForm').reset();
    document.getElementById('resultsSection').classList.remove('visible');
    document.getElementById('resultBody').innerHTML = '';
    toggleFields('criteria');
    document.querySelector('input[name="searchType"][value="criteria"]').checked = true;
}

</script>
</body>
</html>
