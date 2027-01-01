import 'package:jaspr/jaspr.dart';
import 'package:jaspr/dom.dart';

class LandingPage extends StatelessComponent {
  const LandingPage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'lp-page', [
      a(href: '#main-content', classes: 'lp-skip-link', [
        .text('Skip to main content'),
      ]),
      _nav(),
      Component.element(
        tag: 'main',
        id: 'main-content',
        children: [
          _hero(),
          _factsStrip(),
          _howItWorks(),
          _appGallery(),
          _features(),
          _faq(),
          _bottomCta(),
        ],
      ),
      _footer(),
    ]);
  }

  Component _nav() {
    return .element(
      tag: 'nav',
      classes: 'lp-nav',
      attributes: {'aria-label': 'Primary navigation'},
      children: [
        div(classes: 'lp-container lp-nav-inner', [
          a(href: '/', classes: 'lp-brand', [
            Component.element(
              tag: 'img',
              classes: 'lp-brand-icon',
              attributes: {
                'src': '/assets/app_icon.svg',
                'alt': '',
                'aria-hidden': 'true',
                'width': '32',
                'height': '32',
              },
            ),
            span(classes: 'lp-brand-name', [.text('Pani Aayo!')]),
          ]),
          div(classes: 'lp-nav-links', [
            a(href: '#how-it-works', classes: 'lp-nav-link', [.text('How it works')]),
            a(href: '#features', classes: 'lp-nav-link', [.text('Features')]),
            a(href: '#faq', classes: 'lp-nav-link', [.text('FAQ')]),
            a(href: '/privacy-policy', classes: 'lp-nav-link lp-nav-legal', [.text('Privacy')]),
            a(href: '/terms-and-conditions', classes: 'lp-nav-link lp-nav-legal', [.text('Terms')]),
            a(href: '#get-app', classes: 'lp-nav-cta', [.text('Closed testing')]),
          ]),
        ]),
      ],
    );
  }

  Component _hero() {
    return header(classes: 'lp-hero', [
      div(classes: 'lp-container lp-hero-grid', [
        div(classes: 'lp-hero-copy', [
          h1(classes: 'lp-hero-title', [
            .text('Know when water arrives in Kathmandu Valley.'),
          ]),
          p(classes: 'lp-hero-sub', [
            .text(
                'Track KUKL distribution schedules in BS and AD, get arrival reminders, and check live neighborhood tap reports. Built offline-first in English and नेपाली.'),
          ]),
          div(classes: 'lp-hero-actions', [
            a(href: '#get-app', classes: 'lp-btn-primary', [
              .text('Follow closed-testing updates'),
            ]),
            a(href: '#how-it-works', classes: 'lp-link-secondary', [
              .text('See how it works'),
            ]),
          ]),
        ]),
        div(classes: 'lp-hero-visual', [
          Component.element(
            tag: 'img',
            classes: 'lp-hero-shot',
            attributes: {
              'src': '/assets/phone_01_home.png',
              'width': '1080',
              'height': '1920',
              'alt':
                  'Pani Aayo! My Water screen showing saved Lalitpur Jawalakhel water schedules in Nepali with Water flowing and Dry tap report buttons',
            },
          ),
        ]),
      ]),
    ]);
  }

  Component _factsStrip() {
    return section(classes: 'lp-facts', attributes: {'aria-label': 'Product facts'}, [
      div(classes: 'lp-container lp-facts-grid', [
        _factItem(
          'Offline-first SQLite',
          'Cached schedules, notices, and helplines work without mobile data.',
        ),
        _factItem(
          'BS and AD dates',
          'Bikram Sambat, Gregorian dates, and optional Devanagari numerals.',
        ),
        _factItem(
          'No tracking',
          'No accounts, no ad SDKs, and no background location tracking.',
        ),
        _factItem(
          'English and नेपाली',
          'Bilingual interface with classified KUKL public notices.',
        ),
      ]),
    ]);
  }

  Component _factItem(String title, String body) {
    return div(classes: 'lp-fact-item', [
      div(classes: 'lp-fact-title', [.text(title)]),
      p(classes: 'lp-fact-body', [.text(body)]),
    ]);
  }

  Component _howItWorks() {
    return section(id: 'how-it-works', classes: 'lp-section', [
      div(classes: 'lp-container', [
        div(classes: 'lp-section-head', [
          h2(classes: 'lp-section-title', [
            .text('How Pani Aayo! works'),
          ]),
          p(classes: 'lp-section-sub', [
            .text(
                'Pin your neighborhood once. Your schedule, reminders, and community reports stay ready whenever you check.'),
          ]),
        ]),
        Component.element(
          tag: 'ol',
          classes: 'lp-steps-list',
          children: [
            _stepItem(
              '1',
              'Pin your area',
              'Search KUKL branches by name in English or Nepali, or use optional on-demand Nearby lookup on the OpenStreetMap explore view.',
            ),
            _stepItem(
              '2',
              'Set arrival alerts',
              'Enable local on-device reminders that reschedule after reboots, or opt into FCM or Telegram push alerts for arrivals, schedule changes, and notices.',
            ),
            _stepItem(
              '3',
              'Check and report live tap flow',
              'Read anonymous Water Flowing or Dry Tap reports from neighbors and share your own status in one tap, even when offline.',
            ),
          ],
        ),
      ]),
    ]);
  }

  Component _stepItem(String number, String title, String description) {
    return li(classes: 'lp-step-item', [
      span(classes: 'lp-step-num', attributes: {'aria-hidden': 'true'}, [.text(number)]),
      h3(classes: 'lp-item-title', [.text(title)]),
      p(classes: 'lp-item-body', [.text(description)]),
    ]);
  }

  Component _appGallery() {
    return section(classes: 'lp-section lp-section-alt', [
      div(classes: 'lp-container', [
        div(classes: 'lp-section-head', [
          h2(classes: 'lp-section-title', [.text('Inside the app')]),
          p(classes: 'lp-section-sub', [
            .text('Screens from the Android build currently in closed testing.'),
          ]),
        ]),
        div(classes: 'lp-gallery-grid', [
          Component.element(
            tag: 'figure',
            classes: 'lp-gallery-figure',
            children: [
              Component.element(
                tag: 'img',
                classes: 'lp-gallery-shot',
                attributes: {
                  'src': '/assets/phone_02_map.png',
                  'width': '1080',
                  'height': '1920',
                  'loading': 'lazy',
                  'alt':
                      'Pani Aayo! Explore map screen with bilingual English and Nepali search, branch filter chips, and Use my location button',
                },
              ),
              Component.element(
                tag: 'figcaption',
                classes: 'lp-gallery-caption',
                children: [
                  .text('Explore distribution areas in English or नेपाली with branch filters and optional location lookup.'),
                ],
              ),
            ],
          ),
          Component.element(
            tag: 'figure',
            classes: 'lp-gallery-figure',
            children: [
              Component.element(
                tag: 'img',
                classes: 'lp-gallery-shot',
                attributes: {
                  'src': '/assets/phone_03_notices.png',
                  'width': '1080',
                  'height': '1920',
                  'loading': 'lazy',
                  'alt':
                      'Pani Aayo! Notices and Helplines screen showing classified KUKL notices dated in Bikram Sambat with category filters',
                },
              ),
              Component.element(
                tag: 'figcaption',
                classes: 'lp-gallery-caption',
                children: [
                  .text('Read classified KUKL notices dated in Bikram Sambat alongside branch helplines and tanker contacts.'),
                ],
              ),
            ],
          ),
        ]),
      ]),
    ]);
  }

  Component _features() {
    return section(id: 'features', classes: 'lp-section', [
      div(classes: 'lp-container', [
        div(classes: 'lp-section-head', [
          h2(classes: 'lp-section-title', [
            .text('Built for how Kathmandu Valley gets water'),
          ]),
          p(classes: 'lp-section-sub', [
            .text(
                'Printed notices rarely tell the whole story. Pani Aayo! brings parsed KUKL schedules, reminders, and neighbor reports together.'),
          ]),
        ]),
        div(classes: 'lp-features-grid', [
          _featureItem(
            'Read KUKL schedules without decoding PDFs',
            'Automated parsing of public kukl.org.np publications with BS and AD date conversion, schedule diffs, and historical branch reliability analytics.',
          ),
          _featureItem(
            'Never miss a supply window',
            'Pair local water-arrival reminders with optional FCM or Telegram push alerts and a home screen widget that syncs in the background roughly every 6 hours.',
          ),
          _featureItem(
            'Know if water is actually flowing',
            'Anonymous neighborhood tap reports (Water Flowing or Dry Tap) add real-time awareness beyond posted schedules. Offline reports queue and send automatically.',
          ),
          _featureItem(
            'Private by design, ready for daily use',
            'No sign-up wall, no ads, and no behavioral analytics. Includes Light and Dark themes, Material You dynamic colors, Devanagari numerals, and branch helplines.',
          ),
        ]),
      ]),
    ]);
  }

  Component _featureItem(String title, String description) {
    return div(classes: 'lp-feature-item', [
      h3(classes: 'lp-item-title', [.text(title)]),
      p(classes: 'lp-item-body', [.text(description)]),
    ]);
  }

  Component _faq() {
    return section(id: 'faq', classes: 'lp-section lp-section-alt', [
      div(classes: 'lp-container lp-faq-wrap', [
        div(classes: 'lp-section-head', [
          h2(classes: 'lp-section-title', [.text('Common questions')]),
        ]),
        div(classes: 'lp-faq-list', [
          _faqItem(
            'Is Pani Aayo! officially affiliated with KUKL?',
            'No. Pani Aayo! is an independent, unofficial citizen utility. It is not affiliated with, endorsed by, or operated by Kathmandu Upatyaka Khanepani Limited (KUKL) or the Government of Nepal. Schedule and notice data comes from public KUKL publications (kukl.org.np).',
          ),
          _faqItem(
            'Does Pani Aayo! work offline?',
            'Yes. Saved areas, water distribution schedules, classified KUKL notices, helpline directories, and branch analytics are cached locally in SQLite. Tap reports submitted offline queue locally and send automatically when you reconnect.',
          ),
          _faqItem(
            'Do I need an account or have to share my location?',
            'No account, login, name, email, or phone number is required. Location is optional. When you use Nearby lookup, coordinates are sent on demand only while using the app and are never stored or tracked in the background.',
          ),
          _faqItem(
            'How do water-arrival alerts and reminders work?',
            'You can set local on-device reminders that reschedule automatically after your phone restarts. For schedule changes or new KUKL notices, you can optionally opt into Firebase Cloud Messaging (FCM) or Telegram push alerts and unsubscribe anytime in Settings.',
          ),
          .element(
            tag: 'details',
            classes: 'lp-faq-item',
            children: [
              .element(
                tag: 'summary',
                classes: 'lp-faq-q',
                children: [.text('Is the app free, and how is my privacy protected?')],
              ),
              p(classes: 'lp-faq-a', [
                .text(
                    'Pani Aayo! is free, contains no advertising SDKs, and does not sell or track your data. Read the full details in our '),
                a(href: '/privacy-policy', [.text('Privacy Policy')]),
                .text(' and '),
                a(href: '/terms-and-conditions', [.text('Terms and Conditions')]),
                .text('.'),
              ]),
            ],
          ),
        ]),
      ]),
    ]);
  }

  Component _faqItem(String question, String answer) {
    return .element(
      tag: 'details',
      classes: 'lp-faq-item',
      children: [
        .element(
          tag: 'summary',
          classes: 'lp-faq-q',
          children: [.text(question)],
        ),
        p(classes: 'lp-faq-a', [.text(answer)]),
      ],
    );
  }

  Component _bottomCta() {
    return section(id: 'get-app', classes: 'lp-cta-section', [
      div(classes: 'lp-container', [
        div(classes: 'lp-cta-card', [
          h2(classes: 'lp-cta-title', [.text('Closed testing is underway.')]),
          p(classes: 'lp-cta-sub', [
            .text(
                'Pani Aayo! for Android (com.brainoutofbounds.paniaayo) and iOS is in closed testing. A public store download link will be added here once testing finishes.'),
          ]),
          div(classes: 'lp-cta-actions', [
            a(
              href: 'https://github.com/Ayushrestha05/pani_aayo-info',
              classes: 'lp-btn-cta-light',
              attributes: {
                'target': '_blank',
                'rel': 'noopener noreferrer',
              },
              [.text('Follow updates on GitHub (opens new tab)')],
            ),
            a(
              href: 'mailto:brainoutofbounds@gmail.com',
              classes: 'lp-cta-contact',
              [.text('Contact the developer')],
            ),
          ]),
        ]),
      ]),
    ]);
  }

  Component _footer() {
    return footer(classes: 'lp-footer', [
      div(classes: 'lp-container lp-footer-inner', [
        p(classes: 'lp-footer-disclaimer', [
          .text(
              'Pani Aayo! is an independent, unofficial citizen utility and is not affiliated with KUKL or the Government of Nepal.'),
        ]),
        div(classes: 'lp-footer-links', [
          a(href: '/privacy-policy', [.text('Privacy Policy')]),
          a(href: '/terms-and-conditions', [.text('Terms and Conditions')]),
          a(
            href: 'https://github.com/Ayushrestha05/pani_aayo-info',
            attributes: {
              'target': '_blank',
              'rel': 'noopener noreferrer',
            },
            [.text('GitHub Issues')],
          ),
        ]),
        p(classes: 'lp-footer-copy', [
          .text('© 2027 Pani Aayo!. All rights reserved.'),
        ]),
      ]),
    ]);
  }
}

