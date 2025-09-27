import 'dart:html' as html;

class SeoService {
  void setMeta(
      {required String title,
      String? description,
      String? image,
      String? path}) {
    html.document.title = title;
    _set(
        'meta[name="description"]',
        (el) => el.setAttribute('content',
            description ?? 'Vital Network — Crypto Airdrop Platform'));
    _og('og:title', title);
    _og('og:description',
        description ?? 'Discover, verify, and claim token airdrops safely');
    if (image != null) _og('og:image', image);
    if (path != null) _og('og:url', html.window.location.origin + path);
  }

  void _og(String property, String content) {
    _set('meta[property="$property"]',
        (el) => el.setAttribute('content', content));
  }

  void _set(String selector, void Function(html.Element el) apply) {
    var el = html.document.head!.querySelector(selector);
    el ??= html.MetaElement()
      ..setAttribute(selector.startsWith('meta[name') ? 'name' : 'property',
          selector.split('=')[1].replaceAll(']', '').replaceAll('"', ''));
    apply(el);
    if (!html.document.head!.children.contains(el)) {
      html.document.head!.append(el);
    }
  }
}
