
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HOT WHEELS INDIA | Die-Cast Store</title>
    <link rel="stylesheet"
      href="${pageContext.request.contextPath}/style.css">

<script src="${pageContext.request.contextPath}/script.js" defer></script>
    <script src="script.js" defer></script>
</head>
<body>

<header class="navbar">
    <a href="#" class="logo">HOT<span>WHEELS</span><small> INDIA</small></a>

    <nav>
        <a href="#home">Home</a>
        <a href="#shop">Shop</a>
        <a href="#collections">Collections</a>
        <a href="#analytics">Analytics</a>
    </nav>

    <div class="nav-actions">
        <button class="cart-button" onclick="toggleCart()">
            🛒 Cart <span id="cart-count">0</span>
        </button>
    </div>
</header>

<main>

<!-- HERO SECTION -->
<section class="hero" id="home">
    <div class="hero-content">
        <span class="eyebrow">INDIA'S DIE-CAST DESTINATION</span>
        <h1>COLLECT.<br><span>RACE.</span> REPEAT.</h1>
        <p>
            Discover legendary die-cast machines.
            From everyday classics to rare collector editions.
            Your next dream car is waiting.
        </p>
        <a href="#shop" class="primary-btn">EXPLORE COLLECTION ↗</a>

        <div class="hero-stats">
            <div><strong>100+</strong><small>Models</small></div>
            <div><strong>1:64</strong><small>Scale</small></div>
            <div><strong>₹199</strong><small>Starting price</small></div>
        </div>
    </div>

    <div class="hero-visual">
        <div class="hero-glow"></div>
        <div class="hero-car">🏎️</div>
        <div class="hero-label">THE COLLECTOR'S CLUB</div>
    </div>
</section>

<!-- MARQUEE -->
<div class="marquee">
    <div>
        HOT WHEELS INDIA ✦ DIE-CAST CULTURE ✦ COLLECTOR EDITIONS ✦
        SPEED IS EVERYTHING ✦ HOT WHEELS INDIA ✦
    </div>
</div>

<!-- SHOP -->
<section class="section" id="shop">
    <div class="section-heading">
        <div>
            <span class="eyebrow">FIND YOUR NEXT MACHINE</span>
            <h2>THE GARAGE<span>.</span></h2>
        </div>
        <p>Legendary cars. Miniature perfection.</p>
    </div>

    <div class="shop-tools">
        <input type="search" id="searchInput"
               placeholder="Search your dream car...">

        <select id="categoryFilter">
            <option value="All">All Collections</option>
            <option value="Supercars">Supercars</option>
            <option value="JDM">JDM</option>
            <option value="Muscle">Muscle Cars</option>
            <option value="Classics">Classics</option>
            <option value="Fantasy">Fantasy</option>
        </select>

        <select id="sortFilter">
            <option value="default">Featured</option>
            <option value="low">Price: Low to High</option>
            <option value="high">Price: High to Low</option>
        </select>
    </div>

    <div class="product-grid" id="productGrid"></div>
    <p id="emptyMessage" class="empty-message" hidden>
        No cars found. Try another search!
    </p>
</section>

<!-- COLLECTIONS -->
<section class="section collections" id="collections">
    <div class="section-heading">
        <div>
            <span class="eyebrow">BUILT FOR COLLECTORS</span>
            <h2>EXPLORE WORLDS<span>.</span></h2>
        </div>
    </div>

    <div class="collection-grid">
        <div class="collection-card collection-red"
             onclick="filterCollection('Supercars')">
            <span>01 / PERFORMANCE</span>
            <h3>SUPERCARS</h3>
            <p>Born to dominate the road.</p>
            <span class="collection-arrow">↗</span>
        </div>

        <div class="collection-card collection-blue"
             onclick="filterCollection('JDM')">
            <span>02 / STREET CULTURE</span>
            <h3>JDM LEGENDS</h3>
            <p>Japanese automotive icons.</p>
            <span class="collection-arrow">↗</span>
        </div>

        <div class="collection-card collection-orange"
             onclick="filterCollection('Muscle')">
            <span>03 / AMERICAN POWER</span>
            <h3>MUSCLE CARS</h3>
            <p>Classic American horsepower.</p>
            <span class="collection-arrow">↗</span>
        </div>
    </div>
</section>

<!-- ANALYTICS -->
<section class="section analytics" id="analytics">
    <div class="section-heading">
        <div>
            <span class="eyebrow">THE COLLECTOR INTELLIGENCE</span>
            <h2>GARAGE INSIGHTS<span>.</span></h2>
        </div>
        <span class="live-indicator">● DEMO DATA</span>
    </div>

    <div class="metric-grid">
        <div class="metric-card">
            <small>CATALOG VALUE</small>
            <h3 id="catalogValue">₹0</h3>
            <span>Current listed inventory</span>
        </div>

        <div class="metric-card">
            <small>AVAILABLE MODELS</small>
            <h3 id="modelCount">0</h3>
            <span>Products in catalogue</span>
        </div>

        <div class="metric-card">
            <small>CART VALUE</small>
            <h3 id="cartValue">₹0</h3>
            <span>Your current shopping cart</span>
        </div>

        <div class="metric-card">
            <small>COLLECTOR STATUS</small>
            <h3>ACTIVE</h3>
            <span>Ready to race</span>
        </div>
    </div>

    <div class="charts-grid">
        <div class="chart-card">
            <div class="chart-title">
                <h3>Collection Distribution</h3>
                <span>BY CATEGORY</span>
            </div>
            <canvas id="categoryChart"></canvas>
        </div>

        <div class="chart-card">
            <div class="chart-title">
                <h3>Product Price Analysis</h3>
                <span>IN INR</span>
            </div>
            <canvas id="priceChart"></canvas>
        </div>
    </div>

    <p class="demo-note">
        Note: These charts represent sample catalogue and pricing data,
        not actual store sales or market performance.
    </p>
</section>

<!-- CART DRAWER -->
<div class="cart-overlay" id="cartOverlay" onclick="closeCart()"></div>

<aside class="cart-drawer" id="cartDrawer">
    <div class="cart-header">
        <h2>YOUR GARAGE 🏎️</h2>
        <button onclick="closeCart()" class="close-btn">✕</button>
    </div>

    <div id="cartItems" class="cart-items">
        <p>Your garage is empty.</p>
    </div>

    <div class="cart-footer">
        <div class="total-row">
            <span>Total</span>
            <strong id="cartTotal">₹0</strong>
        </div>
        <button class="checkout-btn" onclick="checkout()">
            PROCEED TO CHECKOUT →
        </button>
        <small>Demo checkout. No payment will be collected.</small>
    </div>
</aside>

</main>

<!-- FOOTER -->
<footer>
    <div class="footer-logo">HOT<span>WHEELS</span> INDIA</div>
    <p>For the love of miniature machines.</p>
    <p class="copyright">
        © 2026 Hot Wheels India Demo Store.
        Independent concept project. Hot Wheels is a Mattel trademark.
    </p>
</footer>

</body>
</html>
