<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>VAMSI Die-Cast | Official Hot Wheels Style Store</title>
    <style>
        :root {
            --primary-red: #e61919;
            --flame-orange: #ff6a00;
            --track-blue: #0055cc;
            --dark-bg: #111317;
            --card-bg: #1c2026;
            --text-light: #ffffff;
            --text-muted: #a0aab5;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: var(--dark-bg);
            color: var(--text-light);
        }

        /* Header & Navigation */
        header {
            background: linear-gradient(90deg, #000000, #1a1a1a);
            border-bottom: 4px solid var(--flame-orange);
            padding: 1rem 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .brand-logo {
            font-size: 2rem;
            font-weight: 900;
            font-style: italic;
            letter-spacing: 2px;
            background: linear-gradient(45deg, #ffcc00, var(--flame-orange), var(--primary-red));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-transform: uppercase;
        }

        .brand-logo span {
            font-size: 0.9rem;
            display: block;
            letter-spacing: 4px;
            -webkit-text-fill-color: var(--text-light);
            font-style: normal;
        }

        .nav-actions {
            display: flex;
            align-items: center;
            gap: 1.2rem;
        }

        .nav-link {
            color: var(--text-light);
            text-decoration: none;
            font-weight: 600;
            transition: color 0.2s;
        }

        .nav-link:hover {
            color: var(--flame-orange);
        }

        .cart-btn {
            background-color: var(--flame-orange);
            color: white;
            border: none;
            padding: 0.7rem 1.3rem;
            border-radius: 30px;
            font-weight: bold;
            cursor: pointer;
            font-size: 1rem;
            transition: transform 0.2s, background 0.2s;
        }

        .cart-btn:hover {
            background-color: var(--primary-red);
            transform: scale(1.05);
        }

        /* Hero Banner */
        .hero {
            background: linear-gradient(135deg, var(--track-blue) 0%, #002255 60%, var(--primary-red) 100%);
            padding: 4rem 5%;
            text-align: center;
            border-bottom: 5px solid #ffcc00;
        }

        .hero h1 {
            font-size: 3rem;
            font-weight: 900;
            font-style: italic;
            text-transform: uppercase;
            margin-bottom: 0.5rem;
            text-shadow: 3px 3px 0px #000;
        }

        .hero p {
            font-size: 1.2rem;
            color: #f0f4f8;
            max-width: 600px;
            margin: 0 auto 1.5rem;
        }

        /* Filter Tabs */
        .filters {
            display: flex;
            justify-content: center;
            gap: 1rem;
            padding: 2rem 5% 1rem;
            flex-wrap: wrap;
        }

        .filter-btn {
            background: var(--card-bg);
            color: var(--text-light);
            border: 2px solid #2e343d;
            padding: 0.5rem 1.2rem;
            border-radius: 20px;
            cursor: pointer;
            font-weight: 600;
            transition: 0.2s;
        }

        .filter-btn.active, .filter-btn:hover {
            border-color: var(--flame-orange);
            background: var(--flame-orange);
            color: #fff;
        }

        /* Product Grid */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 1.5rem 5% 4rem;
        }

        .car-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(270px, 1fr));
            gap: 2rem;
        }

        .car-card {
            background: var(--card-bg);
            border-radius: 15px;
            overflow: hidden;
            border: 2px solid #2a3038;
            transition: transform 0.3s, border-color 0.3s;
            display: flex;
            flex-direction: column;
        }

        .car-card:hover {
            transform: translateY(-8px);
            border-color: var(--flame-orange);
            box-shadow: 0 10px 25px rgba(255, 106, 0, 0.25);
        }

        .car-visual {
            height: 190px;
            position: relative;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 1rem;
            overflow: hidden;
        }

        .vamsi-car-stamp {
            position: absolute;
            top: 12px;
            left: 12px;
            background: linear-gradient(45deg, #ffcc00, #ff6a00);
            color: #000;
            font-weight: 900;
            font-style: italic;
            font-size: 0.85rem;
            padding: 4px 10px;
            border-radius: 4px;
            letter-spacing: 1px;
            box-shadow: 2px 2px 0px #000;
            z-index: 2;
        }

        .scale-badge {
            position: absolute;
            top: 12px;
            right: 12px;
            background: rgba(0, 0, 0, 0.7);
            color: #fff;
            font-size: 0.75rem;
            padding: 4px 8px;
            border-radius: 4px;
            font-weight: bold;
        }

        .diecast-svg {
            width: 220px;
            height: auto;
            filter: drop-shadow(0 10px 8px rgba(0,0,0,0.6));
            transition: transform 0.3s;
        }

        .car-card:hover .diecast-svg {
            transform: scale(1.08) rotate(-2deg);
        }

        .car-info {
            padding: 1.3rem;
            display: flex;
            flex-direction: column;
            flex-grow: 1;
        }

        .car-series {
            color: var(--flame-orange);
            font-size: 0.8rem;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .car-title {
            font-size: 1.25rem;
            margin: 0.3rem 0 0.6rem;
            font-weight: 700;
        }

        .car-desc {
            color: var(--text-muted);
            font-size: 0.9rem;
            line-height: 1.4;
            margin-bottom: 1.2rem;
            flex-grow: 1;
        }

        .card-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 1px solid #2e343d;
            padding-top: 1rem;
        }

        .price {
            font-size: 1.4rem;
            font-weight: 800;
            color: #ffcc00;
        }

        .buy-btn {
            background: linear-gradient(45deg, var(--primary-red), var(--flame-orange));
            color: white;
            border: none;
            padding: 0.6rem 1.2rem;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            transition: opacity 0.2s;
        }

        .buy-btn:hover {
            opacity: 0.9;
        }

        /* Contact Section */
        .contact-section {
            background: #16191f;
            border-top: 3px solid #2a3038;
            padding: 4rem 5%;
        }

        .contact-container {
            max-width: 600px;
            margin: 0 auto;
            background: var(--card-bg);
            padding: 2rem;
            border-radius: 15px;
            border: 2px solid #2e343d;
        }

        .contact-container h2 {
            text-align: center;
            font-size: 1.8rem;
            margin-bottom: 0.5rem;
            color: #ffcc00;
            text-transform: uppercase;
            font-style: italic;
        }

        .contact-container p {
            text-align: center;
            color: var(--text-muted);
            margin-bottom: 1.5rem;
            font-size: 0.95rem;
        }

        .form-group {
            margin-bottom: 1.2rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.4rem;
            font-weight: 600;
            font-size: 0.9rem;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 0.75rem 1rem;
            border-radius: 8px;
            border: 1px solid #38404c;
            background: var(--dark-bg);
            color: var(--text-light);
            font-size: 1rem;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: var(--flame-orange);
        }

        .submit-btn {
            width: 100%;
            background: linear-gradient(45deg, var(--primary-red), var(--flame-orange));
            color: white;
            border: none;
            padding: 0.85rem;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: bold;
            cursor: pointer;
            transition: opacity 0.2s;
        }

        .submit-btn:hover {
            opacity: 0.9;
        }

        /* Cart Modal */
        .modal {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(0, 0, 0, 0.8);
            z-index: 200;
            justify-content: center;
            align-items: center;
            padding: 1rem;
        }

        .modal-content {
            background: var(--card-bg);
            width: 100%;
            max-width: 450px;
            border-radius: 15px;
            padding: 1.5rem;
