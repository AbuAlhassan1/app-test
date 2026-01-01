# Ecommerce App - Full-Featured Arabic-First Flutter Application

A comprehensive, production-ready ecommerce Flutter application with full RTL (right-to-left) support for Arabic and English localization.

## Features

### Core Functionality
- **Product Catalog & Browse**: Grid/list view with 32+ products across 8 categories
- **Product Details**: Comprehensive product information with ratings, reviews, and specifications
- **Search & Filtering**: Advanced search with sorting by price, rating, popularity, and relevance
- **Shopping Cart**: Full cart management with quantity controls and persistence
- **User Authentication**: Sign up, sign in, and profile management
- **Checkout & Payment**: Multiple payment methods (Credit Card, Bank Transfer, Cash on Delivery)
- **Order Management**: Order history and status tracking
- **Wishlist/Favorites**: Save and manage favorite products
- **Reviews & Ratings**: Display product ratings and customer reviews

### Localization & RTL
- **Bilingual Support**: Arabic (primary) + English (secondary)
- **Full RTL Layout**: All UI elements, navigation, and text adapt to language direction
- **IQD Currency**: Iraqi Dinar formatting with Arabic numerals
- **Date Formatting**: Localized date and time display
- **Language Switching**: Easy toggle between Arabic and English

### Design & UI
- **Cupertino Design System**: iOS-style components throughout
- **Custom Theme**: Modern color palette with primary color #FF6B9D (Shein-inspired)
- **Arabic Typography**: Cairo font family for Arabic text
- **Responsive Design**: Adapts to various phone screen sizes
- **Consistent Spacing**: Well-defined padding and margin system

### Data & State Management
- **GetX**: Reactive state management for performance
- **Local Storage**: SharedPreferences and Hive for data persistence
- **Mock Data**: 32 products across 8 categories with Arabic/English names
- **Cart Persistence**: Cart items saved between app sessions
- **Wishlist Persistence**: Favorites saved locally

## Project Structure

```
lib/
├── main.dart                   # App entry point with bottom navigation
├── config/
│   ├── constants.dart          # App constants, colors, and text styles
│   ├── theme.dart              # Cupertino theme configuration
│   └── localization.dart       # Localization setup
├── models/
│   ├── product.dart            # Product model
│   ├── cart_item.dart          # Cart item model
│   ├── user.dart               # User model
│   ├── order.dart              # Order model with enums
│   └── review.dart             # Review model
├── providers/                  # GetX state management
│   ├── auth_provider.dart      # Authentication state
│   ├── product_provider.dart   # Product catalog & filtering
│   ├── cart_provider.dart      # Shopping cart state
│   ├── wishlist_provider.dart  # Wishlist state
│   ├── order_provider.dart     # Order management
│   └── locale_provider.dart    # Language/locale state
├── screens/
│   ├── home/                   # Home screen with categories
│   ├── product_detail/         # Product details screen
│   ├── cart/                   # Shopping cart screen
│   ├── checkout/               # Checkout & payment screen
│   ├── orders/                 # Order history screen
│   ├── profile/                # User profile screen
│   ├── wishlist/               # Wishlist screen
│   ├── search/                 # Search & filter screen
│   └── auth/                   # Sign in/up screens
├── widgets/                    # Reusable components
│   ├── product_card.dart       # Product grid/list item
│   ├── custom_button.dart      # Styled button widget
│   └── custom_text_field.dart  # Styled input field
├── data/
│   └── mock_data.dart          # Mock product data
└── l10n/
    └── app_localizations.dart  # Localization strings
```

## Product Categories

1. **Electronics** (5 products): Smartphones, Laptops, Headphones, Smartwatches, TVs
2. **Fashion** (5 products): Dresses, Shoes, Handbags, Sunglasses, Jackets
3. **Home & Kitchen** (5 products): Blenders, Cookware, Robot Vacuums, Coffee Machines, Bed Sheets
4. **Beauty** (5 products): Perfumes, Makeup Sets, Face Creams, Hair Dryers, Skincare Sets
5. **Sports** (5 products): Bicycles, Treadmills, Footballs, Yoga Mats, Hand Weights
6. **Books** (3 products): Novels, Strategic Books, Self-Development
7. **Toys** (2 products): LEGO, Barbie Dolls
8. **Automotive** (2 products): Tires, Engine Oil

## Technical Stack

- **Flutter**: Latest stable version (3.38.5)
- **State Management**: GetX (v4.7.3)
- **Localization**: intl (v0.20.2) with flutter_localizations
- **Local Storage**: Hive (v2.2.3) + SharedPreferences (v2.5.4)
- **Utilities**: uuid (v4.5.2), collection (v1.19.1)

## Installation

1. Ensure Flutter is installed (version 3.10.4 or higher)
2. Clone the repository
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## Building for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## Usage

### Authentication
- Tap "Profile" tab → "Sign In" to create an account
- Use mock credentials (any email/password for demo)

### Shopping Flow
1. Browse products on Home screen
2. Tap product for details
3. Add to cart or wishlist
4. View cart and proceed to checkout
5. Select payment method and complete order
6. View order in "My Orders" tab

### Language Switching
- Go to Profile tab
- Tap "Language" setting
- Toggle between Arabic and English
- App UI immediately updates with RTL support

## Key Features Implementation

### RTL Support
- `Directionality` widget wraps main content
- All layouts adapt based on `LocaleProvider.isArabic`
- Text alignment and icon positions change dynamically

### State Persistence
- Cart items saved to SharedPreferences
- Wishlist saved to SharedPreferences
- User session maintained across app restarts
- Language preference persisted

### Responsive Design
- Grid layouts with proper aspect ratios
- Safe area handling for notches/status bars
- Bottom navigation with proper spacing

## Future Enhancements

- [ ] Backend API integration
- [ ] Real payment gateway integration
- [ ] Push notifications
- [ ] Product image handling
- [ ] User profile image upload
- [ ] Social media authentication
- [ ] Order tracking with real-time updates
- [ ] Product recommendations
- [ ] Discount codes/coupons
- [ ] Multiple addresses management

## License

This is a demonstration project created for educational purposes.

## Notes

- All product data is currently mocked/hardcoded
- Payment processing is simulated (no real transactions)
- User authentication is mock (credentials not validated)
- Images use placeholder icons (replace with real images in production)
- Font files are placeholders (download Cairo font for production)
