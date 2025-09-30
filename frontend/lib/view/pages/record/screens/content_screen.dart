import '../../../../core/export/export.dart';

class ContentScreen extends StatefulWidget {
  const ContentScreen({super.key});

  @override
  State<ContentScreen> createState() => _ContentScreenState();
}

class _ContentScreenState extends State<ContentScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            logoAppbar(
              context: context,
            ),
            constHeight10(),
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                children: [
                  h(44),
                  const Center(
                    child: ImageView(
                      height: 110,
                      fit: BoxFit.cover,
                      path: AssetConstants.miceFill,
                    ),
                  ),
                  h(44),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 27),
                    child: outfitText(
                        text:
                            'Read the content aloud below while recording a voice sample. Press Start to begin recording',
                        color: primaryColor,
                        fontSize: 20,
                        textAlign: TextAlign.center,
                        fontWeight: FontWeight.w600),
                  ),
                  h(22),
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
                  constHeight20()
                ],
              ),
            ),
            Padding(
              padding: padding41,
              child: customElevatedButton(
                title: 'Start',
                onTap: () {
                  Navigator.of(context).pushNamed(AppRoutes.recordScreen);
                },
              ),
            ),
            h(36),
          ],
        ),
      ),
    );
  }
}
