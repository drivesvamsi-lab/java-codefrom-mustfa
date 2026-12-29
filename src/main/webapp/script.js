
const products = [
    {
        id: 1,
        name: "Lamborghini Huracán",
        category: "Supercars",
        price: 299,
        stock: 12,
        emoji: "🏎️",
        color: "car-yellow",
        tag: "POPULAR"
    },
    {
        id: 2,
        name: "Nissan Skyline GT-R",
        category: "JDM",
        price: 249,
        stock: 8,
        emoji: "🚘",
        color: "car-blue",
        tag: "JDM ICON"
    },
    {
        id: 3,
        name: "Ford Mustang GT",
        category: "Muscle",
        price: 279,
        stock: 15,
        emoji: "🏎️",
        color: "car-red",
        tag: "CLASSIC"
    },
    {
        id: 4,
        name: "Porsche 911 Carrera",
        category: "Supercars",
        price: 349,
        stock: 5,
        emoji: "🚗",
        color: "car-white",
        tag: "PREMIUM"
    },
    {
        id: 5,
        name: "Toyota Supra",
        category: "JDM",
        price: 299,
        stock: 9,
        emoji: "🚙",
        color: "car-orange",
        tag: "TRENDING"
    },
    {
        id: 6,
        name: "Chevrolet Camaro",
        category: "Muscle",
        price: 259,
        stock: 11,
        emoji: "🏎️",
        color: "car-purple",
        tag: "COLLECTOR"
    },
    {
        id: 7,
        name: "Volkswagen Beetle",
        category: "Classics",
        price: 199,
        stock: 20,
        emoji: "🚕",
        color: "car-yellow",
        tag: "VINTAGE"
    },
    {
        id: 8,
        name: "Twin Mill",
        category: "Fantasy",
        price: 399,
        stock: 4,
        emoji: "🏎️",
        color: "car-green",
        tag: "SPECIAL"
    }
];

let cart = JSON.parse(localStorage.getItem("hotwheelsCart") || "[]");

const money = amount =>
    "₹" + amount.toLocaleString("en-IN");

function renderProducts() {
    const grid = document.getElementById("productGrid");
    const search = document.getElementById("searchInput")
        .value.toLowerCase();

    const category = document.getElementById("categoryFilter").value;
    const sort = document.getElementById("sortFilter").value;

    let filtered = products.filter(product => {
        const matchesSearch =
            product.name.toLowerCase().includes(search);

        const matchesCategory =
            category === "All" || product.category === category;

        return matchesSearch && matchesCategory;
    });

    if (sort === "low") {
        filtered.sort((a, b) => a.price - b.price);
    }

    if (sort === "high") {
        filtered.sort((a, b) => b.price - a.price);
    }

    grid.innerHTML = filtered.map(product => `
        <article class="product-card">
            <div class="product-image ${product.color}">
                <span class="product-tag">${product.tag}</span>
                <div class="car-emoji">${product.emoji}</div>
                <span class="scale-label">1:64 SCALE</span>
            </div>

            <div class="product-info">
                <span class="product-category">${product.category}</span>
                <h3>${product.name}</h3>

                <div class="product-bottom">
                    <div>
                        <strong>${money(product.price)}</strong>
                        <small>${product.stock} in stock</small>
                    </div>

                    <button
                        class="add-button"
                        onclick="addToCart(${product.id})"
                        ${product.stock === 0 ? "disabled" : ""}>
                        ${product.stock === 0 ? "SOLD OUT" : "+ ADD"}
                    </button>
                </div>
            </div>
        </article>
    `).join("");

    document.getElementById("emptyMessage").hidden =
        filtered.length !== 0;
}

function addToCart(id) {
    const product = products.find(p => p.id === id);
    const existing = cart.find(item => item.id === id);

    if (!product || (existing && existing.quantity >= product.stock)) {
        alert("Maximum available stock reached!");
        return;
    }

    if (existing) {
        existing.quantity++;
    } else {
        cart.push({
            id: product.id,
            quantity: 1
        });
    }

    saveCart();
}

function saveCart() {
    localStorage.setItem("hotwheelsCart", JSON.stringify(cart));
    renderCart();
    updateDashboard();
}

