# TopUpZone — SwiftUI Project Files

## What's in this zip

```
TopUpZone/
  TopUpZoneApp.swift
  RootView.swift
  Models/
    Game.swift
    Package.swift
    Order.swift
    AppUser.swift
  ViewModels/
    AuthViewModel.swift
  Views/
    MainTabView.swift
    Auth/
      LoginView.swift
      SignUpView.swift
    Home/
      HomeView.swift
      PackageListView.swift
    Checkout/
      CheckoutView.swift
    OrderHistory/
      OrderHistoryView.swift
    Profile/
      ProfileView.swift
  Resources/
    games.json
    packages.json
  Services/
    AuthService.swift
    JSONLoader.swift
    CatalogStore.swift
firestore.rules
```

## How to use this on your Mac

1. Extract the zip anywhere (e.g. Desktop).
2. In Xcode, create the project first: **File → New → Project → iOS → App**, name it `TopUpZone`, interface **SwiftUI**, storage **None**.
3. Delete the auto-generated `ContentView.swift` (right-click → Delete → Move to Trash).
4. In Finder, open the extracted `TopUpZone/` folder side-by-side with your Xcode project window.
5. Drag each subfolder (`Models`, `ViewModels`, `Views`, `Resources`, `Services`) from Finder into Xcode's Project Navigator, dropped onto the top-level `TopUpZone` group (same level as `TopUpZoneApp.swift`).
   - In the dialog that appears: check **"Copy items if needed"** and make sure the **TopUpZone target** checkbox is checked.
6. Drag the extracted `TopUpZoneApp.swift` and `RootView.swift` in too (same drop target, same checkboxes) — they'll overwrite/add at the top level.
7. Add Firebase via **File → Add Package Dependencies** → `https://github.com/firebase/firebase-ios-sdk` → check `FirebaseAuth` and `FirebaseFirestore`.
8. Get your own `GoogleService-Info.plist` from the Firebase console (Project Settings → your iOS app) and drag it into the top-level `TopUpZone` group the same way (Copy items if needed, target checked). This file is **not** included in the zip — it's tied to your own Firebase project and shouldn't be shared/reused.
9. In the Firebase console: enable **Authentication → Email/Password**, and create a **Firestore Database**.
10. Build and run (⌘R).

`firestore.rules` is provided for when you're ready to lock down the database (Firebase console → Firestore → Rules → paste its contents in).
