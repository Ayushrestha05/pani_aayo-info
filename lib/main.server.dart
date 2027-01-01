import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import 'app.dart';
import 'main.server.options.dart';

void main() {
  Jaspr.initializeApp(options: defaultServerOptions);
  runApp(
    Document(
      title: 'Pani Aayo! - Kathmandu Valley Water Schedules & Alerts',
      lang: 'en',
      meta: {
        'description':
            'Track Kathmandu Valley KUKL water distribution schedules in BS & AD, get water arrival alerts, and check live neighborhood tap reports. Free and offline-first.',
        'twitter:card': 'summary_large_image',
        'theme-color': '#0B6E99',
        'color-scheme': 'light dark',
      },
      head: [
        Component.element(
          tag: 'meta',
          attributes: {
            'property': 'og:title',
            'content': 'Pani Aayo! - Kathmandu Valley Water Schedules & Alerts',
          },
        ),
        Component.element(
          tag: 'meta',
          attributes: {
            'property': 'og:description',
            'content':
                'Track Kathmandu Valley KUKL water distribution schedules in BS & AD, get water arrival alerts, and check live neighborhood tap reports. Free and offline-first.',
          },
        ),
        Component.element(
          tag: 'meta',
          attributes: {
            'property': 'og:type',
            'content': 'website',
          },
        ),
        link(rel: 'preconnect', href: 'https://fonts.googleapis.com'),
        link(
          rel: 'preconnect',
          href: 'https://fonts.gstatic.com',
          attributes: {'crossorigin': ''},
        ),
        link(
          rel: 'stylesheet',
          href:
              'https://fonts.googleapis.com/css2?family=Noto+Sans+Devanagari:wght@400;600;700&family=Plus+Jakarta+Sans:wght@400;600;700&display=swap',
        ),
        link(rel: 'icon', type: 'image/svg+xml', href: '/assets/app_icon.svg'),
        link(rel: 'icon', type: 'image/png', href: '/assets/app_icon.png'),
        link(rel: 'icon', type: 'image/x-icon', href: '/favicon.ico'),
      ],
      body: App(),
    ),
  );
}
