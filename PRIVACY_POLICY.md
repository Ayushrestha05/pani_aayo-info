# Privacy Policy

**Effective Date:** January 1, 2027
**App Name:** Pani Aayo!

## Introduction

Pani Aayo! ("we", "our", or "the App", package ID `com.brainoutofbounds.paniaayo`) is an independent citizen utility for viewing Kathmandu Valley water distribution schedules, public notices, helplines, alerts, and live tap reports. This Privacy Policy covers both the Pani Aayo! mobile application and its companion backend API service (`nepal_water_distribution`).

By using the App or its API, you agree to the practices described in this Privacy Policy. Please also review our [Terms and Conditions](TERMS_AND_CONDITIONS.md).

## Information Stored Locally on Your Device

Pani Aayo! is built offline-first. Most of your personal configuration and cached data stays on your device inside SQLite (`sqflite`) and `SharedPreferences`:

- **Saved Locations:** Areas you pin to your dashboard (KUKL branch, area name in English/Nepali, and optional map coordinates).
- **Offline Caches:** Cached copies of water distribution schedules, classified KUKL notices, helpline directories, and branch reliability analytics so the App works offline.
- **Pending Tap Reports:** Live tap reports you submit while offline or rate-limited are queued locally until your device reconnects.
- **Alert Subscription Records:** Local copies of your active push alert subscriptions and notification lead-time presets.
- **App Preferences:** Language (English or Nepali), theme mode (Light, Dark, or System), Material You dynamic color preference, primary calendar (BS or AD), Devanagari numeral preference, onboarding completion state, and last-seen changelog version.

## Information Sent to Our Backend Server

To provide live schedules, nearby lookups, optional push alerts, and community tap reports, the App communicates over HTTPS with our backend API:

- **On-Demand Location Coordinates (Optional):** When you choose to locate your area using the Nearby feature, your device sends your latitude and longitude (`lat`/`lng`) to `GET /v1/nearby` solely to return the nearest geocoded KUKL water distribution areas. These coordinates are not stored or logged in our database.
- **Push Notification Subscriptions (Optional, Opt-In):** If you enable server push alerts for a saved area, the App sends your Firebase Cloud Messaging (FCM) device token (or Telegram chat ID when using Telegram alerts), selected KUKL branch, area query, lead time, and notice-alert toggle to `POST /v1/subscriptions`. This record is stored in our `subscriptions` table (with deduplication entries in `notifications_log`) solely to deliver water-arrival, schedule-change, and KUKL notice alerts. You can deactivate a subscription at any time in Settings (`DELETE /v1/subscriptions/{id}`).
- **Crowdsourced Tap Reports (Optional, Anonymous):** When you submit a live tap status ("Water Flowing" or "Dry Tap"), the App sends the selected branch, area, zone, status, and any optional note to `POST /v1/reports`. Reports are anonymous—no account, name, phone number, or email is attached—and are stored in our `tap_reports` table to show recent neighborhood status and aggregate reliability metrics to other users. Please do not include personal information in optional notes.
- **Transient IP Address for Rate Limiting:** To prevent spam and abuse, write endpoints (`POST /v1/subscriptions` and `POST /v1/reports`) apply an in-memory sliding-window rate limit (15 requests per minute per IP address). IP addresses are held transiently in server memory only and are not written to disk or our database.

## Device Permissions

The App requests only the permissions needed for features you choose to use:

- **Internet Access (`INTERNET`):** Fetches water schedules, notices, helplines, map tiles, and submits optional alerts or tap reports.
- **Location (`ACCESS_COARSE_LOCATION`, `ACCESS_FINE_LOCATION` / `NSLocationWhenInUseUsageDescription`):** Optional and used only while you are actively using the App to find nearby water distribution areas. We do not collect background location.
- **Notifications (`POST_NOTIFICATIONS`):** Optional; used to show local water-arrival reminders and optional server push alerts.
- **Boot Receiver (`RECEIVE_BOOT_COMPLETED`):** Reschedules your local water-arrival reminders automatically after your device restarts.
- **Background Sync & Home Screen Widget:** Uses WorkManager (approximately every 6 hours when connected) to refresh schedules, flush queued offline tap reports, reschedule local reminders, and update the home screen widget.

## Third-Party Services & Infrastructure

The App and backend rely on the following third-party services:

- **Firebase Cloud Messaging (Google LLC):** Delivers optional push notifications to Android and iOS devices. Subject to Google's Privacy Policy.
- **OpenStreetMap (OSM):** Supplies map tiles for the Explore map via `flutter_map`. Tile requests include standard network metadata and User-Agent `com.brainoutofbounds.paniaayo` in accordance with OSM's Tile Usage Policy.
- **Google Fonts:** Loads Plus Jakarta Sans and Noto Sans Devanagari fonts for readable English and Nepali typography.
- **Fly.io:** Hosts the backend API server and SQLite database volume in the Singapore (`sin`) region over enforced HTTPS.
- **External Links & Phone Dialer:** Opening original KUKL notices (`kukl.org.np`) or tapping a helpline phone number (`tel:`) hands off to your browser or phone dialer outside our control.

## What We Do Not Collect

We intentionally minimize data collection. We do not:

- Require user accounts, logins, names, emails, or phone numbers
- Include advertising SDKs or serve targeted ads
- Use third-party behavioral analytics or cross-app tracking
- Track your location in the background
- Sell, rent, or trade user data to third parties

## Data Retention & Security

Local data remains on your device until you clear the App's storage or uninstall the App. Push subscription records remain active until you unsubscribe in Settings or request removal. Anonymous crowd tap reports remain in our database to support recent neighborhood status and historical supply reliability metrics.

All communication with our production backend API uses encrypted HTTPS (TLS). Because local data is stored on your device, we recommend keeping your operating system updated and using a device passcode or biometric lock.

## Children's Privacy

Pani Aayo! is not directed at children under the age of 13. We do not knowingly collect personal information from children. If you believe a child has submitted personal information (for example, inside an optional tap-report note), please contact us so we can remove it.

## Your Rights & Controls

You remain in control of your data and permissions:

- Revoke location or notification permissions at any time in your device settings.
- Disable or unsubscribe from server push alerts inside the App's Alerts & Settings tab.
- Delete all locally stored data by clearing App storage or uninstalling Pani Aayo!.
- Contact us using the details below if you have questions or want to request deletion of a specific tap report note or subscription record.

## Changes to This Policy

We may update this Privacy Policy from time to time. Changes will be posted on this page with an updated "Effective Date" at the top.

## Contact Us

If you have any questions about this Privacy Policy, please contact us at:

- **Email:** brainoutofbounds@gmail.com
- **GitHub Issues:** [https://github.com/Ayushrestha05/pani_aayo-info](https://github.com/Ayushrestha05/pani_aayo-info)

## Related Documents

This Privacy Policy should be read alongside our [Terms and Conditions](TERMS_AND_CONDITIONS.md), which govern your use of the App and backend service.