List<StyleRule> get landingPageStyles => [
      // Design tokens (light default, dark matched to real app palette)
      css('.lp-page', [
        css('&').styles(
          raw: {
            '--lp-bg': '#F7FAFC',
            '--lp-surface': '#FFFFFF',
            '--lp-subtle': '#EEF5F9',
            '--lp-border': '#D8E4EC',
            '--lp-text': '#0F172A',
            '--lp-muted': '#475569',
            '--lp-accent': '#0B6E99',
            '--lp-accent-hover': '#07587F',
            '--lp-accent-soft': '#E6F4FA',
            '--lp-focus': '#0B6E99',
            '--lp-nav-bg': 'rgba(255, 255, 255, 0.92)',
            'background-color': 'var(--lp-bg)',
            'color': 'var(--lp-text)',
            'accent-color': 'var(--lp-accent)',
          },
        ),
        css('::selection').styles(
          raw: {
            'background-color': 'var(--lp-accent-soft)',
            'color': 'var(--lp-text)',
          },
        ),
        css('*, *::before, *::after').styles(
          raw: {'box-sizing': 'border-box'},
        ),
        css('h2').styles(
          border: Border.none,
          padding: Padding.all(Unit.zero),
          color: Color('var(--lp-text)'),
        ),
        css('h3').styles(
          margin: Margin.all(Unit.zero),
          color: Color('var(--lp-text)'),
        ),
        css('a').styles(
          raw: {'color': 'var(--lp-accent)'},
        ),
      ]),
      css.media(MediaQuery.all(prefersColorScheme: .dark), [
        css('.lp-page').styles(
          raw: {
            '--lp-bg': '#0B1116',
            '--lp-surface': '#131B22',
            '--lp-subtle': '#1A242D',
            '--lp-border': '#263440',
            '--lp-text': '#F1F5F9',
            '--lp-muted': '#94A3B8',
            '--lp-accent': '#38BDF8',
            '--lp-accent-hover': '#7DD3FC',
            '--lp-accent-soft': '#0C2A3B',
            '--lp-focus': '#38BDF8',
            '--lp-nav-bg': 'rgba(11, 17, 22, 0.92)',
          },
        ),
      ]),

      // Skip link
      css('.lp-skip-link', [
        css('&').styles(
          raw: {
            'position': 'absolute',
            'left': '-9999px',
            'top': '0',
            'z-index': '100',
            'padding': '0.75rem 1.25rem',
            'background-color': '#0B6E99',
            'color': '#FFFFFF',
            'font-weight': '600',
            'border-radius': '0 0 8px 0',
            'text-decoration': 'none',
          },
        ),
        css('&:focus-visible').styles(
          raw: {
            'left': '0',
            'outline': '2px solid #FFFFFF',
            'outline-offset': '-4px',
          },
        ),
      ]),

      // Scroll offset for sticky nav
      css('#main-content, #how-it-works, #features, #faq, #get-app').styles(
        raw: {'scroll-margin-top': '5rem'},
      ),

      css('.lp-container', [
        css('&').styles(
          maxWidth: 1080.px,
          margin: Margin.symmetric(horizontal: Unit.auto),
          padding: Padding.symmetric(horizontal: 1.5.rem),
        ),
      ]),

      // Sticky navigation
      css('.lp-nav', [
        css('&').styles(
          raw: {
            'position': 'sticky',
            'top': '0',
            'z-index': '50',
            'background-color': 'var(--lp-nav-bg)',
            'border-bottom': '1px solid var(--lp-border)',
            'backdrop-filter': 'blur(12px)',
            '-webkit-backdrop-filter': 'blur(12px)',
          },
        ),
      ]),
      css('.lp-nav-inner', [
        css('&').styles(
          display: .flex,
          alignItems: .center,
          justifyContent: .spaceBetween,
          gap: Gap.all(1.rem),
          flexWrap: .wrap,
          padding: Padding.symmetric(vertical: 0.75.rem, horizontal: 1.5.rem),
        ),
      ]),
      css('.lp-brand', [
        css('&').styles(
          display: .flex,
          alignItems: .center,
          gap: Gap.all(0.6.rem),
          fontWeight: .w700,
          fontSize: 1.1.rem,
          textDecoration: TextDecoration(line: .none),
          raw: {
            'color': 'var(--lp-text)',
            'letter-spacing': '-0.02em',
            'white-space': 'nowrap',
          },
        ),
        css('&:hover').styles(textDecoration: TextDecoration(line: .none)),
        css('&:focus-visible').styles(
          raw: {
            'outline': '2px solid var(--lp-focus)',
            'outline-offset': '3px',
            'border-radius': '8px',
          },
        ),
      ]),
      css('.lp-brand-icon', [
        css('&').styles(
          width: 32.px,
          height: 32.px,
          radius: BorderRadius.circular(8.px),
          display: .block,
        ),
      ]),
      css('.lp-nav-links', [
        css('&').styles(
          display: .flex,
          alignItems: .center,
          gap: Gap.all(1.1.rem),
          flexWrap: .wrap,
        ),
      ]),
      css('.lp-nav-link', [
        css('&').styles(
          fontSize: 0.92.rem,
          fontWeight: .w600,
          textDecoration: TextDecoration(line: .none),
          padding: Padding.symmetric(vertical: 0.25.rem),
          raw: {
            'color': 'var(--lp-muted)',
            'white-space': 'nowrap',
          },
        ),
        css('&:hover').styles(
          textDecoration: TextDecoration(line: .none),
          raw: {'color': 'var(--lp-accent)'},
        ),
        css('&:focus-visible').styles(
          raw: {
            'outline': '2px solid var(--lp-focus)',
            'outline-offset': '3px',
            'border-radius': '8px',
            'color': 'var(--lp-accent)',
          },
        ),
      ]),
      css('.lp-nav-cta', [
        css('&').styles(
          display: .inlineFlex,
          alignItems: .center,
          justifyContent: .center,
          padding: Padding.symmetric(vertical: 0.45.rem, horizontal: 0.95.rem),
          radius: BorderRadius.circular(999.px),
          backgroundColor: Color('#0B6E99'),
          color: Colors.white,
          fontSize: 0.88.rem,
          fontWeight: .w600,
          textDecoration: TextDecoration(line: .none),
          raw: {
            'min-height': '36px',
            'white-space': 'nowrap',
            'transition': 'background-color 0.15s ease',
          },
        ),
        css('&:hover').styles(
          backgroundColor: Color('#07587F'),
          color: Colors.white,
          textDecoration: TextDecoration(line: .none),
        ),
        css('&:active').styles(
          transform: .translate(y: 1.px),
        ),
        css('&:focus-visible').styles(
          raw: {
            'outline': '2px solid var(--lp-focus)',
            'outline-offset': '3px',
          },
        ),
      ]),

      // Hero section
      css('.lp-hero', [
        css('&').styles(
          padding: Padding.symmetric(vertical: 4.rem),
          raw: {
            'background-color': 'var(--lp-bg)',
            'border-bottom': '1px solid var(--lp-border)',
          },
        ),
      ]),
      css('.lp-hero-grid', [
        css('&').styles(
          raw: {
            'display': 'grid',
            'grid-template-columns': '1.2fr 0.8fr',
            'gap': '3rem',
            'align-items': 'center',
          },
        ),
      ]),
      css('.lp-hero-title', [
        css('&').styles(
          margin: Margin.only(top: Unit.zero, bottom: 1.25.rem),
          fontSize: 2.75.rem,
          fontWeight: .w700,
          raw: {
            'color': 'var(--lp-text)',
            'line-height': '1.12',
            'letter-spacing': '-0.025em',
          },
        ),
      ]),
      css('.lp-hero-sub', [
        css('&').styles(
          margin: Margin.only(top: Unit.zero, bottom: 2.rem),
          fontSize: 1.1.rem,
          raw: {
            'color': 'var(--lp-muted)',
            'line-height': '1.65',
            'max-width': '35rem',
          },
        ),
      ]),
      css('.lp-hero-actions', [
        css('&').styles(
          display: .flex,
          alignItems: .center,
          gap: Gap.all(1.5.rem),
          flexWrap: .wrap,
        ),
      ]),
      css('.lp-btn-primary', [
        css('&').styles(
          display: .inlineFlex,
          alignItems: .center,
          justifyContent: .center,
          padding: Padding.symmetric(vertical: 0.9.rem, horizontal: 1.6.rem),
          radius: BorderRadius.circular(12.px),
          backgroundColor: Color('#0B6E99'),
          color: Colors.white,
          fontSize: 1.rem,
          fontWeight: .w700,
          textDecoration: TextDecoration(line: .none),
          raw: {
            'min-height': '48px',
            'transition': 'background-color 0.15s ease, transform 0.15s ease',
          },
        ),
        css('&:hover').styles(
          backgroundColor: Color('#07587F'),
          color: Colors.white,
          textDecoration: TextDecoration(line: .none),
        ),
        css('&:active').styles(
          transform: .translate(y: 1.px),
        ),
        css('&:focus-visible').styles(
          raw: {
            'outline': '2px solid var(--lp-focus)',
            'outline-offset': '3px',
          },
        ),
      ]),
      css('.lp-link-secondary', [
        css('&').styles(
          fontSize: 0.98.rem,
          fontWeight: .w600,
          textDecoration: TextDecoration(line: .underline),
          padding: Padding.symmetric(vertical: 0.5.rem),
          raw: {
            'color': 'var(--lp-accent)',
            'text-underline-offset': '4px',
          },
        ),
        css('&:hover').styles(
          raw: {'color': 'var(--lp-accent-hover)'},
        ),
        css('&:focus-visible').styles(
          raw: {
            'outline': '2px solid var(--lp-focus)',
            'outline-offset': '3px',
            'border-radius': '8px',
          },
        ),
      ]),
      css('.lp-hero-visual', [
        css('&').styles(
          display: .flex,
          justifyContent: .center,
        ),
      ]),
      css('.lp-hero-shot', [
        css('&').styles(
          width: 100.percent,
          maxWidth: 320.px,
          radius: BorderRadius.circular(20.px),
          raw: {
            'height': 'auto',
            'border': '1px solid var(--lp-border)',
            'box-shadow': '0 18px 40px -20px rgba(7, 88, 127, 0.35)',
          },
        ),
      ]),

      // Facts strip (flat, hairline separated — no card boxes)
      css('.lp-facts', [
        css('&').styles(
          padding: Padding.symmetric(vertical: 2.rem),
          raw: {
            'background-color': 'var(--lp-surface)',
            'border-bottom': '1px solid var(--lp-border)',
          },
        ),
      ]),
      css('.lp-facts-grid', [
        css('&').styles(
          raw: {
            'display': 'grid',
            'grid-template-columns': 'repeat(4, minmax(0, 1fr))',
            'gap': '1.5rem',
          },
        ),
      ]),
      css('.lp-fact-title', [
        css('&').styles(
          fontSize: 0.98.rem,
          fontWeight: .w700,
          margin: Margin.only(bottom: 0.3.rem),
          raw: {'color': 'var(--lp-accent)'},
        ),
      ]),
      css('.lp-fact-body', [
        css('&').styles(
          margin: Margin.all(Unit.zero),
          fontSize: 0.88.rem,
          raw: {
            'color': 'var(--lp-muted)',
            'line-height': '1.5',
          },
        ),
      ]),

      // Sections
      css('.lp-section', [
        css('&').styles(
          padding: Padding.symmetric(vertical: 4.rem),
          raw: {'background-color': 'var(--lp-bg)'},
        ),
      ]),
      css('.lp-section-alt', [
        css('&').styles(
          raw: {
            'background-color': 'var(--lp-surface)',
            'border-top': '1px solid var(--lp-border)',
            'border-bottom': '1px solid var(--lp-border)',
          },
        ),
      ]),
      css('.lp-section-head', [
        css('&').styles(
          maxWidth: 42.rem,
          margin: Margin.only(bottom: 2.5.rem),
        ),
      ]),
      css('.lp-section-title', [
        css('&').styles(
          margin: Margin.only(top: Unit.zero, bottom: 0.65.rem),
          fontSize: 2.rem,
          fontWeight: .w700,
          raw: {
            'color': 'var(--lp-text)',
            'line-height': '1.2',
            'letter-spacing': '-0.02em',
          },
        ),
      ]),
      css('.lp-section-sub', [
        css('&').styles(
          margin: Margin.all(Unit.zero),
          fontSize: 1.02.rem,
          raw: {
            'color': 'var(--lp-muted)',
            'line-height': '1.6',
          },
        ),
      ]),

      // How it works (semantic ordered list, no tinted card tiles)
      css('.lp-steps-list', [
        css('&').styles(
          listStyle: .none,
          margin: Margin.all(Unit.zero),
          padding: Padding.all(Unit.zero),
          raw: {
            'display': 'grid',
            'grid-template-columns': 'repeat(3, minmax(0, 1fr))',
            'gap': '2rem',
          },
        ),
      ]),
      css('.lp-step-item', [
        css('&').styles(
          padding: Padding.only(top: 1.25.rem),
          margin: Margin.all(Unit.zero),
          raw: {'border-top': '2px solid var(--lp-accent)'},
        ),
      ]),
      css('.lp-step-num', [
        css('&').styles(
          display: .block,
          fontSize: 0.9.rem,
          fontWeight: .w700,
          margin: Margin.only(bottom: 0.5.rem),
          raw: {
            'color': 'var(--lp-accent)',
            'font-variant-numeric': 'tabular-nums',
          },
        ),
      ]),
      css('.lp-item-title', [
        css('&').styles(
          fontSize: 1.15.rem,
          fontWeight: .w700,
          margin: Margin.only(top: Unit.zero, bottom: 0.5.rem),
          raw: {
            'color': 'var(--lp-text)',
            'line-height': '1.3',
          },
        ),
      ]),
      css('.lp-item-body', [
        css('&').styles(
          margin: Margin.all(Unit.zero),
          fontSize: 0.95.rem,
          raw: {
            'color': 'var(--lp-muted)',
            'line-height': '1.6',
          },
        ),
      ]),

      // App screenshot gallery
      css('.lp-gallery-grid', [
        css('&').styles(
          raw: {
            'display': 'grid',
            'grid-template-columns': 'repeat(2, minmax(0, 1fr))',
            'gap': '2.5rem',
          },
        ),
      ]),
      css('.lp-gallery-figure', [
        css('&').styles(
          margin: Margin.all(Unit.zero),
          display: .flex,
          flexDirection: .column,
          alignItems: .center,
          gap: Gap.all(1.rem),
        ),
      ]),
      css('.lp-gallery-shot', [
        css('&').styles(
          width: 100.percent,
          maxWidth: 300.px,
          radius: BorderRadius.circular(20.px),
          raw: {
            'height': 'auto',
            'border': '1px solid var(--lp-border)',
          },
        ),
      ]),
      css('.lp-gallery-caption', [
        css('&').styles(
          maxWidth: 24.rem,
          textAlign: .center,
          fontSize: 0.92.rem,
          raw: {
            'color': 'var(--lp-muted)',
            'line-height': '1.5',
          },
        ),
      ]),

      // Features (flat hairline-divided grid, no boxes or shadows)
      css('.lp-features-grid', [
        css('&').styles(
          raw: {
            'display': 'grid',
            'grid-template-columns': 'repeat(2, minmax(0, 1fr))',
            'gap': '2rem 2.5rem',
          },
        ),
      ]),
      css('.lp-feature-item', [
        css('&').styles(
          padding: Padding.only(top: 1.25.rem),
          raw: {'border-top': '1px solid var(--lp-border)'},
        ),
      ]),

      // FAQ
      css('.lp-faq-wrap', [
        css('&').styles(maxWidth: 46.rem),
      ]),
      css('.lp-faq-list', [
        css('&').styles(
          display: .flex,
          flexDirection: .column,
          raw: {'border-top': '1px solid var(--lp-border)'},
        ),
      ]),
      css('.lp-faq-item', [
        css('&').styles(
          padding: Padding.symmetric(vertical: 1.15.rem),
          raw: {'border-bottom': '1px solid var(--lp-border)'},
        ),
      ]),
      css('.lp-faq-q', [
        css('&').styles(
          display: .flex,
          alignItems: .center,
          justifyContent: .spaceBetween,
          gap: Gap.all(1.rem),
          fontSize: 1.02.rem,
          fontWeight: .w700,
          cursor: .pointer,
          padding: Padding.symmetric(vertical: 0.25.rem),
          raw: {
            'color': 'var(--lp-text)',
            'list-style': 'none',
          },
        ),
        css('&::-webkit-details-marker').styles(raw: {'display': 'none'}),
        css('&::after').styles(
          raw: {
            'content': '"+"',
            'flex-shrink': '0',
            'color': 'var(--lp-accent)',
            'font-weight': '700',
            'font-size': '1.25rem',
            'line-height': '1',
          },
        ),
        css('&:focus-visible').styles(
          raw: {
            'outline': '2px solid var(--lp-focus)',
            'outline-offset': '4px',
            'border-radius': '8px',
          },
        ),
      ]),
      css('.lp-faq-item[open] .lp-faq-q::after', [
        css('&').styles(raw: {'content': '"−"'}),
      ]),
      css('.lp-faq-a', [
        css('&').styles(
          margin: Margin.only(top: 0.75.rem, bottom: Unit.zero),
          fontSize: 0.95.rem,
          raw: {
            'color': 'var(--lp-muted)',
            'line-height': '1.65',
          },
        ),
      ]),

      // Bottom CTA (vertical cerulean gradient from app_icon.svg)
      css('.lp-cta-section', [
        css('&').styles(
          padding: Padding.symmetric(vertical: 4.rem),
          raw: {'background-color': 'var(--lp-bg)'},
        ),
      ]),
      css('.lp-cta-card', [
        css('&').styles(
          radius: BorderRadius.circular(20.px),
          padding: Padding.symmetric(vertical: 3.25.rem, horizontal: 2.rem),
          textAlign: .center,
          color: Colors.white,
          raw: {
            'background':
                'linear-gradient(180deg, #1288B8 0%, #0B6E99 55%, #07587F 100%)',
          },
        ),
      ]),
      css('.lp-cta-title', [
        css('&').styles(
          margin: Margin.only(top: Unit.zero, bottom: 0.85.rem),
          fontSize: 2.15.rem,
          fontWeight: .w700,
          color: Colors.white,
          raw: {'letter-spacing': '-0.02em', 'line-height': '1.2'},
        ),
      ]),
      css('.lp-cta-sub', [
        css('&').styles(
          maxWidth: 38.rem,
          margin: Margin.only(left: Unit.auto, right: Unit.auto, bottom: 1.75.rem),
          fontSize: 1.02.rem,
          color: Color('#E6F4FA'),
          raw: {'line-height': '1.6'},
        ),
      ]),
      css('.lp-cta-actions', [
        css('&').styles(
          display: .flex,
          flexDirection: .column,
          alignItems: .center,
          gap: Gap.all(0.9.rem),
        ),
      ]),
      css('.lp-btn-cta-light', [
        css('&').styles(
          display: .inlineFlex,
          alignItems: .center,
          justifyContent: .center,
          padding: Padding.symmetric(vertical: 0.9.rem, horizontal: 1.75.rem),
          radius: BorderRadius.circular(12.px),
          backgroundColor: Colors.white,
          color: Color('#07587F'),
          fontSize: 1.rem,
          fontWeight: .w700,
          textDecoration: TextDecoration(line: .none),
          raw: {'min-height': '48px'},
        ),
        css('&:hover').styles(
          backgroundColor: Color('#E6F4FA'),
          color: Color('#07587F'),
          textDecoration: TextDecoration(line: .none),
        ),
        css('&:active').styles(
          transform: .translate(y: 1.px),
        ),
        css('&:focus-visible').styles(
          raw: {
            'outline': '2px solid #FFFFFF',
            'outline-offset': '3px',
          },
        ),
      ]),
      css('.lp-cta-contact', [
        css('&').styles(
          color: Colors.white,
          fontSize: 0.94.rem,
          fontWeight: .w600,
          textDecoration: TextDecoration(line: .underline),
          padding: Padding.symmetric(vertical: 0.25.rem, horizontal: 0.5.rem),
          raw: {'text-underline-offset': '4px'},
        ),
        css('&:hover').styles(color: Color('#E6F4FA')),
        css('&:focus-visible').styles(
          raw: {
            'outline': '2px solid #FFFFFF',
            'outline-offset': '3px',
            'border-radius': '8px',
          },
        ),
      ]),

      // Footer
      css('.lp-footer', [
        css('&').styles(
          padding: Padding.symmetric(vertical: 2.5.rem),
          raw: {
            'background-color': 'var(--lp-surface)',
            'border-top': '1px solid var(--lp-border)',
          },
        ),
      ]),
      css('.lp-footer-inner', [
        css('&').styles(
          display: .flex,
          flexDirection: .column,
          alignItems: .center,
          gap: Gap.all(0.85.rem),
          textAlign: .center,
        ),
      ]),
      css('.lp-footer-disclaimer', [
        css('&').styles(
          margin: Margin.all(Unit.zero),
          maxWidth: 42.rem,
          fontSize: 0.88.rem,
          raw: {'color': 'var(--lp-muted)'},
        ),
      ]),
      css('.lp-footer-links', [
        css('&').styles(
          display: .flex,
          gap: Gap.all(1.5.rem),
          flexWrap: .wrap,
          justifyContent: .center,
          fontSize: 0.9.rem,
          fontWeight: .w600,
        ),
        css('a').styles(
          padding: Padding.symmetric(vertical: 0.25.rem),
          raw: {'color': 'var(--lp-accent)'},
        ),
        css('a:focus-visible').styles(
          raw: {
            'outline': '2px solid var(--lp-focus)',
            'outline-offset': '3px',
            'border-radius': '8px',
          },
        ),
      ]),
      css('.lp-footer-copy', [
        css('&').styles(
          margin: Margin.all(Unit.zero),
          fontSize: 0.82.rem,
          raw: {'color': 'var(--lp-muted)'},
        ),
      ]),

      // Responsive breakpoints
      css.media(MediaQuery.screen(maxWidth: 960.px), [
        css('.lp-hero-grid').styles(
          raw: {
            'grid-template-columns': '1fr',
            'gap': '2.5rem',
          },
        ),
        css('.lp-hero-copy').styles(textAlign: .center),
        css('.lp-hero-sub').styles(
          margin: Margin.only(left: Unit.auto, right: Unit.auto, bottom: 2.rem),
        ),
        css('.lp-hero-actions').styles(justifyContent: .center),
        css('.lp-facts-grid').styles(
          raw: {'grid-template-columns': 'repeat(2, minmax(0, 1fr))'},
        ),
        css('.lp-steps-list').styles(
          raw: {'grid-template-columns': '1fr'},
        ),
        css('.lp-gallery-grid').styles(
          raw: {'grid-template-columns': '1fr'},
        ),
        css('.lp-features-grid').styles(
          raw: {'grid-template-columns': '1fr'},
        ),
      ]),
      css.media(MediaQuery.screen(maxWidth: 640.px), [
        css('.lp-nav-inner').styles(
          padding: Padding.symmetric(vertical: 0.7.rem, horizontal: 1.rem),
        ),
        css('.lp-nav-links').styles(
          gap: Gap.all(0.75.rem),
        ),
        css('.lp-nav-link').styles(
          fontSize: 0.84.rem,
        ),
        css('.lp-hero').styles(
          padding: Padding.symmetric(vertical: 2.75.rem),
        ),
        css('.lp-hero-title').styles(fontSize: 2.05.rem),
        css('.lp-section').styles(
          padding: Padding.symmetric(vertical: 3.rem),
        ),
        css('.lp-section-title').styles(fontSize: 1.65.rem),
        css('.lp-cta-title').styles(fontSize: 1.7.rem),
        css('.lp-facts-grid').styles(
          raw: {'grid-template-columns': '1fr'},
        ),
        css('.lp-btn-primary, .lp-btn-cta-light').styles(width: 100.percent),
      ]),
    ];
