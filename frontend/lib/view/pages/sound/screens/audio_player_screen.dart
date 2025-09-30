import '../../../../core/export/export.dart';

class AudioPlayerScreen extends StatefulWidget {
  const AudioPlayerScreen({super.key});

  @override
  State<AudioPlayerScreen> createState() => _AudioPlayerScreenState();
}

class _AudioPlayerScreenState extends State<AudioPlayerScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<AudioProvider>().init();
    });
  }

  @override
  Widget build(BuildContext context) {
    String soundUrl = ModalRoute.of(context)!.settings.arguments as String;
    return PopScope(
      onPopInvoked: (didPop) {
        context.read<AudioProvider>().onClose();
      },
      child: Scaffold(
        appBar: drawerAppBar(
          context: context,
          title: 'Audio Player',
          onBack: () {
            context.read<AudioProvider>().onClose();
            Navigator.of(context).pop();
          },
        ),
        body: SafeArea(
          child: (soundUrl == "")
              ? Center(
                  child: outfitText(text: 'Audio Url Not Found', fontSize: 20, fontWeight: FontWeight.w500))
              : Padding(
                  padding: paddingH,
                  child: Column(
                    children: [
                      const Center(
                        child: ImageView(
                          path: AssetConstants.appLogo,
                          height: 55,
                          fit: BoxFit.cover,
                        ),
                      ),
                      h(42),
                      const Center(
                        child: ImageView(
                          path: AssetConstants.music3,
                          width: 215,
                          fit: BoxFit.cover,
                        ),
                      ),
                      h(37),
                      Padding(
                        padding: paddingH,
                        child: outfitText(
                            text: 'Begin your Therapy session',
                            textAlign: TextAlign.center,
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                            color: primaryColor),
                      ),
                      h(13),
                      Padding(
                        padding: paddingH,
                        child: outfitText(
                            text: 'Start your sound therapy with Jv Scan and replenishing your frequencies',
                            color: grey9,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            textAlign: TextAlign.center),
                      ),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            onPressed: () {
                              context.read<AudioProvider>().forward();
                            },
                            icon: const ImageView(
                              height: 30,
                              width: 30,
                              fit: BoxFit.cover,
                              path: AssetConstants.backward,
                            ),
                          ),
                          w(14),
                          Container(
                            height: sizer(context, 0.082),
                            width: sizer(context, 0.082),
                            alignment: Alignment.center,
                            decoration: const ShapeDecoration(shape: OvalBorder(), color: secondaryColor),
                            child: Container(
                              height: sizer(context, 0.063),
                              width: sizer(context, 0.063),
                              decoration: const ShapeDecoration(shape: OvalBorder(), color: primaryColor),
                              alignment: Alignment.center,
                              child: (context.watch<AudioProvider>().play)
                                  ? IconButton(
                                      onPressed: () {
                                        context.read<AudioProvider>().pauseMusic();
                                      },
                                      icon: const ImageView(
                                        path: AssetConstants.pause,
                                      ),
                                    )
                                  : IconButton(
                                      padding: EdgeInsets.zero,
                                      onPressed: () {
                                        if (context.read<AudioProvider>().restart) {
                                          context.read<AudioProvider>().playMusic();
                                        } else {
                                          context.read<AudioProvider>().restartMusic(soundUrl: soundUrl);
                                        }
                                      },
                                      icon: const ImageView(
                                        path: AssetConstants.play,
                                      ),
                                    ),
                            ),
                          ),
                          w(14),
                          IconButton(
                            onPressed: () {
                              context.read<AudioProvider>().backWard();
                            },
                            icon: const ImageView(
                              height: 30,
                              width: 30,
                              fit: BoxFit.cover,
                              path: AssetConstants.forward,
                            ),
                          ),
                        ],
                      ),
                      h(53),
                      ProgressBar(
                        timeLabelPadding: 16,
                        timeLabelTextStyle:
                            outfitStyle(color: textColor29, fontSize: 14, fontWeight: FontWeight.w500),
                        thumbColor: primaryColor,
                        progressBarColor: primaryColor,
                        baseBarColor: secondaryColor,
                        progress:
                            context.watch<AudioProvider>().currentPosition ?? const Duration(seconds: 0),
                        buffered: context.watch<AudioProvider>().player.bufferedPosition,
                        total: context.watch<AudioProvider>().finalPosition ?? const Duration(seconds: 0),
                        onSeek: (duration) {
                          context.read<AudioProvider>().player.seek(duration);
                          customPrint('User selected a new time: $duration');
                        },
                      ),
                      h(36),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
