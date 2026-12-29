
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Hot Wheels India | Collector's Garage</title>

<style>
@import url('https://fonts.googleapis.com/css2?family=Barlow+Condensed:wght@600;700;800;900&family=Inter:wght@400;500;600;700;800&display=swap');

:root {
    --red:#ff3038;
    --orange:#ff8c27;
    --bg:#090909;
    --panel:#151515;
    --border:#292929;
    --muted:#999;
}

* { box-sizing:border-box; margin:0; padding:0; }

html { scroll-behavior:smooth; }

body {
    background:var(--bg);
    color:#fff;
    font-family:Inter,sans-serif;
}

button,input,select { font:inherit; }
button { cursor:pointer; }
a { text-decoration:none; color:inherit; }

.navbar {
    height:75px;
    background:#101010;
    border-bottom:1px solid var(--border);
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:0 7%;
    position:sticky;
    top:0;
    z-index:20;
}

.logo {
    font-family:"Barlow Condensed",sans-serif;
    font-size:30px;
    font-weight:900;
    font-style:italic;
}

.logo span { color:var(--red); }
.logo small {
    display:block;
    font:700 9px Inter,sans-serif;
    letter-spacing:4px;
    color:#888;
}

.nav-links { display:flex; gap:30px; }
.nav-links a {
    font-size:12px;
    color:#bbb;
    font-weight:600;
}
.nav-links a:hover { color:var(--red); }

.cart-button {
    background:#202020;
    color:white;
    border:1px solid #444;
    border-radius:5px;
    padding:12px 17px;
}
.cart-button b {
    background:var(--red);
    padding:3px 7px;
    border-radius:20px;
    margin-left:5px;
}

/* HERO */

