import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/arabic_utils.dart';
import 'package:islami/core/sura_data.dart';
import 'package:islami/models/sura_model.dart';
import 'package:islami/screens/home/widgets/most_recent_card.dart';
import 'package:islami/screens/sura_details/sura_details_screen.dart';

class QuranTab extends StatefulWidget {
  final List<SuraModel> recentSuras;
  final VoidCallback onRefresh;
  final Function(int) onSuraSaved;
  const QuranTab({
    super.key,
    required this.recentSuras,
    required this.onRefresh,
    required this.onSuraSaved,
  });
  @override
  State<QuranTab> createState() => _QuranTabState();
}
class _QuranTabState extends State<QuranTab> {
  String searchQuery = "";

  List<SuraModel> get filteredSuras {
    if (searchQuery.isEmpty) return SuraData.suraList;
    String query = ArabicUtils.removeDiacritics(searchQuery).toLowerCase();
    return SuraData.suraList.where((sura) {
      return sura.englishName.toLowerCase().contains(query) ||
          sura.arabicNameClean.contains(query);
    }).toList();
  }

  List<SuraModel> get filteredRecentSuras {
    if (searchQuery.isEmpty) return widget.recentSuras;
    String query = ArabicUtils.removeDiacritics(searchQuery).toLowerCase();
    return widget.recentSuras.where((sura) {
      return sura.englishName.toLowerCase().contains(query) ||
          sura.arabicNameClean.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    var recent = filteredRecentSuras;
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 10),
              child: Image.asset(AppAssets.logo, height: 120),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: TextField(
              onChanged: (value) => setState(() => searchQuery = value),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              decoration: InputDecoration(
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Image.asset(
                    AppAssets.quranIcon,
                    color: AppColors.primaryColor,
                    width: 24,
                    height: 24,
                  ),
                ),
                hintText: "Sura Name",
                hintStyle: const TextStyle(color: Colors.white),
                filled: true,
                fillColor: Colors.black.withOpacity(0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: AppColors.primaryColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: AppColors.primaryColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: AppColors.primaryColor),
                ),
              ),
            ),
          ),

          if (recent.isNotEmpty) ...[
            const Padding(
              padding: EdgeInsets.only(left: 20, top: 15, bottom: 10),
              child: Text(
                "Most Recently",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: recent.length,
                itemBuilder: (context, index) {
                  var sura = recent[index];
                  return MostRecentCard(
                    sura: sura,
                    onTap: () {
                      widget.onSuraSaved(sura.index);
                      Navigator.pushNamed(
                        context,
                        SuraDetailsScreen.routeName,
                        arguments: sura,
                      );
                    },
                  );
                },
              ),
            ),
          ],

          const Padding(
            padding: EdgeInsets.only(left: 20, top: 20, bottom: 10),
            child: Text(
              "Suras List",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredSuras.length,
            separatorBuilder: (context, index) => const Divider(
              color: Colors.white24,
              indent: 20,
              endIndent: 20,
              thickness: 0.5,
            ),
            itemBuilder: (context, index) {
              var sura = filteredSuras[index];
              return InkWell(
                onTap: () {
                  widget.onSuraSaved(sura.index);
                  Navigator.pushNamed(
                    context,
                    SuraDetailsScreen.routeName,
                    arguments: sura,
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.asset(AppAssets.suraNumberFrame, width: 45),
                          Text(
                            "${sura.index}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 18),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            sura.englishName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "${sura.numberOfVerses} Verses",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        sura.arabicNameClean,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
