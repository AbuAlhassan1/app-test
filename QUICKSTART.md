# Quick Start Guide

## Prerequisites

- Flutter SDK 3.10.4 or higher
- Dart 3.10.4 or higher
- An IDE (VS Code, Android Studio, or IntelliJ)

## Installation

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd ecommerce_app
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

## First Time Usage

### 1. Browse Products
- The app opens to the Home screen
- Scroll through featured products and new arrivals
- Tap on category icons to filter products

### 2. Search & Filter
- Tap the search icon (top right)
- Type product name in Arabic or English
- Use the filter icon to sort by price, rating, etc.

### 3. View Product Details
- Tap any product card
- View full details, specifications, and reviews
- Tap heart icon to add to wishlist
- Tap "Add to Cart" button

### 4. Shopping Cart
- Tap cart icon (top right) to view cart
- Adjust quantities with +/- buttons
- Remove items with trash icon
- Tap "Proceed to Checkout"

### 5. Sign In / Sign Up
- If not logged in, you'll be prompted
- Tap "Sign Up" to create account
- Enter any email/password (mock authentication)
- Or tap "Sign In" if you have an account

### 6. Complete Checkout
- Enter shipping address
- Select payment method:
  - Cash on Delivery (default)
  - Credit Card
  - Bank Transfer
- Review order summary
- Tap "Place Order"

### 7. View Orders
- Go to "My Orders" tab (bottom navigation)
- See all your order history
- Check order status

### 8. Manage Wishlist
- Go to "Wishlist" tab
- See all favorited products
- Tap product to view details

### 9. Switch Language
- Go to "Profile" tab
- Tap "Language" setting
- Toggle between Arabic and English
- UI instantly adapts with RTL support

## Key Features to Try

### RTL Testing
1. Start app (defaults to Arabic)
2. Notice right-to-left layout
3. Go to Profile → Language → Toggle to English
4. Notice left-to-right layout change
5. All icons, text, and navigation adapt

### Cart Persistence
1. Add items to cart
2. Close the app completely
3. Reopen the app
4. Cart items are still there

### Wishlist
1. Browse products
2. Tap heart icon on products
3. Go to Wishlist tab
4. All favorited items are saved

### Search
1. Tap search icon
2. Try Arabic: "هاتف" (phone)
3. Try English: "laptop"
4. Results show immediately

### Filtering
1. On Home screen, tap a category
2. Only products from that category show
3. Use sort icon to change order

## Mock Credentials

For testing authentication, use any:
- **Email**: test@example.com (or any email)
- **Password**: password (or any password)

All authentication is mocked and doesn't validate credentials.

## Sample Product Categories

Browse these categories on the home screen:
- 📱 Electronics (smartphones, laptops, etc.)
- 👗 Fashion (dresses, shoes, bags)
- 🏠 Home & Kitchen (appliances, cookware)
- 💄 Beauty (makeup, perfumes)
- ⚽ Sports (equipment, bikes)
- 📚 Books
- 🧸 Toys
- 🚗 Automotive

## Development

### Project Structure
```
lib/
├── main.dart              # App entry point
├── config/                # Configuration
├── models/                # Data models
├── providers/             # State management
├── screens/               # UI screens
├── widgets/               # Reusable widgets
└── data/                  # Mock data
```

### Running Analysis
```bash
flutter analyze
```

### Building for Release

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

## Troubleshooting

### Issue: Dependencies not installing
**Solution:**
```bash
flutter clean
flutter pub get
```

### Issue: Font not showing
**Solution:**
The Cairo font files are placeholders. Download real Cairo font files and place in `assets/fonts/`.

### Issue: App crashes on startup
**Solution:**
1. Delete `build` folder
2. Run `flutter clean`
3. Run `flutter pub get`
4. Try `flutter run` again

### Issue: RTL not working
**Solution:**
The app automatically detects language and sets RTL. Check that LocaleProvider is properly initialized in main.dart.

## Next Steps

1. **Customize Products**: Edit `lib/data/mock_data.dart`
2. **Change Theme**: Edit `lib/config/constants.dart` colors
3. **Add Real Images**: Replace placeholder icons with real product images
4. **Backend Integration**: Connect to real API (see README.md)
5. **Payment Gateway**: Integrate real payment processing

## Support

For issues or questions:
- Check README.md for full documentation
- Review FEATURES.md for implementation details
- Check code comments for specific functionality

## Demo Video Script

To demo the app:
1. Open app (shows Arabic home screen with RTL)
2. Scroll through products
3. Tap a product → show details
4. Add to cart
5. Go to cart → show cart management
6. Proceed to checkout (will prompt sign in)
7. Sign up with test credentials
8. Complete checkout
9. View order in "My Orders"
10. Switch to English in Profile
11. Show RTL → LTR transition

Enjoy your ecommerce app! 🎉
