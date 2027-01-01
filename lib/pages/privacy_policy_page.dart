import 'package:jaspr/jaspr.dart';
import 'package:jaspr/dom.dart';

class PrivacyPolicyPage extends StatelessComponent {
  const PrivacyPolicyPage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'page', [
      nav(classes: 'nav', [
        div(classes: 'container nav-inner', [
          ul(classes: 'nav-list', [
            li([
              a(href: '/privacy-policy', classes: 'nav-link active', [.text('Privacy Policy')]),
            ]),
            li([
              a(href: '/terms-and-conditions', classes: 'nav-link', [.text('Terms and Conditions')]),
            ]),
          ]),
        ]),
      ]),
      header(classes: 'page-header', [
        div(classes: 'container', [
          h1([.text('Privacy Policy')]),
          p([.text('Pani Aayo! - Kathmandu Valley Water Schedules & Alerts')]),
        ]),
      ]),
      div(classes: 'container', [
        div(classes: 'meta', [
          span([strong([.text('Effective Date: ')]), .text('January 1, 2027')]),
          span([strong([.text('App Name: ')]), .text('Pani Aayo!')]),
        ]),
        _section('Introduction', [
          p([
            .text(
                'Pani Aayo! ("we", "our", or "the App", package ID com.brainoutofbounds.paniaayo) is an independent citizen utility for viewing Kathmandu Valley water distribution schedules, public notices, helplines, alerts, and live tap reports. This Privacy Policy covers both the Pani Aayo! mobile application and its companion backend API service (nepal_water_distribution).'),
          ]),
          p([
            .text(
                'By using the App or its API, you agree to the practices described in this Privacy Policy. Please also review our '),
            a(href: '/terms-and-conditions', [.text('Terms and Conditions')]),
            .text('.'),
          ]),
        ]),
        _section('Information Stored Locally on Your Device', [
          p([
            .text(
                'Pani Aayo! is built offline-first. Most of your personal configuration and cached data stays on your device inside SQLite (sqflite) and SharedPreferences:'),
          ]),
          ul([
            _li('Saved Locations: ',
                'Areas you pin to your dashboard (KUKL branch, area name in English/Nepali, and optional map coordinates).'),
            _li('Offline Caches: ',
                'Cached copies of water distribution schedules, classified KUKL notices, helpline directories, and branch reliability analytics so the App works offline.'),
            _li('Pending Tap Reports: ',
                'Live tap reports you submit while offline or rate-limited are queued locally until your device reconnects.'),
            _li('Alert Subscription Records: ',
                'Local copies of your active push alert subscriptions and notification lead-time presets.'),
            _li('App Preferences: ',
                'Language (English or Nepali), theme mode (Light, Dark, or System), Material You dynamic color preference, primary calendar (BS or AD), Devanagari numeral preference, onboarding completion state, and last-seen changelog version.'),
          ]),
        ]),
        _section('Information Sent to Our Backend Server', [
          p([
            .text(
                'To provide live schedules, nearby lookups, optional push alerts, and community tap reports, the App communicates over HTTPS with our backend API:'),
          ]),
          ul([
            _li('On-Demand Location Coordinates (Optional): ',
                'When you choose to locate your area using the Nearby feature, your device sends your latitude and longitude (lat/lng) to GET /v1/nearby solely to return the nearest geocoded KUKL water distribution areas. These coordinates are not stored or logged in our database.'),
            _li('Push Notification Subscriptions (Optional, Opt-In): ',
                'If you enable server push alerts for a saved area, the App sends your Firebase Cloud Messaging (FCM) device token (or Telegram chat ID when using Telegram alerts), selected KUKL branch, area query, lead time, and notice-alert toggle to POST /v1/subscriptions. This record is stored in our subscriptions table (with deduplication entries in notifications_log) solely to deliver water-arrival, schedule-change, and KUKL notice alerts. You can deactivate a subscription at any time in Settings (DELETE /v1/subscriptions/{id}).'),
            _li('Crowdsourced Tap Reports (Optional, Anonymous): ',
                'When you submit a live tap status ("Water Flowing" or "Dry Tap"), the App sends the selected branch, area, zone, status, and any optional note to POST /v1/reports. Reports are anonymous—no account, name, phone number, or email is attached—and are stored in our tap_reports table to show recent neighborhood status and aggregate reliability metrics to other users. Please do not include personal information in optional notes.'),
            _li('Transient IP Address for Rate Limiting: ',
                'To prevent spam and abuse, write endpoints (POST /v1/subscriptions and POST /v1/reports) apply an in-memory sliding-window rate limit (15 requests per minute per IP address). IP addresses are held transiently in server memory only and are not written to disk or our database.'),
          ]),
        ]),
        _section('Device Permissions', [
          p([
            .text(
                'The App requests only the permissions needed for features you choose to use:'),
          ]),
          ul([
            _li('Internet Access (INTERNET): ',
                'Fetches water schedules, notices, helplines, map tiles, and submits optional alerts or tap reports.'),
            _li('Location (ACCESS_COARSE_LOCATION, ACCESS_FINE_LOCATION / NSLocationWhenInUseUsageDescription): ',
                'Optional and used only while you are actively using the App to find nearby water distribution areas. We do not collect background location.'),
            _li('Notifications (POST_NOTIFICATIONS): ',
                'Optional; used to show local water-arrival reminders and optional server push alerts.'),
            _li('Boot Receiver (RECEIVE_BOOT_COMPLETED): ',
                'Reschedules your local water-arrival reminders automatically after your device restarts.'),
            _li('Background Sync & Home Screen Widget: ',
                'Uses WorkManager (approximately every 6 hours when connected) to refresh schedules, flush queued offline tap reports, reschedule local reminders, and update the home screen widget.'),
          ]),
        ]),
        _section('Third-Party Services & Infrastructure', [
          p([.text('The App and backend rely on the following third-party services:')]),
          ul([
            _li('Firebase Cloud Messaging (Google LLC): ',
                'Delivers optional push notifications to Android and iOS devices. Subject to Google\'s Privacy Policy.'),
            _li('OpenStreetMap (OSM): ',
                'Supplies map tiles for the Explore map via flutter_map. Tile requests include standard network metadata and User-Agent com.brainoutofbounds.paniaayo in accordance with OSM\'s Tile Usage Policy.'),
            _li('Google Fonts: ',
                'Loads Plus Jakarta Sans and Noto Sans Devanagari fonts for readable English and Nepali typography.'),
            _li('Fly.io: ',
                'Hosts the backend API server and SQLite database volume in the Singapore (sin) region over enforced HTTPS.'),
            _li('External Links & Phone Dialer: ',
                'Opening original KUKL notices (kukl.org.np) or tapping a helpline phone number (tel:) hands off to your browser or phone dialer outside our control.'),
          ]),
        ]),
        _section('What We Do Not Collect', [
          p([.text('We intentionally minimize data collection. We do not:')]),
          ul([
            .element(tag: 'li', children: [.text('Require user accounts, logins, names, emails, or phone numbers')]),
            .element(tag: 'li', children: [.text('Include advertising SDKs or serve targeted ads')]),
            .element(tag: 'li', children: [.text('Use third-party behavioral analytics or cross-app tracking')]),
            .element(tag: 'li', children: [.text('Track your location in the background')]),
            .element(tag: 'li', children: [.text('Sell, rent, or trade user data to third parties')]),
          ]),
        ]),
        _section('Data Retention & Security', [
          p([
            .text(
                'Local data remains on your device until you clear the App\'s storage or uninstall the App. Push subscription records remain active until you unsubscribe in Settings or request removal. Anonymous crowd tap reports remain in our database to support recent neighborhood status and historical supply reliability metrics.'),
          ]),
          p([
            .text(
                'All communication with our production backend API uses encrypted HTTPS (TLS). Because local data is stored on your device, we recommend keeping your operating system updated and using a device passcode or biometric lock.'),
          ]),
        ]),
        _section("Children's Privacy", [
          p([
            .text(
                'Pani Aayo! is not directed at children under the age of 13. We do not knowingly collect personal information from children. If you believe a child has submitted personal information (for example, inside an optional tap-report note), please contact us so we can remove it.'),
          ]),
        ]),
        _section('Your Rights & Controls', [
          p([.text('You remain in control of your data and permissions:')]),
          ul([
            .element(tag: 'li', children: [.text('Revoke location or notification permissions at any time in your device settings.')]),
            .element(tag: 'li', children: [.text('Disable or unsubscribe from server push alerts inside the App\'s Alerts & Settings tab.')]),
            .element(tag: 'li', children: [.text('Delete all locally stored data by clearing App storage or uninstalling Pani Aayo!.')]),
            .element(tag: 'li', children: [.text('Contact us using the details below if you have questions or want to request deletion of a specific tap report note or subscription record.')]),
          ]),
        ]),
        _section('Changes to This Policy', [
          p([
            .text(
                'We may update this Privacy Policy from time to time. Changes will be posted on this page with an updated "Effective Date" at the top.'),
          ]),
        ]),
        _section('Contact Us', [
          p([.text('If you have any questions about this Privacy Policy, please contact us at:')]),
          ul(classes: 'contact-list', [
            li([
              strong([.text('Email: ')]),
              a(href: 'mailto:brainoutofbounds@gmail.com', [.text('brainoutofbounds@gmail.com')]),
            ]),
            li([
              strong([.text('GitHub Issues: ')]),
              a(
                href: 'https://github.com/Ayushrestha05/pani_aayo-info',
                attributes: {'target': '_blank', 'rel': 'noopener noreferrer'},
                [.text('https://github.com/Ayushrestha05/pani_aayo-info')],
              ),
            ]),
          ]),
        ]),
        div(classes: 'section related', [
          h2([.text('Related Documents')]),
          p([
            .text('This Privacy Policy should be read alongside our '),
            a(href: '/terms-and-conditions', [.text('Terms and Conditions')]),
            .text(', which govern your use of the App and backend service.'),
          ]),
        ]),
      ]),
      footer(classes: 'site-footer', [
        p([.text('\u00a9 2027 Pani Aayo!. All rights reserved.')]),
      ]),
    ]);
  }

  Component _section(String title, List<Component> children) {
    return div(classes: 'section', [
      h2([.text(title)]),
      ...children,
    ]);
  }

  Component _li(String bold, String rest) {
    return li([
      strong([.text(bold)]),
      .text(rest),
    ]);
  }
}

