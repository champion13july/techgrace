import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/session_state.dart';
import 'package:just_audio/just_audio.dart';
import 'package:jv_scan_new/core/model/get_report_model.dart';
import 'package:jv_scan_new/core/model/wave_upload_model.dart';
import 'package:mime/mime.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../../../core/export/vm_export.dart';

class RecordProvider extends ChangeNotifier {
  int secondRemaining = 29;
  Timer? timer;
  String recordPath = "";
  PlayerController playerController = PlayerController();
  CountDownController countDownController = CountDownController();
  AudioPlayer player = AudioPlayer();
  bool isLoadingConvert = false;

  Future<void> startTimer(context) async {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondRemaining != 0) {
        secondRemaining--;
        notifyListeners();
      } else if (secondRemaining == 0) {
        controller.pause();
        timer.cancel();
        saveWaveFile();
        notifyListeners();
      }
    });
    notifyListeners();
  }

  setConvert(bool value) {
    isLoadingConvert = value;
    notifyListeners();
  }

  RecorderController controller = RecorderController();

  Future<void> convertWebmToWav({required String webmPath, required String wavPath}) async {
    // Path to your webm file
    // final String webmPath = "/path/to/your/file.webm";
    //
    // // Desired output path for the wav file (replace with your preferred name)
    // final String wavPath = "/path/to/output.wav";

    // FFmpeg command for conversion
    final String command = "-i $webmPath -vn -acodec pcm_s16le $wavPath";

    final session = await FFmpegKit.execute(command);

    if ((await session.getState()) == SessionState.completed) {
      customPrint("Conversion successful!");
    } else {
      customPrint("Conversion failed with message: ${session.toString()}");
    }
  }

  Future<void> start() async {
    try {
      countDownController.start();
      controller.reset();
      startTimer(navigatorKey.currentState!.context);
      notifyListeners();
      recordPath = (await getApplicationDocumentsDirectory()).path;
      String path = '$recordPath/${DateTime.now().microsecondsSinceEpoch}.${Platform.isIOS ? "m4a" : "wav"}';
      // String path = '$recordPath/${DateTime.now().microsecondsSinceEpoch}.webm';
      customPrint(path);
      await controller.record(path: path, sampleRate: 44100);
      notifyListeners();
    } catch (e) {
      customPrint("Error start: $e");
    }
    notifyListeners();
  }

  String? wavePath;

  Future<void> saveWaveFile() async {
    wavePath = await controller.stop();
    customPrint('${wavePath}');
    customPrint('wavePath===========>${wavePath}');

    String pathN = '$recordPath/${DateTime.now().microsecondsSinceEpoch}.wav';
    setConvert(true);
    try {
      await convertWebmToWav(webmPath: wavePath ?? "", wavPath: pathN);
    } catch (e) {
      customPrint(e.toString());
      setConvert(false);
    }
    setConvert(false);
    setLoader(true);
    if (wavePath != null) {
      customPrint('wavePath $wavePath');
      customPrint('wavePath2 $pathN');
      customPrint('wavePath2 ${lookupMimeType(pathN)}');
      // uploadWave(wavPath: '${wavePath}');
      uploadWave(wavPath: pathN);
    } else {
      setLoader(false);
      showToast(msg: "Record Again");
    }
    notifyListeners();
  }

  void save() async {
    controller.stop();
    countDownController.reset();
    playerController.dispose();
    player.dispose();
    timer?.cancel();
    controller.stop();
    secondRemaining = 0;
    notifyListeners();
  }

  void initValue() {
    secondRemaining = 30;
    recordPath = "";
    wavePath = "";
    controller = RecorderController();
    playerController = PlayerController();
    player = AudioPlayer();
    notifyListeners();
    start();
    notifyListeners();
  }

  bool loader = false;
  WaveUploadModel? waveUploadModel;

  setLoader(value) {
    loader = value;
    notifyListeners();
  }

  Future<void> uploadWave({required String wavPath}) async {
    setLoader(true);
    customPrint("upload Wave $wavePath");
    await ApiHelper.apiHelper.uploadWave(wavPath: wavPath).then(
      (value) {
        waveUploadModel = value;
        notifyListeners();
        customPrint("waveUploadModel?.message ${waveUploadModel?.message}");
        customPrint("${waveUploadModel?.status}");
        customPrint("${waveUploadModel?.data}");
        if (waveUploadModel?.status == "success") {
          save();
          Navigator.of(navigatorKey.currentState!.context)
              .pushReplacementNamed(AppRoutes.saveScreen, arguments: '${waveUploadModel?.data?.reportId}');
          getReport(fileId: '${waveUploadModel?.data?.reportId}');
          setLoader(false);
        } else {
          setLoader(false);
          snackBar(context: navigatorKey.currentState!.context, message: "${waveUploadModel?.message}");
        }
      },
    );
  }

  Future<void> getReport({required String fileId}) async {
    customPrint("Get Report Api");
    GetReportModel getReportModel = await ApiHelper.apiHelper.getReportStatus(fileId: fileId);
    notifyListeners();
    customPrint("Get Response");
    if (getReportModel.status == 'success') {
      if (getReportModel.data?.status == 'success') {
        await ApiHelper.apiHelper.getReportUrl(data: {
          "reportId": fileId,
          "pdfReport": getReportModel.data?.pdfReportStatus == "success" ? true : false,
          "audioReport": getReportModel.data?.audioReportStatus == "success" ? true : false
        }).then(
          (value) {
            Navigator.of(navigatorKey.currentState!.context).pushNamed(AppRoutes.reportScreen, arguments: {
              "pdf_url": '${value?.data['data']['pdfUrl'] ?? ''}',
              "audio_url": '${value?.data['data']['audioUrl'] ?? ''}'
            });
            customPrint("Get Response Success");
          },
        );
      }
      // else if (getReportModel.data?.pdfReportStatus == 'success') {
      //   await ApiHelper.apiHelper
      //       .getReportUrl(data: {"reportId": fileId, "pdfReport": true, "audioReport": false}).then(
      //     (value) {
      //       Navigator.of(navigatorKey.currentState!.context).pushNamed(AppRoutes.reportScreen,
      //           arguments: {"pdf_url": '${value?.data['data']['pdfUrl'] ?? ''}', "audio_url": ''});
      //       customPrint("Get Response Success");
      //     },
      //   );
      // } else if (getReportModel.data?.audioReportStatus == 'success') {
      //   await ApiHelper.apiHelper
      //       .getReportUrl(data: {"reportId": fileId, "pdfReport": false, "audioReport": true}).then(
      //     (value) {
      //       Navigator.of(navigatorKey.currentState!.context).pushNamed(AppRoutes.reportScreen,
      //           arguments: {"pdf_url": '', "audio_url": '${value?.data['data']['audioUrl'] ?? ''}'});
      //       customPrint("Get Response Success");
      //     },
      //   );
      // }
      else {
        customPrint("Else : ${getReportModel.status}");
        await Future.delayed(
          const Duration(seconds: 1),
          () async {
            await getReport(fileId: fileId);
          },
        );
      }
      customPrint("Get Response====>> ${getReportModel.data}");
    } else {
      customPrint("Else : ${getReportModel.status}");
      await Future.delayed(
        const Duration(seconds: 1),
        () async {
          await getReport(fileId: fileId);
        },
      );
    }
  }

  Future<void> playMusic() async {
    try {
      customPrint(recordPath);
      final path = await controller.stop();
      await player.setUrl("$path");
      player.play();
    } catch (e) {
      customPrint("Error music: $e");
    }
    notifyListeners();
  }
}