function renderCart() {
    const container = document.getElementById("cartItems");

    let total = 0;
    let count = 0;

    if (cart.length === 0) {
        container.innerHTML = "<p>Your garage is empty. Start collecting!</p>";
    } else {
        container.innerHTML = cart.map(item => {
            const product = products.find(p => p.id === item.id);

            if (!product) return "";

            total += product.price * item.quantity;
            count += item.quantity;

            return `
                <div class="cart-item">
                    <div class="cart-item-icon">${product.emoji}</div>

                    <div class="cart-item-details">
                        <strong>${product.name}</strong>
                        <span>${money(product.price)}</span>

                        <div class="quantity-controls">
                            <button onclick="changeQuantity(${item.id}, -1)">−</button>
                            <span>${item.quantity}</span>
                            <button onclick="changeQuantity(${item.id}, 1)">+</button>
                        </div>
                    </div>

                    <button class="remove-btn"
                        onclick="removeFromCart(${item.id})">✕</button>
                </div>
            `;
        }).join("");
    }

    document.getElementById("cart-count").textContent = count;
    document.getElementById("cartTotal").textContent = money(total);
}

function changeQuantity(id, change) {
    const item = cart.find(p => p.id === id);
    const product = products.find(p => p.id === id);

    if (!item || !product) return;

    item.quantity += change;

    if (item.quantity <= 0) {
        cart = cart.filter(p => p.id !== id);
    } else if (item.quantity > product.stock) {
        item.quantity = product.stock;
        alert("Available stock limit reached.");
    }

    saveCart();
}

function removeFromCart(id) {
    cart = cart.filter(item => item.id !== id);
    saveCart();
}

function toggleCart() {
    document.getElementById("cartDrawer").classList.add("active");
    document.getElementById("cartOverlay").classList.add("active");
}

function closeCart() {
    document.getElementById("cartDrawer").classList.remove("active");
    document.getElementById("cartOverlay").classList.remove("active");
}

function checkout() {
    if (cart.length === 0) {
        alert("Your garage is empty!");
        return;
    }

    alert("Demo checkout successful! No real order or payment was created.");
}

function filterCollection(category) {
    document.getElementById("categoryFilter").value = category;
    renderProducts();
    document.getElementById("shop").scrollIntoView({
        behavior: "smooth"
    });
}

function updateDashboard() {
    const catalogValue = products.reduce(
        (sum, p) => sum + p.price * p.stock, 0
    );

    const cartValue = cart.reduce((sum, item) => {
        const product = products.find(p => p.id === item.id);
        return sum + (product ? product.price * item.quantity : 0);
    }, 0);

    document.getElementById("catalogValue").textContent =
        money(catalogValue);

    document.getElementById("modelCount").textContent =
        products.length;

    document.getElementById("cartValue").textContent =
        money(cartValue);
}

// ANALYTICS GRAPHS
function createCharts() {
    const categoryCounts = {};

    products.forEach(product => {
        categoryCounts[product.category] =
            (categoryCounts[product.category] || 0) + 1;
    });

    new Chart(document.getElementById("categoryChart"), {
        type: "doughnut",
        data: {
            labels: Object.keys(categoryCounts),
            datasets: [{
                data: Object.values(categoryCounts),
                backgroundColor: [
                    "#ff3838",
                    "#ff982b",
                    "#387bff",
                    "#b47aff",
                    "#42c98a",
                    "#e5d44c"
                ],
                borderWidth: 0
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: true,
            plugins: {
                legend: {
                    position: "bottom",
                    labels: {
                        color: "#dddddd",
                        padding: 18
                    }
                }
            }
        }
    });

    new Chart(document.getElementById("priceChart"), {
        type: "bar",
        data: {
            labels: products.map(p => p.name),
            datasets: [{
                label: "Price in INR",
                data: products.map(p => p.price),
                backgroundColor: "#ff493d",
                borderRadius: 6
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: true,
            scales: {
                x: {
                    ticks: {
                        color: "#aaaaaa",
                        maxRotation: 45,
                        minRotation: 30
                    },
                    grid: { display: false }
                },
                y: {
                    ticks: {
                        color: "#aaaaaa",
                        callback: value => "₹" + value
                    },
                    grid: {
                        color: "#292929"
                    },
                    beginAtZero: true
                }
            },
            plugins: {
                legend: { display: false }
            }
        }
    });
}

// INITIALIZE
document.addEventListener("DOMContentLoaded", () => {
    renderProducts();
    renderCart();
    updateDashboard();
    createCharts();

    document.getElementById("searchInput")
        .addEventListener("input", renderProducts);

    document.getElementById("categoryFilter")
        .addEventListener("change", renderProducts);

    document.getElementById("sortFilter")
        .addEventListener("change", renderProducts);
});
