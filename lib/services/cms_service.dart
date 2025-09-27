import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class CmsService {
  late Map<String, dynamic> config;
  late List<dynamic> faqs;
  late String whitepaperMarkdown;
  late List<Map<String, dynamic>> blogs;
  late List<dynamic> listings;

  Future<void> loadAll() async {
    try {
      config = jsonDecode(await rootBundle.loadString('assets/cms/config.json'))
          as Map<String, dynamic>;
      faqs = jsonDecode(await rootBundle.loadString('assets/cms/faqs.json'))
          as List<dynamic>;
      whitepaperMarkdown =
          await rootBundle.loadString('assets/cms/whitepaper.md');
      final blogsIndex =
          jsonDecode(await rootBundle.loadString('assets/cms/blogs/index.json'))
              as List<dynamic>;
      blogs = [];
      for (final entry in blogsIndex) {
        final path = 'assets/cms/blogs/${entry['file']}';
        blogs.add({
          'title': entry['title'],
          'excerpt': entry['excerpt'],
          'content': await rootBundle.loadString(path),
        });
      }
      listings =
          jsonDecode(await rootBundle.loadString('assets/cms/listings.json'))
              as List<dynamic>;
      print('CMS Service: Loaded ${listings.length} listings');
    } catch (e) {
      print('CMS Service Error: $e');
      // Set defaults to prevent crashes
      config = {};
      faqs = [];
      whitepaperMarkdown = '';
      blogs = [];
      listings = [];
    }
  }
}
