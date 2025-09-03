import 'package:oneklik/remote/models/banner_response.dart';

// Example usage of the Banner models
void main() {
  // Example JSON data
  final jsonData = {
    "status": 200,
    "message": "get list banner successfully",
    "meta": {
      "page": 1,
      "limit": 10,
      "offset": 0,
      "order": "ASC",
      "sort_by": "priority",
      "count": 55,
      "total_page": 6,
      "search": "",
      "status": "publish"
    },
    "data": [
      {
        "id": "9a8sdh9gdpbqw-a7daso-dagd9a",
        "title": "Banner 1",
        "description": "",
        "image_url": "https://api.badiklat.com/sample-banner.png",
        "priority": "1",
        "type": "general",
        "redirect_url": "#",
        "audiences": null,
        "start_time": "2025-08-29 12:00:00",
        "end_time": "2025-09-29 23:59:59",
        "display_duration": 2000,
        "status": "publish",
        "created_at": "2025-08-29 10:00:00",
        "modified_at": ""
      },
      {
        "id": "9a8sdh9gdpbqw-a7daso-dagd9a",
        "title": "Banner 2",
        "description": "",
        "image_url": "https://api.badiklat.com/sample-banner.png",
        "priority": "2",
        "type": "program",
        "redirect_url": "https://api.badiklat.com/deeplink/program-id-1",
        "audiences": "[{\"target\":\"golongan\",\"value\":\"Golongan IIIA\"}]",
        "start_time": "2025-08-29 12:00:00",
        "end_time": "2025-09-29 23:59:59",
        "display_duration": 2000,
        "status": "publish",
        "created_at": "2025-08-29 10:00:00",
        "modified_at": ""
      }
    ]
  };

  // Parse JSON to BannerResponse object
  final bannerResponse = BannerResponse.fromJson(jsonData);
  
  print('Status: ${bannerResponse.status}');
  print('Message: ${bannerResponse.message}');
  print('Total banners: ${bannerResponse.data.length}');
  
  // Access meta information
  final meta = bannerResponse.meta;
  print('Page: ${meta.page}');
  print('Total pages: ${meta.totalPage}');
  print('Count: ${meta.count}');
  
  // Access banner data
  for (int i = 0; i < bannerResponse.data.length; i++) {
    final banner = bannerResponse.data[i];
    print('\nBanner ${i + 1}:');
    print('  Title: ${banner.title}');
    print('  Type: ${banner.type}');
    print('  Priority: ${banner.priority}');
    print('  Image URL: ${banner.imageUrl}');
    print('  Redirect URL: ${banner.redirectUrl}');
    
    // Parse audiences if available
    final audiences = banner.parsedAudiences;
    if (audiences != null) {
      print('  Audiences:');
      for (final audience in audiences) {
        print('    ${audience.target}: ${audience.value}');
      }
    } else {
      print('  Audiences: None');
    }
  }
  
  // Convert back to JSON
  final jsonOutput = bannerResponse.toJson();
  print('\nConverted back to JSON: ${jsonOutput}');
}