.hero {
    min-height:570px;
    padding:80px 9%;
    display:grid;
    grid-template-columns:1.1fr .9fr;
    align-items:center;
    background:
        radial-gradient(ellipse at 75% 50%,#571616 0%,transparent 48%),
        linear-gradient(120deg,#090909,#171010);
    overflow:hidden;
}

.eyebrow {
    font-size:10px;
    color:var(--orange);
    letter-spacing:3px;
    font-weight:800;
}

.hero h1 {
    font:900 clamp(65px,8vw,110px)/.86 "Barlow Condensed",sans-serif;
    font-style:italic;
    margin:25px 0;
}

.hero h1 span { color:var(--red); }

.hero p {
    color:#aaa;
    max-width:440px;
    line-height:1.9;
    font-size:14px;
}

.primary {
    display:inline-block;
    background:var(--red);
    color:white;
    padding:16px 24px;
    border:0;
    font-size:11px;
    font-weight:800;
    letter-spacing:1px;
    margin-top:28px;
    border-radius:3px;
    transition:.25s;
}

.primary:hover {
    background:var(--orange);
    transform:translateY(-3px);
}

.hero-stats {
    display:flex;
    gap:40px;
    margin-top:55px;
}

.hero-stats strong {
    display:block;
    font-size:22px;
}
.hero-stats small {
    color:#888;
    font-size:10px;
}

.hero-art {
    height:350px;
    display:flex;
    justify-content:center;
    align-items:center;
    position:relative;
}

.hero-art:before {
    content:"";
    width:330px;
    height:330px;
    position:absolute;
    border-radius:50%;
    background:radial-gradient(circle,#ff303855,transparent 70%);
}

.hero-art:after {
    content:"";
    position:absolute;
    width:100%;
    height:2px;
    background:linear-gradient(90deg,transparent,var(--red),transparent);
    transform:rotate(-15deg);
    box-shadow:0 0 30px var(--red);
}

.hero-car {
    font-size:190px;
    z-index:2;
    transform:rotate(-12deg);
    filter:drop-shadow(0 25px 20px #000);
    animation:float 3s ease-in-out infinite;
}

@keyframes float {
    50% { transform:translateY(-15px) rotate(-12deg); }
}

.hero-art-label {
    position:absolute;
    bottom:0;
    color:#888;
    font-size:10px;
    letter-spacing:5px;
}

/* TICKER */

.ticker {
    overflow:hidden;
    white-space:nowrap;
    background:var(--red);
    padding:13px;
    font:800 18px "Barlow Condensed",sans-serif;
    letter-spacing:3px;
}
.ticker span {
    display:inline-block;
    animation:slide 22s linear infinite;
}
@keyframes slide {
    to { transform:translateX(-50%); }
}

/* SECTION */

.section { padding:85px 8%; }

.heading {
    display:flex;
    justify-content:space-between;
    align-items:end;
    margin-bottom:35px;
}
.heading h2 {
    font:900 52px "Barlow Condensed",sans-serif;
    margin-top:8px;
}
.heading h2 span { color:var(--red); }
.heading p { color:#888; font-size:12px; }

/* SHOP */

.tools {
    display:flex;
    gap:12px;
    margin-bottom:30px;
}
.tools input,.tools select {
    background:#171717;
    border:1px solid #333;
    color:white;
    padding:14px;
    border-radius:4px;
    outline:none;
}
.tools input { flex:1; min-width:0; }
.tools select { min-width:150px; }
.tools input:focus { border-color:var(--red); }

.products {
    display:grid;
    grid-template-columns:repeat(4,1fr);
    gap:20px;
}

.product {
    background:var(--panel);
    border:1px solid var(--border);
    border-radius:7px;
    overflow:hidden;
    transition:.25s;
}
.product:hover {
    transform:translateY(-6px);
    border-color:var(--red);
}

.car-image {
    height:205px;
    display:flex;
    justify-content:center;
    align-items:center;
    position:relative;
    overflow:hidden;
    background:linear-gradient(135deg,#3b1919,#171010);
}
.car-image.blue { background:linear-gradient(135deg,#193d6b,#10131d); }
.car-image.orange { background:linear-gradient(135deg,#77401a,#17100b); }
.car-image.green { background:linear-gradient(135deg,#174a31,#101a14); }
.car-image.purple { background:linear-gradient(135deg,#49275e,#171020); }
.car-image.silver { background:linear-gradient(135deg,#555,#171717); }

.car-image:after {
    content:"";
    position:absolute;
    bottom:35px;
    left:15%;
    width:70%;
    height:25px;
    background:#0009;
    filter:blur(12px);
}

.car-emoji {
    font-size:95px;
    z-index:1;
    filter:drop-shadow(0 12px 8px #000);
    transition:.3s;
}
.product:hover .car-emoji {
    transform:scale(1.12) rotate(-8deg);
}

.tag {
    position:absolute;
    top:13px;
    left:13px;
    background:var(--red);
    padding:6px 9px;
    font-size:9px;
    font-weight:800;
    z-index:2;
}

.scale {
    position:absolute;
    bottom:12px;
    right:12px;
    font-size:9px;
    letter-spacing:2px;
    color:#ddd;
}

.product-info { padding:17px; }
.category {
    color:var(--orange);
    font-size:10px;
    letter-spacing:2px;
}
.product-info h3 {
    margin:10px 0 18px;
    font-size:14px;
}
.product-bottom {
    display:flex;
    align-items:center;
    justify-content:space-between;
    gap:5px;
}
.price {
    font-size:20px;
    font-weight:800;
}
.stock {
    display:block;
    color:#888;
    font-size:10px;
    margin-top:5px;
}
.add {
    background:transparent;
    border:1px solid var(--red);
    color:white;
    padding:10px 12px;
    font-size:10px;
    font-weight:800;
    border-radius:3px;
}
.add:hover { background:var(--red); }
.empty {
    color:#888;
    padding:30px;
    text-align:center;
}

/* COLLECTIONS */

.collections { background:#111; }
.collection-grid {
    display:grid;
    grid-template-columns:repeat(3,1fr);
    gap:18px;
}
.collection {
    min-height:250px;
    padding:28px;
    border-radius:5px;
    cursor:pointer;
    position:relative;
    overflow:hidden;
    transition:.25s;
}
.collection:hover { transform:translateY(-5px); }
.collection.red { background:linear-gradient(135deg,#791e1e,#201010); }
.collection.blue { background:linear-gradient(135deg,#1d477c,#101724); }
.collection.orange { background:linear-gradient(135deg,#874719,#21130c); }
.collection small { color:#ddd; letter-spacing:2px; }
.collection h3 {
    font:900 39px "Barlow Condensed",sans-serif;
    margin-top:70px;
}
.collection p { color:#ccc; font-size:12px; margin-top:8px; }
.collection strong {
    position:absolute;
    right:25px;
    bottom:20px;
    font-size:30px;
}

/* DASHBOARD */

.dashboard { background:#090909; }

.demo-label {
    color:#4bdc92;
    font-size:10px;
    letter-spacing:2px;
}

.metrics {
    display:grid;
    grid-template-columns:repeat(4,1fr);
    gap:15px;
    margin-bottom:25px;
}
.metric {
    background:#151515;
    border:1px solid #292929;
    padding:23px;
    border-radius:5px;
}
.metric small { color:#999; font-size:10px; }
.metric h3 { font-size:26px; margin:15px 0 8px; }
.metric p { color:#888; font-size:10px; }

.graphs {
    display:grid;
    grid-template-columns:1fr 1fr;
    gap:20px;
}
.graph {
    background:#151515;
    border:1px solid #292929;
    padding:25px;
    border-radius:5px;
}
.graph h3 { font-size:14px; margin-bottom:25px; }

.bar-row {
    display:grid;
    grid-template-columns:75px 1fr 25px;
    gap:10px;
    align-items:center;
    margin:17px 0;
    font-size:10px;
    color:#bbb;
}
.bar-track {
    height:9px;
    background:#292929;
    border-radius:10px;
    overflow:hidden;
}
.bar-fill {
    height:100%;
    border-radius:10px;
    background:linear-gradient(90deg,var(--red),var(--orange));
}
.donut-wrap {
    display:flex;
    align-items:center;
    justify-content:center;
    gap:30px;
    flex-wrap:wrap;
}
.donut {
    width:155px;
    height:155px;
    border-radius:50%;
    background:conic-gradient(
        #ff3038 0 25%,
        #ff8c27 25% 50%,
        #3679ff 50% 75%,
        #a56bff 75% 100%
    );
    display:grid;
    place-items:center;
}
.donut:after {
    content:"8\\A MODELS";
    white-space:pre;
    text-align:center;
    display:grid;
    place-items:center;
    width:95px;
    height:95px;
    border-radius:50%;
    background:#151515;
    font-size:14px;
    font-weight:800;
}
.legend { font-size:11px; line-height:2.5; color:#bbb; }
.dot {
    display:inline-block;
    width:8px;
    height:8px;
    border-radius:50%;
    margin-right:8px;
}
.note { color:#777; font-size:10px; margin-top:20px; }

/* CART */

.overlay {
    display:none;
    position:fixed;
    inset:0;
    background:#000b;
    z-index:50;
}
.overlay.show { display:block; }

.drawer {
    position:fixed;
    right:-450px;
    top:0;
    height:100%;
    width:min(400px,100%);
    background:#151515;
    z-index:51;
    padding:25px;
    display:flex;
    flex-direction:column;
    transition:.3s;
    border-left:1px solid #333;
}
.drawer.show { right:0; }
.cart-head {
    display:flex;
    justify-content:space-between;
    border-bottom:1px solid #333;
    padding-bottom:20px;
}
.cart-head button {
    background:none;
    color:white;
    border:0;
    font-size:22px;
}
.cart-items { flex:1; overflow:auto; padding-top:20px; }
.cart-item {
    display:flex;
    align-items:center;
    gap:12px;
    border-bottom:1px solid #333;
    padding:15px 0;
}
.cart-icon { font-size:32px; }
.cart-detail { flex:1; font-size:12px; }
.cart-detail p { color:var(--orange); margin:7px 0; }
.quantity { display:flex; gap:12px; align-items:center; }
.quantity button {
    background:#333;
    border:0;
    color:white;
    width:25px;
    height:25px;
}
.remove {
    background:none;
    color:white;
    border:0;
}
.cart-bottom {
    border-top:1px solid #333;
    padding-top:20px;
}
.total {
    display:flex;
    justify-content:space-between;
    font-size:20px;
    margin-bottom:20px;
}
.checkout {
    width:100%;
    padding:15px;
    color:white;
    background:var(--red);
    border:0;
    font-weight:800;
}
.cart-bottom small {
    display:block;
    color:#888;
    font-size:10px;
    text-align:center;
    margin-top:12px;
}

/* FOOTER */

footer {
    background:#111;
    border-top:1px solid #292929;
    padding:50px 20px;
    text-align:center;
}
footer h2 {
    font:900 32px "Barlow Condensed",sans-serif;
    font-style:italic;
}
footer h2 span { color:var(--red); }
footer p { color:#888; font-size:11px; margin-top:12px; }

@media(max-width:1000px) {
    .products { grid-template-columns:repeat(2,1fr); }
    .metrics { grid-template-columns:repeat(2,1fr); }
}
@media(max-width:700px) {
    .navbar { padding:0 5%; }
    .nav-links { display:none; }
    .hero { grid-template-columns:1fr; padding:65px 7%; }
    .hero-art { height:230px; }
    .hero-car { font-size:140px; }
    .section { padding:65px 6%; }
    .heading { display:block; }
    .heading p { margin-top:10px; }
    .tools { flex-direction:column; }
    .tools select { width:100%; }
    .products,.collection-grid,.graphs { grid-template-columns:1fr; }
}
@media(max-width:380px) {
    .metrics { grid-template-columns:1fr; }
}
</style>
</head>

<body>

<header class="navbar">
    <a href="#home" class="logo">HOT<span>WHEELS</span><small>INDIA</small></a>

    <nav class="nav-links">
        <a href="#home">HOME</a>
        <a href="#shop">SHOP</a>
        <a href="#collections">COLLECTIONS</a>
        <a href="#analytics">ANALYTICS</a>
    </nav>

    <button class="cart-button" onclick="openCart()">
        🛒 CART <b id="cartCount">0</b>
    </button>
</header>

<section class="hero" id="home">
    <div>
        <span class="eyebrow">INDIA'S DIE-CAST DESTINATION</span>
        <h1>COLLECT.<br><span>RACE.</span><br>REPEAT.</h1>
        <p>
            Discover legendary miniature machines.
            Explore supercars, JDM icons, muscle cars
            and exclusive collector editions.
        </p>
        <a class="primary" href="#shop">EXPLORE COLLECTION ↗</a>

        <div class="hero-stats">
            <div><strong>100+</strong><small>MODELS</small></div>
            <div><strong>1:64</strong><small>SCALE</small></div>
            <div><strong>₹199</strong><small>STARTING PRICE</small></div>
        </div>
    </div>

    <div class="hero-art">
        <div class="hero-car">🏎️</div>
        <div class="hero-art-label">THE COLLECTOR'S GARAGE</div>
    </div>
</section>

<div class="ticker">
    <span>
        HOT WHEELS INDIA ✦ DIE-CAST CULTURE ✦ COLLECTOR EDITIONS ✦
        SPEED IS EVERYTHING ✦ HOT WHEELS INDIA ✦
        DIE-CAST CULTURE ✦ COLLECTOR EDITIONS ✦
    </span>
</div>

<section class="section" id="shop">
    <div class="heading">
        <div>
            <span class="eyebrow">FIND YOUR NEXT MACHINE</span>
            <h2>THE GARAGE<span>.</span></h2>
        </div>
        <p>Legendary cars. Miniature perfection.</p>
    </div>

    <div class="tools">
        <input id="search" placeholder="🔍 Search your dream car...">
        <select id="category">
            <option value="All">All Collections</option>
            <option value="Supercars">Supercars</option>
            <option value="JDM">JDM</option>
            <option value="Muscle">Muscle Cars</option>
            <option value="Classics">Classics</option>
            <option value="Fantasy">Fantasy</option>
        </select>
        <select id="sort">
            <option value="default">Featured</option>
            <option value="low">Price: Low to High</option>
            <option value="high">Price: High to Low</option>
        </select>
    </div>

    <div class="products" id="products"></div>
    <p id="empty" class="empty" hidden>No cars found. Try another search.</p>
</section>

<section class="section collections" id="collections">
    <div class="heading">
        <div>
            <span class="eyebrow">BUILT FOR COLLECTORS</span>
            <h2>EXPLORE WORLDS<span>.</span></h2>
        </div>
    </div>

    <div class="collection-grid">
        <div class="collection red" onclick="choose('Supercars')">
            <small>01 / PERFORMANCE</small>
            <h3>SUPERCARS</h3>
            <p>Born to dominate the road.</p>
            <strong>↗</strong>
        </div>

        <div class="collection blue" onclick="choose('JDM')">
            <small>02 / STREET CULTURE</small>
            <h3>JDM LEGENDS</h3>
            <p>Japanese automotive icons.</p>
            <strong>↗</strong>
        </div>

        <div class="collection orange" onclick="choose('Muscle')">
            <small>03 / AMERICAN POWER</small>
            <h3>MUSCLE CARS</h3>
            <p>Classic American horsepower.</p>
            <strong>↗</strong>
        </div>
    </div>
</section>

<section class="section dashboard" id="analytics">
    <div class="heading">
        <div>
            <span class="eyebrow">COLLECTOR INTELLIGENCE</span>
            <h2>GARAGE INSIGHTS<span>.</span></h2>
        </div>
        <span class="demo-label">● DEMO ANALYTICS</span>
    </div>

    <div class="metrics">
        <div class="metric">
            <small>CATALOG VALUE</small>
            <h3 id="catalogValue">₹0</h3>
            <p>Total listed stock value</p>
        </div>
        <div class="metric">
            <small>AVAILABLE MODELS</small>
            <h3 id="modelCount">0</h3>
            <p>Models in catalogue</p>
        </div>
        <div class="metric">
            <small>SHOPPING CART</small>
            <h3 id="cartValue">₹0</h3>
            <p>Current cart value</p>
        </div>
        <div class="metric">
            <small>COLLECTOR STATUS</small>
            <h3 style="color:#4bdc92">ACTIVE</h3>
            <p>Your garage is ready</p>
        </div>
    </div>

    <div class="graphs">
        <div class="graph">
            <h3>Collection Distribution</h3>
            <div class="donut-wrap">
                <div class="donut"></div>
                <div class="legend">
                    <div><i class="dot" style="background:#ff3038"></i>Supercars</div>
                    <div><i class="dot" style="background:#ff8c27"></i>JDM</div>
                    <div><i class="dot" style="background:#3679ff"></i>Muscle</div>
                    <div><i class="dot" style="background:#a56bff"></i>Others</div>
                </div>
            </div>
        </div>

        <div class="graph">
            <h3>Product Price Comparison</h3>
            <div id="priceBars"></div>
        </div>
    </div>

    <p class="note">
        All analytics shown here are sample catalogue data, not actual sales.
    </p>
</section>

<div class="overlay" id="overlay" onclick="closeCart()"></div>

<aside class="drawer" id="drawer">
    <div class="cart-head">
        <h2>YOUR GARAGE 🏎️</h2>
        <button onclick="closeCart()">✕</button>
    </div>

    <div class="cart-items" id="cartItems"></div>

    <div class="cart-bottom">
        <div class="total">
            <span>Total</span>
            <strong id="total">₹0</strong>
        </div>
        <button class="checkout" onclick="checkout()">PROCEED TO CHECKOUT →</button>
        <small>Demo only. No actual payment will be collected.</small>
    </div>
</aside>

<footer>
    <h2>HOT<span>WHEELS</span> INDIA</h2>
    <p>For the love of miniature machines.</p>
    <p>Independent demo store concept. Hot Wheels is a Mattel trademark.</p>
    <p>© 2026 Hot Wheels India Demo Store</p>
</footer>

<script>
const cars = [
 {id:1,name:"Lamborghini Huracán",category:"Supercars",price:299,stock:12,emoji:"🏎️",color:"",tag:"POPULAR"},
 {id:2,name:"Nissan Skyline GT-R",category:"JDM",price:249,stock:8,emoji:"🚘",color:"blue",tag:"JDM ICON"},
 {id:3,name:"Ford Mustang GT",category:"Muscle",price:279,stock:15,emoji:"🏎️",color:"red",tag:"CLASSIC"},
 {id:4,name:"Porsche 911 Carrera",category:"Supercars",price:349,stock:5,emoji:"🚗",color:"silver",tag:"PREMIUM"},
 {id:5,name:"Toyota Supra",category:"JDM",price:299,stock:9,emoji:"🚙",color:"orange",tag:"TRENDING"},
 {id:6,name:"Chevrolet Camaro",category:"Muscle",price:259,stock:11,emoji:"🏎️",color:"purple",tag:"COLLECTOR"},
 {id:7,name:"Volkswagen Beetle",category:"Classics",price:199,stock:20,emoji:"🚕",color:"green",tag:"VINTAGE"},
 {id:8,name:"Twin Mill",category:"Fantasy",price:399,stock:4,emoji:"🏎️",color:"blue",tag:"SPECIAL"}
];

let cart = [];

try {
    cart = JSON.parse(localStorage.getItem("hwIndiaCart") || "[]");
    if (!Array.isArray(cart)) cart = [];
} catch(e) {
    cart = [];
}

function rupees(n) {
    return "₹" + n.toLocaleString("en-IN");
}

function render() {
    let search = document.getElementById("search").value.toLowerCase();
    let category = document.getElementById("category").value;
    let sort = document.getElementById("sort").value;

    let list = cars.filter(c =>
        c.name.toLowerCase().includes(search) &&
        (category === "All" || c.category === category)
    );

    if (sort === "low") list.sort((a,b) => a.price-b.price);
    if (sort === "high") list.sort((a,b) => b.price-a.price);

    document.getElementById("products").innerHTML = list.map(c => `
        <article class="product">
            <div class="car-image ${c.color}">
                <span class="tag">${c.tag}</span>
                <span class="car-emoji">${c.emoji}</span>
                <span class="scale">1:64 SCALE</span>
            </div>
            <div class="product-info">
                <span class="category">${c.category}</span>
                <h3>${c.name}</h3>
                <div class="product-bottom">
                    <div>
                        <span class="price">${rupees(c.price)}</span>
                        <span class="stock">${c.stock} in stock</span>
                    </div>
                    <button class="add" onclick="add(${c.id})">+ ADD</button>
                </div>
            </div>
        </article>
    `).join("");

    document.getElementById("empty").hidden = list.length !== 0;
}

function save() {
    localStorage.setItem("hwIndiaCart",JSON.stringify(cart));
    renderCart();
    updateDashboard();
}

function add(id) {
    let car = cars.find(c => c.id === id);
    let item = cart.find(c => c.id === id);

    if (item && item.qty >= car.stock) {
        alert("Maximum stock reached!");
        return;
    }

    if (item) item.qty++;
    else cart.push({id:id,qty:1});

    save();
}

function change(id,amount) {
    let item = cart.find(c => c.id === id);
    let car = cars.find(c => c.id === id);
    if (!item || !car) return;

    item.qty += amount;

    if (item.qty <= 0) {
        cart = cart.filter(c => c.id !== id);
    } else if (item.qty > car.stock) {
        item.qty = car.stock;
        alert("Available stock limit reached!");
    }
    save();
}

function removeItem(id) {
    cart = cart.filter(c => c.id !== id);
    save();
}

function renderCart() {
    let total = 0;
    let count = 0;
    let html = "";

    cart.forEach(item => {
        let car = cars.find(c => c.id === item.id);
        if (!car) return;

        total += car.price * item.qty;
        count += item.qty;

        html += `
        <div class="cart-item">
            <div class="cart-icon">${car.emoji}</div>
            <div class="cart-detail">
                <strong>${car.name}</strong>
                <p>${rupees(car.price)}</p>
                <div class="quantity">
                    <button onclick="change(${car.id},-1)">−</button>
                    <span>${item.qty}</span>
                    <button onclick="change(${car.id},1)">+</button>
                </div>
            </div>
            <button class="remove" onclick="removeItem(${car.id})">✕</button>
        </div>`;
    });

    document.getElementById("cartItems").innerHTML =
        html || '<p style="color:#999">Your garage is empty. Start collecting!</p>';

    document.getElementById("cartCount").textContent = count;
    document.getElementById("total").textContent = rupees(total);
}

function updateDashboard() {
    let inventory = cars.reduce((sum,c) => sum+c.price*c.stock,0);

    let value = cart.reduce((sum,item) => {
        let car = cars.find(c => c.id === item.id);
        return sum + (car ? car.price*item.qty : 0);
    },0);

    document.getElementById("catalogValue").textContent = rupees(inventory);
    document.getElementById("modelCount").textContent = cars.length;
    document.getElementById("cartValue").textContent = rupees(value);

    document.getElementById("priceBars").innerHTML = cars.slice(0,6).map(c => `
        <div class="bar-row">
            <span>${c.name.split(" ")[0]}</span>
            <div class="bar-track">
                <div class="bar-fill" style="width:${c.price/400*100}%"></div>
            </div>
            <span>${c.price}</span>
        </div>
    `).join("");
}

function openCart() {
    document.getElementById("drawer").classList.add("show");
    document.getElementById("overlay").classList.add("show");
}

function closeCart() {
    document.getElementById("drawer").classList.remove("show");
    document.getElementById("overlay").classList.remove("show");
}

function choose(category) {
    document.getElementById("category").value = category;
    render();
    document.getElementById("shop").scrollIntoView({behavior:"smooth"});
}

function checkout() {
    if (!cart.length) {
        alert("Your garage is empty!");
        return;
    }
    alert("This is a demo checkout. No real order or payment has been created.");
}

document.getElementById("search").addEventListener("input",render);
document.getElementById("category").addEventListener("change",render);
document.getElementById("sort").addEventListener("change",render);

render();
renderCart();
updateDashboard();
</script>

</body>
</html>
