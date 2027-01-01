import 'package:jaspr/jaspr.dart';
import 'package:jaspr/dom.dart';

class TermsAndConditionsPage extends StatelessComponent {
  const TermsAndConditionsPage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'page', [
      _NavBar(),
      header(classes: 'page-header', [
        div(classes: 'container', [
          h1([.text('Terms and Conditions')]),
          p([.text('Pani Aayo! - Kathmandu Valley Water Schedules & Alerts')]),
        ]),
      ]),
      div(classes: 'container', [
        div(classes: 'meta', [
          span([strong([.text('Effective Date: ')]), .text('January 1, 2027')]),
          span([strong([.text('App Name: ')]), .text('Pani Aayo!')]),
        ]),
        _section('Acceptance of Terms', [
          p([
            .text(
                'By downloading, installing, or using Pani Aayo! ("the App", package ID com.brainoutofbounds.paniaayo) or accessing its companion API service (nepal_water_distribution), you agree to be bound by these Terms and Conditions. If you do not agree to these terms, do not use the App or API. The App is not intended for use by individuals under the age of 13, and by using the App you confirm that you meet this requirement. Please also review our '),
            a(href: '/privacy-policy', [.text('Privacy Policy')]),
            .text(', which explains how data is handled.'),
          ]),
        ]),
        _section('Description of Service', [
          p([
            .text(
                'Pani Aayo! is an informational utility for Kathmandu Valley water distribution that allows you to:'),
          ]),
          ul([
            .element(tag: 'li', children: [.text('View water distribution schedules converted between Bikram Sambat (BS) and Gregorian (AD) dates')]),
            .element(tag: 'li', children: [.text('Search and explore mapped distribution areas and optionally find nearby areas using device location')]),
            .element(tag: 'li', children: [.text('Pin saved locations and receive local reminders or optional server push alerts for upcoming supply, schedule changes, and notices')]),
            .element(tag: 'li', children: [.text('Read classified public notices and browse branch helpline contact directories')]),
            .element(tag: 'li', children: [.text('View historical branch reliability analytics and schedule diffs')]),
            .element(tag: 'li', children: [.text('Submit and view anonymous community tap-status reports ("Water Flowing" or "Dry Tap")')]),
          ]),
        ]),
        _section('Unofficial Service & KUKL Non-Affiliation Disclaimer', [
          p([
            strong([.text('Pani Aayo! is an independent, unofficial citizen utility.')]),
            .text(
                ' It is not affiliated with, endorsed by, sponsored by, or officially operated by Kathmandu Upatyaka Khanepani Limited (KUKL) or the Government of Nepal.'),
          ]),
          p([
            .text(
                'Schedule and notice information is collected from publicly available KUKL publications (kukl.org.np) and processed using automated native file parsers, optical character recognition (OCR), and AI/vision-language model (VLM) extraction. Parsing errors, geocoding inaccuracies, publication delays, or unannounced field changes (such as maintenance, pressure drops, or valve adjustments) may occur. You should verify critical water-supply needs directly with KUKL.'),
          ]),
        ]),
        _section('Crowdsourced Tap Reports & Acceptable Use', [
          p([
            .text(
                'Tap-status reports are submitted anonymously by community users and are not independently verified by us. They are provided for general situational awareness only.'),
          ]),
          p([.text('When submitting a tap report, you agree not to:')]),
          ul([
            .element(tag: 'li', children: [.text('Submit intentionally false, misleading, or fabricated supply reports')]),
            .element(tag: 'li', children: [.text('Post spam, promotional content, harassment, or abusive/defamatory text')]),
            .element(tag: 'li', children: [.text('Include personal or sensitive information (such as phone numbers, addresses, or private names) in optional notes')]),
          ]),
          p([
            .text(
                'We reserve the right to moderate, remove, filter, or rate-limit tap reports at any time without prior notice.'),
          ]),
        ]),
        _section('Notifications & Alerts Disclaimer', [
          p([
            .text(
                'Local reminders and optional FCM or Telegram push alerts are provided on a best-effort basis. Delivery depends on device battery optimization settings, operating system permissions, network connectivity, backend availability, and third-party push infrastructure. We do not guarantee timely, accurate, or uninterrupted delivery of any alert and are not liable for missed or delayed notifications.'),
          ]),
        ]),
        _section('Intellectual Property & Data Attribution', [
          p([
            .text(
                'The App, its design, source code, and original features are the intellectual property of the developers. You are granted a limited, non-exclusive, non-transferable license to use the App for personal, non-commercial informational purposes.'),
          ]),
          p([
            .text(
                'Map tiles and geographic data displayed in the App are provided by OpenStreetMap (\u00a9 OpenStreetMap contributors). Source water schedules and public notices originate from public publications of KUKL.'),
          ]),
        ]),
        _section('Prohibited Uses', [
          p([.text('You agree not to:')]),
          ul([
            .element(tag: 'li', children: [.text('Use the App or API for any illegal or unauthorized purpose')]),
            .element(tag: 'li', children: [.text('Attempt to reverse engineer, decompile, or disassemble the App')]),
            .element(tag: 'li', children: [.text('Remove or modify any copyright, attribution, or proprietary notices')]),
            .element(tag: 'li', children: [.text('Distribute, sell, or sublicense the App to third parties')]),
            .element(tag: 'li', children: [.text('Abuse, scrape aggressively, overload, or disrupt the backend API service')]),
            .element(tag: 'li', children: [.text('Attempt to bypass rate limits or security controls')]),
          ]),
        ]),
        _section('Disclaimer of Warranties', [
          p([
            .text(
                'The App and API are provided "as is" and "as available" without warranties of any kind, either express or implied. We do not warrant that:'),
          ]),
          ul([
            .element(tag: 'li', children: [.text('Water schedule data, BS/AD conversions, geocoded locations, or notices are complete, current, or error-free')]),
            .element(tag: 'li', children: [.text('The App or API will be uninterrupted, secure, or error-free')]),
            .element(tag: 'li', children: [.text('Water will arrive at the times or locations indicated in the App')]),
            .element(tag: 'li', children: [.text('The App will be compatible with all devices or operating system versions')]),
          ]),
        ]),
        _section('Limitation of Liability', [
          p([
            .text(
                'To the maximum extent permitted by law, we shall not be liable for any indirect, incidental, special, consequential, or punitive damages, or any loss of water access, property damage, profits, revenues, data, or goodwill resulting from:'),
          ]),
          ul([
            .element(tag: 'li', children: [.text('Your use or inability to use the App or API')]),
            .element(tag: 'li', children: [.text('Inaccurate, delayed, or incomplete schedule, notice, or crowd-report data')]),
            .element(tag: 'li', children: [.text('Missed, delayed, or failed local reminders or push notifications')]),
            .element(tag: 'li', children: [.text('Unauthorized access to or interruption of transmission to or from the App or API')]),
            .element(tag: 'li', children: [.text('Any bugs, viruses, or errors in any content or third-party service')]),
          ]),
        ]),
        _section('Indemnification', [
          p([
            .text(
                'You agree to indemnify, defend, and hold harmless the developers from any claims, losses, damages, liabilities, costs, and expenses (including reasonable attorneys\' fees) arising from:'),
          ]),
          ul([
            .element(tag: 'li', children: [.text('Your use of the App or API')]),
            .element(tag: 'li', children: [.text('Your violation of these Terms')]),
            .element(tag: 'li', children: [.text('Your violation of any third-party rights')]),
            .element(tag: 'li', children: [.text('Any tap report or note you submit through the App')]),
          ]),
        ]),
        _section('Third-Party Services', [
          p([
            .text(
                'The App relies on third-party libraries and services including Firebase Cloud Messaging, OpenStreetMap, Google Fonts, and Fly.io hosting. Your use of external links (such as kukl.org.np) and third-party services is subject to their respective terms and privacy policies.'),
          ]),
        ]),
        _section('Updates and Changes', [
          p([
            .text(
                'We reserve the right to update, modify, or discontinue features of the App, API, or these Terms at any time. Continued use after changes constitutes acceptance of the updated Terms.'),
          ]),
        ]),
        _section('Termination', [
          p([
            .text(
                'We may terminate or suspend your access to the App or API at any time, without prior notice or liability, for violation of these Terms or for operational reasons.'),
          ]),
        ]),
        _section('Governing Law', [
          p([
            .text(
                'These Terms shall be governed by and construed in accordance with the laws of Nepal, without regard to its conflict of law provisions.'),
          ]),
        ]),
        _section('Severability', [
          p([
            .text(
                'If any provision of these Terms is found to be unenforceable or invalid, that provision shall be limited or eliminated to the minimum extent necessary so that these Terms shall otherwise remain in full force and effect.'),
          ]),
        ]),
        _section('Entire Agreement', [
          p([
            .text('These Terms, together with our '),
            a(href: '/privacy-policy', [.text('Privacy Policy')]),
            .text(
                ', constitute the entire agreement between you and us regarding the use of the App and supersede all prior agreements and understandings.'),
          ]),
        ]),
        _section('Changes to Terms', [
          p([
            .text(
                'We reserve the right to update these Terms at any time. We will notify you of any changes by posting the updated Terms on this page and updating the "Effective Date" at the top.'),
          ]),
        ]),
        _section('Contact Us', [
          p([.text('If you have any questions about these Terms, please contact us at:')]),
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
            .text('These Terms should be read alongside our '),
            a(href: '/privacy-policy', [.text('Privacy Policy')]),
            .text(', which explains how data is handled when you use the App and backend service.'),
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
}

class _NavBar extends StatelessComponent {
  const _NavBar();

  @override
  Component build(BuildContext context) {
    return nav(classes: 'nav', [
      div(classes: 'container nav-inner', [
        ul(classes: 'nav-list', [
          li([
            a(href: '/privacy-policy', classes: 'nav-link', [.text('Privacy Policy')]),
          ]),
          li([
            a(
                href: '/terms-and-conditions',
                classes: 'nav-link active',
                [.text('Terms and Conditions')]),
          ]),
        ]),
      ]),
    ]);
  }
}

@css
List<StyleRule> get termsAndConditionsStyles => [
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
