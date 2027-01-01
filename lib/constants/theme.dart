import 'package:jaspr/dom.dart';

@css
List<StyleRule> get globalStyles => [
      css('html', [
        css('&').styles(raw: {'scroll-behavior': 'smooth'}),
      ]),
      css('body', [
        css('&').styles(
          margin: Margin.all(Unit.zero),
          fontFamily: .list([
            FontFamily('Plus Jakarta Sans'),
            FontFamily('Noto Sans Devanagari'),
            FontFamily('-apple-system'),
            FontFamily('BlinkMacSystemFont'),
            FontFamily('Segoe UI'),
            FontFamily('Roboto'),
            FontFamilies.sansSerif,
          ]),
          lineHeight: 1.6.em,
          color: Color('#333333'),
          backgroundColor: Color('#F5F7F9'),
        ),
      ]),
      css('a', [
        css('&').styles(
          color: Color('#0E8BC0'),
          textDecoration: TextDecoration(line: .none),
        ),
        css('&:hover').styles(
          textDecoration: TextDecoration(line: .underline),
        ),
      ]),
      css('h2', [
        css('&').styles(
          color: Color('#0B6E99'),
          margin: Margin.only(bottom: 1.rem),
          padding: Padding.only(bottom: 0.5.rem),
          border: Border.only(bottom: BorderSide.solid(color: Color('#E4E9EE'))),
        ),
      ]),
      css('h3', [
        css('&').styles(
          color: Color('#0B6E99'),
          margin: Margin.only(top: 1.25.rem, bottom: 0.5.rem),
        ),
      ]),
      css('p', [
        css('&').styles(margin: Margin.only(bottom: 1.rem)),
      ]),
      css('ul, ol', [
        css('&').styles(
          margin: Margin.symmetric(vertical: 0.5.rem),
          padding: Padding.only(left: 1.5.rem),
        ),
      ]),
      css('li', [
        css('&').styles(margin: Margin.only(bottom: 0.5.rem)),
      ]),
      css.media(MediaQuery.raw('(prefers-reduced-motion: reduce)'), [
        css('html').styles(raw: {'scroll-behavior': 'auto'}),
        css('*, *::before, *::after').styles(
          raw: {
            'animation-duration': '0.01ms !important',
            'animation-iteration-count': '1 !important',
            'transition-duration': '0.01ms !important',
          },
        ),
      ]),
    ];
