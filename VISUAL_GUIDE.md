# 📱 App Screen Flow Guide

## 🌟 Complete User Journey

```
┌─────────────────┐
│  SPLASH SCREEN  │ ← App opens with animated logo
│   (3 seconds)   │   Purple gradient background
└────────┬────────┘   ShopHub branding
         │
         v
┌─────────────────┐
│   HOME SCREEN   │ ← Main landing page
├─────────────────┤
│ • App Bar       │   - Logo + Cart badge
│ • Search Bar    │   - Tap to search
│ • Banner        │   - MEGA SALE promo
│ • Categories    │   - Horizontal scroll (6 categories)
│ • Featured      │   - 2x2 grid of products
│ • New Arrivals  │   - Vertical list
└────────┬────────┘
         │
    ┌────┴────┬─────────┬──────────┐
    v         v         v          v
┌───────┐ ┌────────┐ ┌──────┐ ┌─────────┐
│PRODUCT│ │  CART  │ │SEARCH│ │ PROFILE │
│ LIST  │ │        │ │      │ │         │
└───────┘ └────────┘ └──────┘ └─────────┘
```

## 🏠 Home Screen (Main Hub)

```
╔═══════════════════════════════════════╗
║  [🛍️]  ShopHub        [❤️] [🛒(2)]    ║
╠═══════════════════════════════════════╣
║  🔍 Search products...                ║
╠═══════════════════════════════════════╣
║  ╔═══════════════════════════════╗   ║
║  ║     MEGA SALE                 ║   ║
║  ║     Up to 50% OFF             ║   ║
║  ║     [Shop Now]                ║   ║
║  ╚═══════════════════════════════╝   ║
╠═══════════════════════════════════════╣
║  Categories (scroll →)                ║
║  [📱]  [👕]  [👟]  [🎒]  [💄]  [🏠]   ║
║  Elec  Cloth Shoes  Accs  Beauty Home║
╠═══════════════════════════════════════╣
║  Featured Products        [See All] → ║
║  ┌─────────┐  ┌─────────┐            ║
║  │  [Img]  │  │  [Img]  │            ║
║  │19% OFF  │  │25% OFF  │            ║
║  │Nike Air │  │Headphone│            ║
║  │⭐ 4.5   │  │⭐ 4.8   │            ║
║  │$129.99  │  │$299.99  │            ║
║  └─────────┘  └─────────┘            ║
║  ┌─────────┐  ┌─────────┐            ║
║  │  [Img]  │  │  [Img]  │            ║
║  │   ...   │  │   ...   │            ║
║  └─────────┘  └─────────┘            ║
╠═══════════════════════════════════════╣
║  New Arrivals                         ║
║  ┌───────────────────────────────┐   ║
║  │ [IMG] Leather Jacket     NEW  │   ║
║  │       StyleCo                 │   ║
║  │       $249.99      ⭐ 4.3     │   ║
║  └───────────────────────────────┘   ║
╠═══════════════════════════════════════╣
║  [🏠] [📱] [🛒] [👤]  ← Bottom Nav    ║
╚═══════════════════════════════════════╝
```

## 📱 Product List Screen

```
╔═══════════════════════════════════════╗
║  ← Products               [≡ Filter]  ║
╠═══════════════════════════════════════╣
║  🔍 Search products... [X]            ║
╠═══════════════════════════════════════╣
║  [All] [Electronics] [Clothing] ...  ║
╠═══════════════════════════════════════╣
║  ┌─────────┐  ┌─────────┐            ║
║  │ [Image] │  │ [Image] │            ║
║  │ ❤️ 25%  │  │ ❤️      │            ║
║  │ Product │  │ Product │            ║
║  │ Name    │  │ Name    │            ║
║  │ ⭐ 4.5  │  │ ⭐ 4.2  │            ║
║  │ $99.99  │  │ $149.99 │            ║
║  └─────────┘  └─────────┘            ║
║  ┌─────────┐  ┌─────────┐            ║
║  │   ...   │  │   ...   │            ║
║  └─────────┘  └─────────┘            ║
╚═══════════════════════════════════════╝
```

## 🛒 Shopping Cart Screen

```
╔═══════════════════════════════════════╗
║  ← Shopping Cart                      ║
╠═══════════════════════════════════════╣
║  ┌───────────────────────────────┐   ║
║  │ [IMG] Nike Air Max 270        │   ║
║  │       $129.99                 │   ║
║  │       [➖] 2 [➕]         [🗑️]  │   ║
║  └───────────────────────────────┘   ║
║  ┌───────────────────────────────┐   ║
║  │ [IMG] Wireless Headphones     │   ║
║  │       $299.99                 │   ║
║  │       [➖] 1 [➕]         [🗑️]  │   ║
║  └───────────────────────────────┘   ║
╠═══════════════════════════════════════╣
║  Subtotal:              $559.97       ║
║  Shipping:              $0.00         ║
║  Tax (8%):              $44.80        ║
║  ─────────────────────────────────    ║
║  Total:                 $604.77       ║
║                                       ║
║  [    Proceed to Checkout    ]        ║
╚═══════════════════════════════════════╝
```

