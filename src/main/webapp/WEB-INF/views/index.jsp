<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Vijayapura City Corporation</title>

<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    color: wheat
    box-sizing:border-box;
}

html{
    scroll-behavior:smooth;
}

body{
    font-family:'Roboto',sans-serif;
    background:#eef2f7;
    color:#1e293b;
    overflow-x:hidden;
}

/* TOP HEADER */

.top-bar{
    background:#5b1d0f;
    color:white;
    padding:8px 70px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    font-size:13px;
    font-weight:500;
}

.top-left,
.top-right{
    display:flex;
    gap:20px;
}

/* MAIN HEADER */

header{
   background:linear-gradient(90deg,#fff7ed,#ffffff);
    padding:18px 70px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    box-shadow:0 2px 15px rgba(0,0,0,0.06);
    border-bottom:4px solid #a16207;
}

.logo-section{
    display:flex;
    align-items:center;
    gap:18px;
}

.logo-section img{
    width:110px;
    height:110px;
    border-radius:50%;
    border:4px solid #a16207;
    object-fit:cover;
    background:white;
    padding:4px;
}
}

.logo-text h1{
    font-size:30px;
    color:#0f172a;
    font-weight:700;
}

.logo-text p{
    color:wheat
    font-size:14px;
    margin-top:5px;
    font-weight:500;
    letter-spacing:1px;
}

/* NAVBAR */

nav{
    background:#0f172a;
    box-shadow:0 4px 10px rgba(0,0,0,0.15);
}

nav ul{
    display:flex;
    justify-content:center;
    align-items:center;
    list-style:none;
    flex-wrap:wrap;
}

nav ul li{
    position:relative;
}

nav ul li a{
    display:block;
    color:white;
    text-decoration:none;
    padding:20px 28px;
    font-size:15px;
    font-weight:600;
    letter-spacing:0.5px;
    transition:0.3s;
}

nav ul li a:hover{
    background:#a16207;
    color:white;
}

/* DROPDOWN */

.dropdown{
    position:relative;
}

.dropdown-menu{
    position:absolute;
    top:100%;
    left:0;
    min-width:280px;
    background:white;
    border-radius:0 0 10px 10px;
    overflow:hidden;
    box-shadow:0 10px 25px rgba(0,0,0,0.15);
    display:none;
    z-index:999;
}

.dropdown-menu a{
    color:#0f172a;
    padding:15px 20px;
    display:block;
    background:white;
    border-bottom:1px solid #f1f1f1;
    font-size:14px;
    transition:0.3s;
}

.dropdown-menu a:hover{
    background:#a16207;
    color:white;
    padding-left:28px;
}

.dropdown:hover .dropdown-menu{
    display:block;
}

/* HERO */

.hero{
    background:
    linear-gradient(rgba(15,23,42,0.82), rgba(15,23,42,0.82)),
    url('https://images.unsplash.com/photo-1511818966892-d7d671e672a2?q=80&w=1600&auto=format&fit=crop');

    background-size:cover;
    background-position:center;
    color:white;
    padding:140px 70px;
}

.hero-content{
    max-width:760px;
}

.hero-badge{
    display:inline-block;
    background:#a16207;
    padding:9px 18px;
    border-radius:40px;
    font-size:13px;
    letter-spacing:1px;
    margin-bottom:25px;
}

.hero h2{
    font-size:72px;
    line-height:1.1;
    margin-bottom:25px;
    font-weight:700;
}

.hero h2 span{
    color:#fbbf24;
}

.hero p{
    font-size:19px;
    line-height:1.9;
    color:rgba(255,255,255,0.85);
    margin-bottom:40px;
}

.hero-buttons{
    display:flex;
    gap:18px;
    flex-wrap:wrap;
}

.btn-primary{
    background:#a16207;
    color:white;
    padding:16px 35px;
    border-radius:8px;
    text-decoration:none;
    font-weight:600;
    transition:0.3s;
}

.btn-primary:hover{
    background:#854d0e;
}

.btn-secondary{
    border:2px solid rgba(255,255,255,0.4);
    color:white;
    padding:16px 35px;
    border-radius:8px;
    text-decoration:none;
    font-weight:600;
    transition:0.3s;
}

