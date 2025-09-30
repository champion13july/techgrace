// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jv_scan_new/core/constants/constants.dart';
import 'package:jv_scan_new/core/constants/snack_bar.dart';
import 'package:jv_scan_new/core/constants/toast_msg.dart';
import 'package:jv_scan_new/core/model/get_ticket_model.dart';
import 'package:jv_scan_new/core/services/api_helper.dart';

class TicketProvider extends ChangeNotifier {
  File? file;

  Future<void> getImage() async {
    ImagePicker picker = ImagePicker();
    XFile? xFile = await picker.pickImage(source: ImageSource.gallery);
    if (xFile != null) {
      file = File(xFile.path);
    }
    notifyListeners();
  }

  void onTapClose() {
    file = File("");
    notifyListeners();
  }

  bool loader = false;

  setLoader(value) {
    loader = value;
    notifyListeners();
  }

  GetTicketModel? getTicketModel;

  Future<void> createTicket({required String subject, required String issue, required File fileImage}) async {
    setLoader(true);
    notifyListeners();
    try {
      var response =
          await ApiHelper.apiHelper.createTicket(subject: subject, fileImage: fileImage, issue: issue);
      if (response!.statusMessage == "Created") {
        getTicketModel = GetTicketModel.fromJson(response.data);
        getAllTickets();
        Navigator.of(navigatorKey.currentState!.context).pop();
        setLoader(false);
        notifyListeners();
      } else {
        setLoader(false);
        snackBar(context: navigatorKey.currentState!.context, message: "${response.statusMessage}");
        notifyListeners();
      }
    } catch (e) {
      setLoader(false);
      showToast(msg: e.toString());
    }
  }

  List<GetTicketModel> getAllTicketList = [];

  Future<void> getAllTickets() async {
    setLoader(true);
    getAllTicketList = await ApiHelper.apiHelper.getTicket();
    setLoader(false);
    notifyListeners();
  }
}
