# LifePilot Firebase setup

LifePilot uses Firebase Authentication and Cloud Firestore. Supabase is not required.

## Firebase project
- Project ID: `lifepilot-dc88b`
- Cloud data path: `users/{Firebase Auth UID}`

## Authentication
In Firebase Console → Authentication → Sign-in method:
- Enable Email/Password.
- Enable Google.

In Authentication → Settings → Authorized domains, add `lifepilot-bw3.pages.dev`. Keep the existing Firebase domains.

## Cloud Firestore
Create a Standard edition database. The current database is configured in `asia-south1 (Mumbai)`.

In Firestore Database → Rules, publish:

```javascript
rules_version = '2';

service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null
                         && request.auth.uid == userId;

      match /{document=**} {
        allow read, write: if request.auth != null
                           && request.auth.uid == userId;
      }
    }
  }
}
```

These rules match the app's `users/{uid}` document path. Each signed-in user can access only their own document. Do not use test-mode or public read/write rules.

## Test
After this PR is merged and the Cloudflare Pages deployment completes:
1. Open `https://lifepilot-bw3.pages.dev`.
2. Create an email/password account or sign in with Google.
3. Add a test task and refresh.
4. Sign in with the same account on another device to verify cloud sync.
5. Test Guest mode; guest data remains on that device.

## Data safety
- Existing browser data remains in local storage.
- On first sign-in, local and cloud data are merged before syncing.
- Habit check-in dates are combined; focus totals use the larger value.
- Download a JSON backup before testing with important data.
- Firebase web config is intended for browser use. Never put service-account private keys or server secrets in frontend code or GitHub.
