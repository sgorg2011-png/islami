import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';

class AzkarDetailsScreen extends StatefulWidget {
  static const String routeName = 'azkar_details';
  const AzkarDetailsScreen({super.key});

  @override
  State<AzkarDetailsScreen> createState() => _AzkarDetailsScreenState();
}
class _AzkarDetailsScreenState extends State<AzkarDetailsScreen> {
  late List<Map<String, dynamic>> azkarList;
  String _cleanContent(String content) {
    if (content.contains("\\n', '")) {
      var cleaned = content.replaceAll("\\n', '", "\n");
      cleaned = cleaned.replaceAll("', '", "\n");
      cleaned = cleaned.replaceAll("', \"", "\n");
      cleaned = cleaned.replaceAll("\", '", "\n");
      cleaned = cleaned.trim();
      while (cleaned.startsWith("'") || cleaned.startsWith("\"")) {
        cleaned = cleaned.substring(1);
      }
      while (cleaned.endsWith("'") || cleaned.endsWith("\"")) {
        cleaned = cleaned.substring(0, cleaned.length - 1);
      }
      return cleaned.replaceAll("\\n", "\n").trim();
    }
    return content.replaceAll("\\n", "\n").trim();
  }
  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final String title = args['title'];
    final List<dynamic> rawData = args['data'];
    azkarList = [];
    for (var item in rawData) {
      if (item is List) {
        for (var subItem in item) {
          if (subItem is Map &&
              subItem['content'] != null &&
              subItem['content'] != "stop") {
            var map = Map<String, dynamic>.from(subItem);
            map['content'] = _cleanContent(map['content'].toString());
            azkarList.add(map);
          }
        }
      } else if (item is Map &&
          item['content'] != null &&
          item['content'] != "stop") {
        var map = Map<String, dynamic>.from(item);
        map['content'] = _cleanContent(map['content'].toString());
        azkarList.add(map);
      }
    }

    if (!context.mounted) return const SizedBox();

    return Scaffold(
      backgroundColor: const Color(0xFF202020),
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: AppColors.primaryColor,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      Expanded(
                        child: Text(
                          title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppColors.primaryColor,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 48), // Spacer for balance
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 20,
                      top: 10,
                      bottom: 20,
                    ),
                    itemCount: azkarList.length,
                    itemBuilder: (context, index) {
                      final item = azkarList[index];
                      return _AzkarItem(
                        content: item['content'] ?? "",
                        description: item['description'] ?? "",
                        initialCount: int.tryParse(item['count'] ?? "1") ?? 1,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class _AzkarItem extends StatefulWidget {
  final String content;
  final String description;
  final int initialCount;
  const _AzkarItem({
    required this.content,
    required this.description,
    required this.initialCount,
  });
  @override
  State<_AzkarItem> createState() => _AzkarItemState();
}
class _AzkarItemState extends State<_AzkarItem> {
  late int count;
  @override
  void initState() {
    super.initState();
    count = widget.initialCount;
  }
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (count > 0) {
          setState(() {
            count--;
          });
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.primaryColor, width: 1.5),
        ),
        child: Column(
          children: [
            Text(
              widget.content,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                height: 1.5,
              ),
            ),
            if (widget.description.isNotEmpty) ...[
              const SizedBox(height: 15),
              Text(
                widget.description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.primaryColor,
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                "$count",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
