# 🛠️ Serviko App — Two-Sided Service Marketplace

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.11%2B-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Auth%20%7C%20FCM-FFCA28?logo=firebase&logoColor=black)](https://firebase.google.com)
[![Architecture](https://img.shields.io/badge/Architecture-Clean%20%2B%20BLoC%2FCubit-blueviolet)](https://bloclibrary.dev)

Serviko is a full-stack, two-sided local service marketplace mobile application built with Flutter. It enables **Customers** to discover, book, pay for, and communicate with local service professionals, while empowering **Service Providers** to onboard, manage job requests, configure availability and service areas, create promo codes, and track earnings — all within a single unified application.

---

## 📑 Table of Contents
1. [Architectural Overview](#-architectural-overview)
2. [Project Structure](#-project-structure)
3. [Demo Video Walkthrough](#-demo-video-walkthrough)
4. [Visual Walkthrough & Gallery](#-visual-walkthrough--gallery)
   * [1. Onboarding & Authentication](#1-onboarding--authentication)
   * [2. Customer Experience](#2-customer-experience)
   * [3. Provider Experience](#3-provider-experience)
5. [Key Features](#-key-features)
6. [Tech Stack & Dependencies](#-tech-stack--dependencies)
7. [Getting Started & Local Setup](#-getting-started--local-setup)

---

## 🏛 Architectural Overview

Serviko follows **Clean Architecture** and the **BLoC / Cubit** pattern with strict layer decoupling across `user`, `provider`, and `shared` feature modules:

```mermaid
flowchart TD
    subgraph UI ["Presentation Layer"]
        A["Flutter Screens & Widgets"] -->|Events / Actions| B["Feature BLoCs & Cubits"]
    end

    subgraph Domain ["Domain Layer"]
        B -->|Emits State| A
        B -->|Executes| C["UseCases"]
        C -->|Invokes| D["Repository Interfaces"]
    end

    subgraph Data ["Data & Integration Layer"]
        D -->|Implementation| E["Repositories & DataSources"]
        E -->|REST + Bearer Token| F[("FastAPI Backend (Dio)")]
        E -->|Auth & Push| G[("Firebase Auth & FCM")]
        E -->|Chat & Calls| H[("ZegoCloud SDK")]
        E -->|Checkout| I[("Razorpay & Location")]
    end
```

- **Role-Based Navigation**: `GoRouter` (`StatefulShellRoute.indexedStack`) manages separate bottom-navigation shells for **Customer** and **Provider** modes with reactive auth and role redirection.
- **Unified Account**: Users register as customers and can apply to become verified service providers within the same account, switching modes seamlessly from their profile.
- **Dependency Injection**: Centralized in `InjectionContainer`, wiring datasources, repositories, use cases, and core services.

---

## 📂 Project Structure

```text
serviko_app/
├── app_screenshots/                 # Application screen captures (Customer & Provider)
├── assets/                          # Icons, images, Lottie animations, SVGs
├── lib/
│   ├── core/
│   │   ├── config/                  # Third-party SDK configs (ZegoCloud)
│   │   ├── constants/               # Colors, sizes, asset paths
│   │   ├── errors/                  # Exceptions & Failures
│   │   ├── network/                 # Dio ApiClient & connectivity checks
│   │   ├── router/                  # GoRouter setup, route constants, guards & route modules
│   │   ├── services/                # Local & push notification services
│   │   ├── theme/                   # AppTheme & typography
│   │   ├── usecases/                # Base UseCase contract
│   │   ├── utils/                   # Validators, formatters, mappers
│   │   └── widgets/                 # Reusable UI components
│   ├── features/
│   │   ├── user/                    # Customer features (onboarding, auth, role, home, category,
│   │   │                            # service, search, bookmarks, booking, payment, calendar, profile)
│   │   ├── provider/                # Provider features (onboarding, main, dashboard, jobs,
│   │   │                            # earnings, promo_codes, profile)
│   │   └── shared/                  # Cross-role features (communication, location, notifications, support)
│   ├── injection_container.dart     # Dependency injection container
│   ├── firebase_options.dart        # Firebase platform configuration
│   └── main.dart                    # App entry point & global BLoC/Cubit setup
├── firebase.json                    # Firebase Flutter configuration
├── pubspec.yaml                     # Dependencies, assets, splash & launcher icon configs
└── shorebird.yaml                   # Shorebird OTA update configuration
```

Each feature is organized into Clean Architecture layers: `data/` (`datasources`, `models`, `repositories`), `domain/` (`entities`, `repositories`, `usecases`), and `presentation/` (`bloc`/`cubit`, `pages`, `widgets`).

---

## 🎥 Demo Video Walkthrough

Watch the complete end-to-end walkthrough of **Serviko** (Customer App, Provider Mode, and Admin Console):

[![Serviko Complete Walkthrough](https://img.youtube.com/vi/KR5Pm5QVWug/maxresdefault.jpg)](https://www.youtube.com/watch?v=KR5Pm5QVWug)

| Timestamp | Chapter |
| :---: | :--- |
| [00:00](https://www.youtube.com/watch?v=KR5Pm5QVWug&t=0s) | Onboarding & Account Creation |
| [00:28](https://www.youtube.com/watch?v=KR5Pm5QVWug&t=28s) | Customer App Walkthrough |
| [00:40](https://www.youtube.com/watch?v=KR5Pm5QVWug&t=40s) | Booking Flow |
| [01:04](https://www.youtube.com/watch?v=KR5Pm5QVWug&t=64s) | Accepting Job on Provider Portal |
| [01:15](https://www.youtube.com/watch?v=KR5Pm5QVWug&t=75s) | Payment Flow |
| [01:49](https://www.youtube.com/watch?v=KR5Pm5QVWug&t=109s) | Job Completion by Provider |
| [02:11](https://www.youtube.com/watch?v=KR5Pm5QVWug&t=131s) | Customer Review |
| [02:38](https://www.youtube.com/watch?v=KR5Pm5QVWug&t=158s) | Provider Onboarding |
| [03:28](https://www.youtube.com/watch?v=KR5Pm5QVWug&t=208s) | Provider App Walkthrough |
| [03:44](https://www.youtube.com/watch?v=KR5Pm5QVWug&t=224s) | Admin Panel Walkthrough |

---

## 📸 Visual Walkthrough & Gallery

### 1. Onboarding & Authentication

<table>
  <tr>
    <td align="center"><b>Onboarding 1</b></td>
    <td align="center"><b>Onboarding 2</b></td>
    <td align="center"><b>Onboarding 3</b></td>
  </tr>
  <tr>
    <td><img src="app_screenshots/customer_onboarding_1.png" width="220" alt="Customer Onboarding 1" /></td>
    <td><img src="app_screenshots/customer_onboarding_2.png" width="220" alt="Customer Onboarding 2" /></td>
    <td><img src="app_screenshots/customer_onboarding_3.png" width="220" alt="Customer Onboarding 3" /></td>
  </tr>
  <tr>
    <td align="center"><b>Sign In</b></td>
    <td align="center"><b>Forgot Password</b></td>
    <td align="center"><b>Fill Your Profile</b></td>
  </tr>
  <tr>
    <td><img src="app_screenshots/sign_in.png" width="220" alt="Sign In" /></td>
    <td><img src="app_screenshots/forgot_password.png" width="220" alt="Forgot Password" /></td>
    <td><img src="app_screenshots/profile_onboarding.png" width="220" alt="Profile Onboarding" /></td>
  </tr>
</table>

---

### 2. Customer Experience

#### Discovery, Search & Bookmarks
<table>
  <tr>
    <td align="center"><b>Customer Home</b></td>
    <td align="center"><b>Search Services</b></td>
    <td align="center"><b>Filter Options</b></td>
  </tr>
  <tr>
    <td><img src="app_screenshots/home.png" width="220" alt="Customer Home" /></td>
    <td><img src="app_screenshots/search.png" width="220" alt="Search" /></td>
    <td><img src="app_screenshots/filter.png" width="220" alt="Filter Options" /></td>
  </tr>
  <tr>
    <td align="center"><b>Service & Provider Detail</b></td>
    <td align="center"><b>My Bookmarks</b></td>
    <td align="center"><b>Remove Bookmark</b></td>
  </tr>
  <tr>
    <td><img src="app_screenshots/job_detail.png" width="220" alt="Service Detail" /></td>
    <td><img src="app_screenshots/bookmark.png" width="220" alt="My Bookmarks" /></td>
    <td><img src="app_screenshots/remove_bookmark.png" width="220" alt="Remove Bookmark" /></td>
  </tr>
</table>

#### Booking Flow
<table>
  <tr>
    <td align="center"><b>Date & Time Selection</b></td>
    <td align="center"><b>Service Location</b></td>
    <td align="center"><b>Booking Summary</b></td>
    <td align="center"><b>Booking Request Sent</b></td>
  </tr>
  <tr>
    <td><img src="app_screenshots/booking_selection.png" width="200" alt="Booking Selection" /></td>
    <td><img src="app_screenshots/location_selection.png" width="200" alt="Location Selection" /></td>
    <td><img src="app_screenshots/booking_summary.png" width="200" alt="Booking Summary" /></td>
    <td><img src="app_screenshots/booking_success.png" width="200" alt="Booking Success" /></td>
  </tr>
</table>

#### Bookings, Calendar & Notifications
<table>
  <tr>
    <td align="center"><b>Upcoming Bookings</b></td>
    <td align="center"><b>Completed Bookings</b></td>
    <td align="center"><b>My Calendar</b></td>
    <td align="center"><b>Notifications</b></td>
  </tr>
  <tr>
    <td><img src="app_screenshots/my_bookings_upcoming.png" width="200" alt="Upcoming Bookings" /></td>
    <td><img src="app_screenshots/my_bookings_completed.png" width="200" alt="Completed Bookings" /></td>
    <td><img src="app_screenshots/calendar.png" width="200" alt="Calendar" /></td>
    <td><img src="app_screenshots/notification.png" width="200" alt="Notifications" /></td>
  </tr>
</table>

#### Profile, Mode Switching & Support
<table>
  <tr>
    <td align="center"><b>My Profile</b></td>
    <td align="center"><b>Switch Mode</b></td>
    <td align="center"><b>Help Center</b></td>
    <td align="center"><b>Privacy Policy</b></td>
  </tr>
  <tr>
    <td><img src="app_screenshots/profile.png" width="200" alt="Customer Profile" /></td>
    <td><img src="app_screenshots/mode_selector.png" width="200" alt="Mode Selector" /></td>
    <td><img src="app_screenshots/help_center.png" width="200" alt="Help Center" /></td>
    <td><img src="app_screenshots/privacy_policy.png" width="200" alt="Privacy Policy" /></td>
  </tr>
</table>

---

### 3. Provider Experience

#### Provider Onboarding & Verification
<table>
  <tr>
    <td align="center"><b>Become a Provider</b></td>
    <td align="center"><b>Step 1: Your Details</b></td>
    <td align="center"><b>Step 2: Your Services</b></td>
    <td align="center"><b>Step 3: Availability</b></td>
  </tr>
  <tr>
    <td><img src="app_screenshots/provider_onboarding_1.png" width="200" alt="Become a Provider" /></td>
    <td><img src="app_screenshots/provider_onboarding_2.png" width="200" alt="Provider Details" /></td>
    <td><img src="app_screenshots/provider_onboarding_3.png" width="200" alt="Provider Services" /></td>
    <td><img src="app_screenshots/provider_onboarding_4.png" width="200" alt="Provider Availability" /></td>
  </tr>
</table>

<table>
  <tr>
    <td align="center"><b>Step 4: Upload Documents</b></td>
    <td align="center"><b>Step 5: Service Area</b></td>
    <td align="center"><b>Application Status</b></td>
  </tr>
  <tr>
    <td><img src="app_screenshots/provider_onboarding_5.png" width="220" alt="Upload Documents" /></td>
    <td><img src="app_screenshots/provider_onboarding_6.png" width="220" alt="Service Area" /></td>
    <td><img src="app_screenshots/provider_onboarding_7.png" width="220" alt="Application Status" /></td>
  </tr>
</table>

#### Dashboard & Job Management
<table>
  <tr>
    <td align="center"><b>Dashboard (Empty)</b></td>
    <td align="center"><b>Dashboard (Active Requests)</b></td>
    <td align="center"><b>My Jobs</b></td>
  </tr>
  <tr>
    <td><img src="app_screenshots/provider_home_empty.png" width="220" alt="Provider Home Empty" /></td>
    <td><img src="app_screenshots/provider_home.png" width="220" alt="Provider Home" /></td>
    <td><img src="app_screenshots/provider_jobs.png" width="220" alt="Provider Jobs" /></td>
  </tr>
</table>

#### Earnings, Promo Codes, Reviews & Profile
<table>
  <tr>
    <td align="center"><b>Earnings</b></td>
    <td align="center"><b>Transaction History</b></td>
    <td align="center"><b>Promo Codes (Empty)</b></td>
  </tr>
  <tr>
    <td><img src="app_screenshots/provider_earnings.png" width="220" alt="Provider Earnings" /></td>
    <td><img src="app_screenshots/provider_transaction_history.png" width="220" alt="Transaction History" /></td>
    <td><img src="app_screenshots/provider_promocodes_empty.png" width="220" alt="Promo Codes Empty" /></td>
  </tr>
  <tr>
    <td align="center"><b>Promo Codes</b></td>
    <td align="center"><b>My Ratings & Reviews</b></td>
    <td align="center"><b>Provider Profile</b></td>
  </tr>
  <tr>
    <td><img src="app_screenshots/provider_promocodes.png" width="220" alt="Promo Codes" /></td>
    <td><img src="app_screenshots/provider_reviews.png" width="220" alt="Provider Reviews" /></td>
    <td><img src="app_screenshots/provider_profile.png" width="220" alt="Provider Profile" /></td>
  </tr>
</table>

---

## ⚡ Key Features

### 🔐 Authentication & Onboarding
* 3-step customer onboarding carousel with Lottie animations
* Email/password sign-in & sign-up with Firebase Authentication
* Google Sign-In
* Password recovery flow (email reset & phone OTP verification)
* Initial profile setup & address configuration

### 🛍️ Customer Features
* **Home & Discovery**: Special offers carousel, service categories, and popular services
* **Search & Filtering**: Keyword search with recent search history, plus multi-criteria filtering (category, price range, rating, years of experience)
* **Service & Provider Details**: Provider bio, experience badge, ratings, offered services with hourly rates, and media gallery
* **Bookmarks**: Save and manage favorite services/providers
* **Multi-Step Booking Flow**: Interactive date & time-slot selection, duration picker, map-based service location selection, promo code validation, and booking summary
* **Payments & E-Receipts**: Razorpay checkout integration and downloadable PDF e-receipts
* **Bookings & Calendar**: Track Upcoming, Completed, and Cancelled bookings, view schedule on an interactive calendar, cancel bookings, and submit ratings/reviews

### 🧑‍🔧 Provider Features
* **5-Step Provider Onboarding**: Professional details, service categories & hourly rates, weekly availability schedule, verification document uploads (Government ID & Service Certificate), and map-based service area with coverage radius slider
* **Application Status Tracker**: Real-time verification milestone tracker (Profile Completed, Documents Uploaded, Admin Review, Final Approval) with reapplication support
* **Provider Dashboard**: Incoming booking requests with one-tap Accept/Decline, today's overview metrics (earnings, active jobs, new requests, average rating), and next scheduled booking
* **Job Management**: Tabbed job list (`All`, `Pending`, `Confirmed`, `Completed`) with request expiration countdowns and job completion actions
* **Earnings & Payouts**: Available balance, cash-out flow, interactive earnings charts (Daily, Weekly, Monthly, Yearly, Custom), and transaction history
* **Promo Codes**: Create, edit, toggle, and track custom discount promo codes
* **Profile & Reviews**: Manage provider details, services, availability, service area, and view customer ratings & feedback

### 💬 Shared Features
* **Real-Time Communication**: In-app chat messaging and audio/video calling powered by ZegoCloud
* **Notifications**: Push notifications (FCM) and local notifications with in-app notification center and unread count tracking
* **Support**: Searchable Help Center (FAQs by category) and Privacy Policy

---

## 🛠 Tech Stack & Dependencies

| Layer | Technologies |
| :--- | :--- |
| **Framework** | [Flutter](https://flutter.dev) & [Dart](https://dart.dev) (`^3.11.4`) |
| **State Management** | [flutter_bloc](https://pub.dev/packages/flutter_bloc) (BLoC & Cubit) & [equatable](https://pub.dev/packages/equatable) |
| **Navigation** | [go_router](https://pub.dev/packages/go_router) |
| **Networking** | [dio](https://pub.dev/packages/dio) & [dartz](https://pub.dev/packages/dartz) |
| **Authentication** | [firebase_auth](https://pub.dev/packages/firebase_auth), [google_sign_in](https://pub.dev/packages/google_sign_in), [pinput](https://pub.dev/packages/pinput) |
| **Payments & Receipts** | [razorpay_flutter](https://pub.dev/packages/razorpay_flutter), [pdf](https://pub.dev/packages/pdf) |
| **Chat & Calling** | [zego_zimkit](https://pub.dev/packages/zego_zimkit), [zego_uikit_prebuilt_call](https://pub.dev/packages/zego_uikit_prebuilt_call), [zego_uikit_signaling_plugin](https://pub.dev/packages/zego_uikit_signaling_plugin) |
| **Maps & Location** | [flutter_map](https://pub.dev/packages/flutter_map), [latlong2](https://pub.dev/packages/latlong2), [geolocator](https://pub.dev/packages/geolocator), [geocoding](https://pub.dev/packages/geocoding) |
| **Notifications** | [firebase_messaging](https://pub.dev/packages/firebase_messaging), [flutter_local_notifications](https://pub.dev/packages/flutter_local_notifications) |
| **Charts & Calendar** | [fl_chart](https://pub.dev/packages/fl_chart), [table_calendar](https://pub.dev/packages/table_calendar) |
| **UI & Media** | [google_fonts](https://pub.dev/packages/google_fonts), [hugeicons](https://pub.dev/packages/hugeicons), [lottie](https://pub.dev/packages/lottie), [cached_network_image](https://pub.dev/packages/cached_network_image), [skeletonizer](https://pub.dev/packages/skeletonizer) |
| **OTA Updates** | [Shorebird](https://shorebird.dev) (`shorebird.yaml`) |

---

## 🚀 Getting Started & Local Setup

### Prerequisites
* **Flutter SDK** (with Dart `^3.11.4`)
* **Android Studio / Xcode** configured for mobile builds
* **Firebase Project** configured (`android/app/google-services.json`, `ios/Runner/GoogleService-Info.plist`, and `lib/firebase_options.dart`)

### Installation & Running

```bash
cd serviko_app
flutter pub get
flutter run
```
