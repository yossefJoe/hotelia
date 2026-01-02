import 'dart:math';
import 'package:hotelia/core/global_imports.dart';
import 'package:hotelia/core/resources/assets_manager.dart';
import 'package:hotelia/features/auth/data/models/user_model.dart';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server/gmail.dart';

class OtpService {
  static String generateOtp({int length = 6}) {
    final rand = Random();
    String otp = "";
    for (int i = 0; i < length; i++) {
      otp += rand.nextInt(10).toString();
    }
    return otp;
  }

  static Future<void> sendEmail(UserModel user) async {
    String username = 'yossefmahmod10@gmail.com'; // Your Gmail Username
    String password = 'cdwu dktu fuot ywdu'; // App Password لو 2FA مفعل

    final smtpServer = gmail(username, password);
    String otp = generateOtp();
    final message =
        Message()
          ..from = Address(username, 'Hotelia')
          ..recipients.add(user.email)
          ..subject = 'OTP Verification'
          ..html =
              "<h1>Your OTP is: ${otp}</h1>"
              "<img src='cid:${AppImages.splash}'>"; // هنا بنستدعي الصورة

    try {
      final sendReport = await send(message, smtpServer);
      print('Email sent: ' + sendReport.toString());
      Apptoast.showSuccess("Email sent");
      print("otp sent: $otp");
      AppNavaigation.pushToPageWithParams(AppRoutes.verifyEmail, {
        "user": user,
        "otp": otp,
      });
    } on MailerException catch (e) {
      print('Email not sent. $e');
    }
  }
}
