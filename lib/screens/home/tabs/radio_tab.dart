import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_colors.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  bool isRadioSelected = true;
  int playingIndex = -1;
  List<bool> isMutedList = List.generate(
    20,
    (index) => false,
  );

  late AudioPlayer _audioPlayer;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  final List<String> radioUrls = [
    "https://backup.qurango.net/radio/ibrahim_alakdar",
    "https://backup.qurango.net/radio/yassin_al_jazairi",
    "https://backup.qurango.net/radio/tarabeelsi",
    "https://backup.qurango.net/radio/doukali_mohammad_al_alim",
    "https://backup.qurango.net/radio/mohammad_al_tablaway",
    "https://backup.qurango.net/radio/hani_arrifai",
    "https://backup.qurango.net/radio/khaled_alqahtani",
    "https://backup.qurango.net/radio/mishari_al_afasi",
    "https://backup.qurango.net/radio/maher_al_muaiqly",
    "https://backup.qurango.net/radio/saud_al_shuraim",
  ];

  void _togglePlay(int index) async {
    if (playingIndex == index) {
      await _audioPlayer.pause();
      if (!mounted) return;
      setState(() {
        playingIndex = -1;
      });
    } else {
      await _audioPlayer.stop();
      await _audioPlayer.play(UrlSource(radioUrls[index % radioUrls.length]));
      if (!mounted) return;
      setState(() {
        playingIndex = index;
      });
    }
  }

  void _toggleMute(int index) async {
    setState(() {
      isMutedList[index] = !isMutedList[index];
    });
    if (playingIndex == index) {
      await _audioPlayer.setVolume(isMutedList[index] ? 0 : 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 20, bottom: 10),
          child: Image.asset(AppAssets.logo, height: 120),
        ),

        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.6),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() {
                    isRadioSelected = true;
                  }),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: isRadioSelected
                          ? AppColors.primaryColor
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "Radio",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isRadioSelected ? Colors.black : Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() {
                    isRadioSelected = false;
                  }),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: !isRadioSelected
                          ? AppColors.primaryColor
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "Reciters",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: !isRadioSelected ? Colors.black : Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            itemCount: 10,
            itemBuilder: (context, index) {
              String title = "";
              if (isRadioSelected) {
                switch (index) {
                  case 0:
                    title = "Radio Ibrahim Al-Akdar";
                    break;
                  case 1:
                    title = "Radio Al-Qaria Yassen";
                    break;
                  case 2:
                    title = "Radio Ahmed Al-trabulsi";
                    break;
                  case 3:
                    title = "Radio Addokali Mohammad Alalim";
                    break;
                  case 4:
                    title = "Radio Mohammad Al-Tablawi";
                    break;
                  case 5:
                    title = "Radio Hani Ar-Rifai";
                    break;
                  case 6:
                    title = "Radio Khaled Al-Qahtani";
                    break;
                  case 7:
                    title = "Radio Mishary Al-Afasy";
                    break;
                  case 8:
                    title = "Radio Maher Al-Muaiqly";
                    break;
                  case 9:
                    title = "Radio Saud Al-Shuraim";
                    break;
                  default:
                    title = "Radio Channel ${index + 1}";
                }
              } else {
                switch (index) {
                  case 0:
                    title = "Ibrahim Al-Akdar";
                    break;
                  case 1:
                    title = "Akram Alalaqmi";
                    break;
                  case 2:
                    title = "Majed Al-Enezi";
                    break;
                  case 3:
                    title = "Malik Shaibat Alhamed";
                    break;
                  case 4:
                    title = "Mohammad Al-Tablawi";
                    break;
                  case 5:
                    title = "Hani Ar-Rifai";
                    break;
                  case 6:
                    title = "Khaled Al-Qahtani";
                    break;
                  case 7:
                    title = "Mishary Al-Afasy";
                    break;
                  case 8:
                    title = "Maher Al-Muaiqly";
                    break;
                  case 9:
                    title = "Saud Al-Shuraim";
                    break;
                  default:
                    title = "Reciter ${index + 1}";
                }
              }

              bool isPlaying = playingIndex == index;
              bool isMuted = isMutedList[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 15),
                height: 133,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Opacity(
                        opacity: 0.6,
                        child: Image.asset(
                          isPlaying
                              ? AppAssets.radioOpen
                              : AppAssets.radioClosed,
                          width: double.infinity,
                          height: isPlaying ? 50 : 90,
                          fit: isPlaying ? BoxFit.cover : BoxFit.cover,
                        ),
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 10),
                        Text(
                          title,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () => _togglePlay(index),
                              child: Icon(
                                isPlaying ? Icons.pause : Icons.play_arrow,
                                color: Colors.black,
                                size: 44,
                              ),
                            ),
                            const SizedBox(width: 15),
                            GestureDetector(
                              onTap: () => _toggleMute(index),
                              child: Icon(
                                isMuted ? Icons.volume_off : Icons.volume_up,
                                color: Colors.black,
                                size: 32,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