@css
List<StyleRule> get privacyPolicyStyles => [
      css('.page', [
        css('&').styles(minHeight: 100.vh),
      ]),
      css('.container', [
        css('&').styles(
          maxWidth: 800.px,
          margin: Margin.all(Unit.auto),
          padding: Padding.symmetric(horizontal: 2.rem),
        ),
      ]),
      css('.page-header', [
        css('&').styles(
          backgroundColor: Color('#0B6E99'),
          color: Colors.white,
          padding: Padding.only(top: 2.rem, bottom: 2.rem),
          margin: Margin.only(bottom: 2.rem),
        ),
        css('.container').styles(textAlign: .center),
        css('h1').styles(
          fontSize: 2.rem,
          fontWeight: .bold,
          margin: Margin.only(bottom: 0.5.rem),
        ),
        css('p').styles(opacity: 0.92),
      ]),
      css('.meta', [
        css('&').styles(
          display: .flex,
          gap: Gap.all(1.rem),
          margin: Margin.only(bottom: 2.rem),
          fontSize: 0.9.rem,
          color: Color('#666666'),
          flexWrap: .wrap,
        ),
        css('span').styles(
          padding: Padding.symmetric(vertical: 0.3.rem, horizontal: 0.8.rem),
          backgroundColor: Color('#E4E9EE'),
          radius: BorderRadius.circular(4.px),
        ),
      ]),
      css('.section', [
        css('&').styles(
          backgroundColor: Colors.white,
          radius: BorderRadius.circular(8.px),
          padding: Padding.all(2.rem),
          margin: Margin.only(bottom: 1.5.rem),
          shadow: BoxShadow(
            offsetX: 0.px,
            offsetY: 1.px,
            blur: 3.px,
            color: Color('#0000001a'),
          ),
        ),
      ]),
      css('.contact-list', [
        css('&').styles(
          listStyle: .none,
          margin: Margin.all(Unit.zero),
          padding: Padding.all(Unit.zero),
        ),
      ]),
      css('.related', [
        css('&').styles(
          backgroundColor: Color('#E6F4FA'),
          border: Border.only(
            left: BorderSide.solid(color: Color('#0E8BC0'), width: 4.px),
          ),
        ),
      ]),
      css('.site-footer', [
        css('&').styles(
          textAlign: .center,
          padding: Padding.symmetric(vertical: 2.rem),
          color: Color('#666666'),
          fontSize: 0.85.rem,
        ),
      ]),
      css('.nav', [
        css('&').styles(
          backgroundColor: Colors.white,
          padding: Padding.only(top: 1.rem, bottom: 1.rem),
          border: Border.only(bottom: BorderSide.solid(color: Color('#E4E9EE'))),
          margin: Margin.only(bottom: 1.rem),
        ),
      ]),
      css('.nav-inner', [
        css('&').styles(
          maxWidth: 800.px,
          margin: Margin.all(Unit.auto),
          padding: Padding.symmetric(horizontal: 2.rem),
        ),
      ]),
      css('.nav-list', [
        css('&').styles(
          display: .flex,
          gap: Gap.all(2.rem),
          justifyContent: .center,
          listStyle: .none,
          margin: Margin.all(Unit.zero),
          padding: Padding.all(Unit.zero),
        ),
      ]),
      css('.nav-link', [
        css('&').styles(
          fontWeight: .w500,
          color: Color('#333333'),
          textDecoration: TextDecoration(line: .none),
        ),
        css('&:hover').styles(color: Color('#0B6E99')),
        css('&.active').styles(
          color: Color('#0B6E99'),
          border: Border.only(
              bottom: BorderSide.solid(color: Color('#0B6E99'), width: 2.px)),
          padding: Padding.only(bottom: 2.px),
        ),
      ]),
    ];