.btn-secondary:hover{
    background:white;
    color:#0f172a;
}

/* NOTICE BAR */

.notice-bar{
    background:#5b1d0f;
    color:white;
    padding:14px;
    overflow:hidden;
    white-space:nowrap;
    font-weight:500;
}

.notice-content{
    display:inline-block;
    animation:marquee 24s linear infinite;
}

@keyframes marquee{

    0%{
        transform:translateX(100%);
    }

    100%{
        transform:translateX(-100%);
    }

}

/* SERVICES */

.services{
    padding:90px 70px;
}

.section-title{
    text-align:center;
    margin-bottom:60px;
}

.section-title h3{
    font-size:44px;
    color:#0f172a;
    margin-bottom:15px;
}

.section-title p{
    color:#64748b;
    font-size:18px;
}

.service-grid{
    display:grid;
    grid-template-columns:repeat(4,1fr);
    gap:30px;
}

.card{
    background:white;
    border-radius:18px;
    padding:38px 28px;
    border-top:5px solid #a16207;
    box-shadow:0 8px 30px rgba(0,0,0,0.08);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-10px);
}

.card-icon{
    width:78px;
    height:78px;
    border-radius:18px;
    background:#fff7ed;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:38px;
}

.card h4{
    margin-top:24px;
    margin-bottom:16px;
    color:#0f172a;
    font-size:24px;
}

.card p{
    color:#64748b;
    line-height:1.8;
    margin-bottom:25px;
}

.card a{
    text-decoration:none;
    color:#a16207;
    font-weight:700;
}

/* STATS */

.stats{
    background:#0f172a;
    padding:85px 70px;
    display:grid;
    grid-template-columns:repeat(4,1fr);
    gap:30px;
    text-align:center;
}

.stat-box{
    background:rgba(255,255,255,0.04);
    padding:35px 20px;
    border-radius:15px;
}

.stat-box h2{
    color:#fbbf24;
    font-size:50px;
    margin-bottom:10px;
}

.stat-box p{
    color:white;
    font-size:18px;
}

/* FOOTER */

footer{
    background:#111827;
    color:white;
    padding:75px 70px 30px;
}

.footer-grid{
    display:grid;
    grid-template-columns:2fr 1fr 1fr;
    gap:55px;
}

.footer-grid h4{
    color:#fbbf24;
    margin-bottom:22px;
    font-size:21px;
}

.footer-grid p,
.footer-grid a{
    color:rgba(255,255,255,0.75);
    line-height:2;
    text-decoration:none;
}

.footer-links ul{
    list-style:none;
}

.footer-links li{
    margin-bottom:10px;
}

.footer-links a:hover{
    color:#fbbf24;
}

.footer-bottom{
    text-align:center;
    margin-top:50px;
    padding-top:25px;
    border-top:1px solid rgba(255,255,255,0.1);
    color:rgba(255,255,255,0.5);
}

/* RESPONSIVE */

@media(max-width:1100px){

    .service-grid{
        grid-template-columns:repeat(2,1fr);
    }

    .stats{
        grid-template-columns:repeat(2,1fr);
    }

}

@media(max-width:768px){

    .top-bar{
        flex-direction:column;
        gap:10px;
        padding:12px 20px;
        text-align:center;
    }

    .top-left,
    .top-right{
        flex-direction:column;
        gap:5px;
    }

    header{
        flex-direction:column;
        text-align:center;
        gap:20px;
        padding:25px 20px;
    }

    nav ul{
        flex-direction:column;
    }

    nav ul li{
        width:100%;
    }

    nav ul li a{
        text-align:center;
        border-bottom:1px solid rgba(255,255,255,0.1);
    }

    .dropdown-menu{
        position:static;
        width:100%;
        border-radius:0;
    }

    .hero{
        padding:100px 20px;
    }

    .hero h2{
        font-size:42px;
    }

    .hero p{
        font-size:16px;
    }

    .services{
        padding:70px 20px;
    }

    .service-grid{
        grid-template-columns:1fr;
    }

    .stats{
        grid-template-columns:1fr;
        padding:60px 20px;
    }

    footer{
        padding:60px 20px 25px;
    }

    .footer-grid{
        grid-template-columns:1fr;
    }

}

