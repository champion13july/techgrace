import '../../../../../../core/export/export.dart';

class RecordScreen extends StatefulWidget {
  const RecordScreen({super.key});

  @override
  State<RecordScreen> createState() => _RecordScreenState();
}

class _RecordScreenState extends State<RecordScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<RecordProvider>().initValue();
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        context.read<RecordProvider>().save();
        return true;
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              logoAppbar(
                context: context,
                onTapBack: () {
                  context.read<RecordProvider>().save();
                  Navigator.of(context).pop();
                },
              ),
              constHeight20(),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: paddingH,
                  children: [
                    h(4),
                    outfitText(
                        text: 'Start Record your voice Sample',
                        color: primaryColor,
                        fontSize: 20,
                        textAlign: TextAlign.center,
                        fontWeight: FontWeight.w600),
                    h(40),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: Center(
                              child: SizedBox(
                                height: 94,
                                child: Stack(
                                  children: [
                                    const ImageView(
                                      path: AssetConstants.miceFill,
                                      height: 94,
                                    ),
                                    Positioned(
                                      bottom: 14,
                                      left: 8,
                                      child: CircularCountDownTimer(
                                        controller: context.watch<RecordProvider>().countDownController,
                                        duration: 31,
                                        initialDuration: 1,
                                        width: 70,
                                        height: 70,
                                        isTimerTextShown: false,
                                        isReverse: false,
                                        fillColor: primaryColor,
                                        ringColor: secondaryColor,
                                        strokeCap: StrokeCap.round,
                                        autoStart: false,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: outfitText(
                                text: context.watch<RecordProvider>().secondRemaining.toString().padLeft(2, '0'),
                                fontSize: 28,
                                color: grey9,
                                fontWeight: FontWeight.w600,
                                textAlign: TextAlign.center),
                          ),
                        ],
                      ),
                    ),
                    h(23),
                    outfitText(
                        text: 'Read the content aloud below while recording a voice sample.',
                        color: primaryColor,
                        fontSize: 20,
                        textAlign: TextAlign.center,
                        fontWeight: FontWeight.w600),
                    h(14),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: const Color(0XFFF9EFFF),
                        boxShadow: const [
                          BoxShadow(offset: Offset(-4, 4), color: secondaryColor),
                          BoxShadow(offset: Offset(-4, -4), color: secondaryColor),
                        ],
                      ),
                      child: outfitText(
                          text: "Once upon a time, there was a king: who used to wear a single horned crown. "
                              "He had a lavish palace, three beautiful wives, and seven children; all well "
                              "qualified in their respective fields. The king was reaching the retirement age, "
                              "so he asked his elder son to lead his empire so that he could undergo seclusion. "
                              "\n\nNow, his Elder Son, Jonathan had set other plans for himself. So he turned "
                              "down his father's offer. Jonathan was a nature lover, and he wished to live in a "
                              "thatched house within the deepest parts of the jungle. The king was disheartened; "
                              "but he accepted Jonathan's plea. He asked Jonathan's immediate junior brother "
                              "Sharlie to handle the loads of the throne",
                          color: black,
                          fontSize: sizer(context, 0.02),
                          textAlign: TextAlign.center,
                          fontWeight: FontWeight.w400),
                    ),
                    constHeight20(),
                    (context.read<RecordProvider>().isLoadingConvert)
                        ? customLoader()
                        : AudioWaveforms(
                            enableGesture: true,
                            size: Size(MediaQuery.of(context).size.width / 1.1, 58),
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: grey200),
                            recorderController: context.watch<RecordProvider>().controller,
                            waveStyle: const WaveStyle(
                                waveCap: StrokeCap.round,
                                waveColor: primaryColor,
                                extendWaveform: true,
                                showMiddleLine: false,
                                showBottom: true,
                                showTop: true),
                          ),
                    constHeight20(),
                    // const Center(
                    //   child: ImageView(
                    //     path: AssetConstants.sp,
                    //   ),
                    // ),
                    // constHeight10()
                  ],
                ),
              ),
              // (context.watch<RecordProvider>().recordPath.isEmpty)
              //     ? Padding(
              //         padding: padding41,
              //         child: customElevatedButton(
              //           title: 'Start',
              //           onTap: () {
              //             context.read<RecordProvider>().start(context);
              //           },
              //         ),
              //       )
              //     : const SizedBox(),
              // (context.watch<RecordProvider>().secondRemaining == 0)
              //     ? Padding(
              //         padding: padding41,
              //         child: customElevatedButton(
              //           title: 'Save',
              //           onTap: () {
              //             if (context.read<RecordProvider>().secondRemaining == 0) {
              //               context.read<RecordProvider>().setLoader(true);
              //               context.read<RecordProvider>().saveWaveFile();
              //               if (context.read<RecordProvider>().wavePath != null) {
              //                 customPrint('wavePath ${context.read<RecordProvider>().recordPath}');
              //                 context
              //                     .read<RecordProvider>()
              //                     .uploadWave(wavPath: '${context.read<RecordProvider>().wavePath}');
              //               } else {
              //                 context.read<RecordProvider>().setLoader(false);
              //                 showToast(msg: "Record Again");
              //               }
              //             }
              //           },
              //         ),
              //       )
              //     : const SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}
