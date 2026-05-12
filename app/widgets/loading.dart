import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';

showLoading() {
  BotToast.showCustomLoading(toastBuilder: (close) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      width: 100,
      height: 100,
      alignment: Alignment.center,
      child: CircularProgressIndicator(),
    );
  });
}

stopLoading() {
  BotToast.closeAllLoading();
}