## 👤 Profile Screen

```
╔═══════════════════════════════════════╗
║  Profile                       [⚙️]   ║
╠═══════════════════════════════════════╣
║              👤                       ║
║          John Doe                     ║
║     john.doe@example.com              ║
╠═══════════════════════════════════════╣
║  🛍️  My Orders                    →   ║
║  📍  Shipping Address             →   ║
║  💳  Payment Methods              →   ║
║  ❤️  Wishlist                     →   ║
║  🔔  Notifications                →   ║
║  ❓  Help & Support               →   ║
║  ℹ️  About                        →   ║
║  🚪  Logout                       →   ║
╚═══════════════════════════════════════╝
```

## 🔐 Login Screen

```
╔═══════════════════════════════════════╗
║              [🛍️]                     ║
║         Welcome Back!                 ║
║    Login to continue shopping         ║
╠═══════════════════════════════════════╣
║  Email                                ║
║  📧 [Enter your email________]        ║
║                                       ║
║  Password                             ║
║  🔒 [Enter your password____] [👁️]    ║
║                                       ║
║  ☑️ Remember me    Forgot Password?   ║
║                                       ║
║  [        LOGIN        ]              ║
║                                       ║
║  ──────────── Or ────────────         ║
║                                       ║
║  [G  Continue with Google    ]        ║
║  [f  Continue with Facebook  ]        ║
║                                       ║
║  Don't have an account? Sign Up       ║
╚═══════════════════════════════════════╝
```

## 📊 Bottom Navigation States

```
┌──────┬──────┬──────┬──────┐
│ 🏠   │ 📱   │ 🛒   │ 👤   │  ← Icons
│ Home │Produc│ Cart │Profil│  ← Labels
│  •   │  ts  │  (2) │  e   │  ← Badge
└──────┴──────┴──────┴──────┘
 Active  Inactive  Badge  Inactive
```

## 🎨 Color Usage Examples

```
┌─────────────────────────────────┐
│  Primary Purple (#6C63FF)       │  ← Buttons, Links
├─────────────────────────────────┤
│  Coral Pink (#FF6584)           │  ← Accents, Badges
├─────────────────────────────────┤
│  Amber (#FFC107)                │  ← Ratings, Offers
├─────────────────────────────────┤
│  Success Green (#10B981)        │  ← Success States
├─────────────────────────────────┤
│  Error Red (#EF4444)            │  ← Errors, Discount
└─────────────────────────────────┘
```

## ✨ Interactive Elements

### Product Card (Featured Grid)
```
┌─────────────┐
│  ❤️    25%  │ ← Wishlist & Discount badge
│             │
│   [IMAGE]   │ ← Product image
│             │
│ Product Nam │ ← Name (2 lines max)
│ ⭐ 4.5      │ ← Rating
│ $129.99     │ ← Price (bold, primary color)
└─────────────┘
```

### Cart Item
```
┌────────────────────────────┐
│ [IMG] Product Name    [🗑️] │
│       $99.99               │
│       [➖] 2 [➕]           │ ← Quantity controls
│       = $199.98            │
└────────────────────────────┘
```

### Category Chip
```
┌────────┐
│   📱   │ ← Icon
│ Electr │ ← Name
│  (234) │ ← Count
└────────┘
```

## 🔄 User Flows

### Shopping Flow
```
Browse → Select Product → View Details → Add to Cart → 
View Cart → Adjust Qty → Checkout → Complete Order
```

### Auth Flow
```
Splash → Login/Register → Verify Email → Home
```

### Search Flow
```
Home → Tap Search → Enter Query → Filter Category → 
Sort Results → Select Product
```

## 📱 Responsive Behavior

- **Grid**: 2 columns on phones, 3-4 on tablets
- **Text**: Scales with device
- **Images**: Aspect ratio maintained
- **Spacing**: Consistent padding
- **Touch**: 44px minimum tap targets

## 🎯 Quick Actions

| Screen | Primary Action | Secondary |
|--------|----------------|-----------|
| Home | Browse products | Search |
| Product List | View details | Filter |
| Product Details | Add to cart | Wishlist |
| Cart | Checkout | Update qty |
| Profile | Edit profile | Logout |

---

This visual guide helps understand the complete app structure and user experience!
