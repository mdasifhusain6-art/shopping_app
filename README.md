# 🛍️ ShopLux - Premium E-Commerce Suite

**ShopLux** is a sophisticated, end-to-end e-commerce solution designed for modern retail. Built with **Flutter**, this suite offers a seamless shopping experience for customers and a powerful, mobile-first management interface for administrators. Featuring an elegant **Dark Mode UI**, ShopLux is engineered for performance, scalability, and visual excellence.

---

## 📱 User App Features

Experience a premium shopping journey with a UI sculpted for the modern user.

*   **✨ Elegant Dark Theme:** A stunning visual experience with a deep `#13171E` background, optimized for OLED screens and reduced eye strain.
*   **📂 Category Filtering:** Intuitive browsing across **Audio**, **Wearables**, and **Computing** categories to find exactly what you need.
*   **🛒 Dynamic Cart System:** Manage your purchases effortlessly with real-time `+` and `-` quantity steppers directly on product cards.
*   **🔐 Secure Authentication:** Robust Login and Registration flows to keep user data safe and personalized.
*   **👤 Profile Management:** Centralized hub for tracking **Orders**, managing **Shipping Addresses**, and updating **Payment Methods**.

---

## 🛡️ Admin App Features

Empowering business owners with a standalone, mobile-first control center.

*   **📊 Real-time Dashboard:** Instant insights into **Total Sales**, **Active Orders**, **User Count**, and **Low Stock** alerts.
*   **📦 Product Management:** Full CRUD (Create, Read, Update, Delete) capabilities to manage your inventory on the go.
*   **📑 Order & User Control:** Monitor order statuses and manage user permissions with a few taps.
*   **📱 Mobile-First Design:** Optimized for administrators who need to manage their store anytime, anywhere.

---

## 🛠️ Tech Stack Used

ShopLux is built using industry-standard technologies for a robust and maintainable codebase.

*   **Frontend:** [Flutter](https://flutter.dev) & [Dart](https://dart.dev)
*   **State Management:** [Provider](https://pub.dev/packages/provider)
*   **Backend/Database:** 
    *   **Local Mock Data:** Utilized for rapid prototyping and offline-first performance.
    *   **Firebase Readiness:** Architecture is ready for seamless Firebase integration for real-time cloud data.
*   **Local Persistence:** [shared_preferences](https://pub.dev/packages/shared_preferences) for session and preference management.

---

## 🎨 Branding Assets

| ShopLux User Icon | ShopLux Admin Icon |
| :---: | :---: |
| ![User Icon](assets/images/app_icon.png) | ![Admin Icon](assets/images/admin_icon.png) |

---

## 🚀 Installation & Setup

Get your local development environment up and running in minutes.

### 1. Clone the Repository
```bash
git clone https://github.com/your-username/shop-lux.git
cd shop-lux
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Run the Applications
ShopLux is split into two separate entry points for Customer and Admin experiences.

**To run the Customer App:**
```bash
flutter run -t lib/main_customer.dart
```

**To run the Admin Panel:**
```bash
flutter run -t lib/main_admin.dart
```

*Note: running `flutter run` without the `-t` flag will default to the Customer App.*

### 4. Build Production APKs
You can build separate, independent APKs for the Customer and Admin panels using Flutter Flavors.

**Build Customer APK:**
```bash
flutter build apk --flavor customer -t lib/main_customer.dart
```

**Build Admin APK:**
```bash
flutter build apk --flavor admin -t lib/main_admin.dart
```

### 🛠️ Automated Build & Organization
For a professional release, I have provided a PowerShell script that builds both APKs and organizes them into separate folders:

```powershell
./build_apks.ps1
```

This will generate:
- 📁 **release/customer/** -> `ShopLux_Customer.apk`
- 📁 **release/admin/** -> `ShopLux_Admin.apk`

---

## 📸 Screenshots

| Home Screen | Cart & Checkout | Admin Dashboard | Product Management |
| :---: | :---: | :---: | :---: |
| ![Home Screen](https://via.placeholder.com/200x400?text=Home+Screen) | ![Cart](https://via.placeholder.com/200x400?text=Cart+Screen) | ![Admin Dashboard](https://via.placeholder.com/200x400?text=Admin+Dashboard) | ![Management](https://via.placeholder.com/200x400?text=Product+Management) |

---

## 👨‍💻 Developer Info

**Developed by:** [Md Asif Husain](https://github.com/asif-husain)  
*Flutter Developer & UI/UX Enthusiast*

---

> [!TIP]
> **ShopLux** is designed to be easily extensible. You can integrate your own backend APIs or fully bridge to Firebase by simply updating the service layer.

Made with ❤️ and Flutter.
