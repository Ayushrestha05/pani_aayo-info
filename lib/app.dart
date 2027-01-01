import 'package:jaspr/jaspr.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'pages/landing_page.dart';
import 'pages/privacy_policy_page.dart';
import 'pages/terms_and_conditions_page.dart';

class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return Router(
      routes: [
        Route(
          path: '/',
          builder: (context, state) => LandingPage(),
        ),
        Route(
          path: '/privacy-policy',
          builder: (context, state) => PrivacyPolicyPage(),
        ),
        Route(
          path: '/terms-and-conditions',
          builder: (context, state) => TermsAndConditionsPage(),
        ),
      ],
      errorBuilder: (context, state) => _NotFoundPage(),
    );
  }
}

class _NotFoundPage extends StatelessComponent {
  const _NotFoundPage();

  @override
  Component build(BuildContext context) {
    return div(classes: 'container', [
      h1([.text('404 - Page Not Found')]),
      p([.text('The page you are looking for does not exist.')]),
      a(href: '/', [.text('Go Home')]),
    ]);
  }
}

@css
List<StyleRule> get landingStyles => [
      css('.container', [
        css('&').styles(
          maxWidth: 800.px,
          margin: Margin.all(Unit.auto),
          padding: Padding.all(2.rem),
        ),
      ]),
      ...landingPageStyles,
    ];