</style>

</head>

<body>


<!-- HEADER -->

<header>

<div class="logo-section">

<img src="/images/vijcorp.png" alt="Logo">

<div class="logo-text">
<h1>Vijayapura City Corporation</h1>
<p>GOVERNMENT OF KARNATAKA</p>
</div>

</div>

</header>

<!-- NAVBAR -->

<nav>

<ul>

<li><a href="#">HOME</a></li>
<li class="dropdown">

<a href="#">
ONLINE SERVICES ▼
</a>

<div class="dropdown-menu">

<a href="/property-details">
Property Details And Pay Online
</a>

<a href="#">
Pay Water Charges Online
</a>

</div>

</li>
<li><a href="#">USER MANUAL</a></li>
<li><a href="#">APPLICATION PROCEDURE</a></li>

<li class="dropdown">

<a href="#">
MORE ▼
</a>

<div class="dropdown-menu">

<a href="#">Ward Info</a>

<a href="#">Staff Details</a>
<a href="#">Gallery</a>
<a href="#">Helpline</a>
<a href="#">Share your ideas</a>


</div>

</li>



</ul>

</nav>

<!-- HERO -->

<section class="hero">

<div class="hero-content">

<div class="hero-badge">
SMART CITY DIGITAL PORTAL
</div>

<h2>
Integrated Civic Solutions for
<span>Modern Citizens</span>
</h2>

<p>

Access all municipal services online including property tax,
water bills, trade licenses, certificates, grievances,
public notices and much more through a single unified portal.

</p>

<div class="hero-buttons">

<a href="#" class="btn-primary">
Explore Services
</a>

<a href="#" class="btn-secondary">
Citizen Help Desk
</a>

</div>

</div>

</section>

<!-- NOTICE -->

<div class="notice-bar">

<div class="notice-content">

💧 Online Water Bill Payment Active  
📜 Trade License Renewal Open  
👶 Digital Birth Certificate Service Live  
📲 Smart Grievance Tracking Launched+

</div>

</div>

<!-- SERVICES -->

<section class="services">

<div class="section-title">

<h3>Citizen Services</h3>

<p>
Fast, secure and transparent municipal services for citizens
</p>

</div>

<div class="service-grid">

<div class="card">

<div class="card-icon">🏠</div>

<h4>Property Tax</h4>

<p>
Pay property taxes online securely without visiting municipal office.
</p>

<a href="#">
Pay Online →
</a>

</div>

<div class="card">

<div class="card-icon">💧</div>

<h4>Water Bill</h4>

<p>
View water consumption and pay bills instantly through portal.
</p>

<a href="#">
View Bill →
</a>

</div>

<div class="card">

<div class="card-icon">📄</div>

<h4>Trade License</h4>

<p>
Apply and renew trade licenses digitally with simplified process.
</p>

<a href="#">
Apply Now →
</a>

</div>

<div class="card">

<div class="card-icon">📢</div>

<h4>Public Grievance</h4>

<p>
Register complaints and track issue resolution status online.
</p>

<a href="#">
Register →
</a>

</div>

</div>

</section>




<!-- FOOTER -->

<footer>

<div class="footer-grid">

<div>

<h4>Vijayapura City Corporation</h4>

<p>

Committed to delivering transparent governance and
high quality digital civic services for all citizens.

</p>

</div>

<div>

<h4>Contact Information</h4>

<p>

Vijayapura, Karnataka

<br><br>

Phone : +91 9876543210
<br>

Email : Gov@test.com

</p>

</div>

<div class="footer-links">

<h4>Quick Links</h4>

<ul>

<li><a href="#">Public Notices</a></li>
<li><a href="#">RTI Information</a></li>
<li><a href="#">Government Orders</a></li>
<li><a href="#">Tenders</a></li>
<li><a href="#">Help Desk</a></li>

</ul>

</div>

</div>

<div class="footer-bottom">

© 2026 Vijayapura City Corporation | Government of Karnataka

</div>

</footer>

</body>

</html>