class AppEndPoints {
  static const String login = "/login";
  static const String register = "/sign-up";
  static const String logout = "/logout";
  static const String profile = "/user-profile";
  static const String updateProfile = "/update-profile";
  static const String deleteAccount = "/delete-account";
  static const String getContactInfo = "/contact-info";
  static const String contactUs = "/contact-us";
  static const String getOrders = "/orders";
  static const String makeOrder = "/orders";
  static const String updateOrder = "/orders/{id}";
  static const String deleteOrder = "/orders/{id}";
  static const String cancelOrder = "/orders/change-status/{id}";
  static const String getOrderDetails = "/orders/{id}";
  static const String terms = "/terms";
  static const String privacyPolicy = "/policy";
  static const String getNotifications = "/notifications";
  static const String markAllNotificationsAsRead = "/notifications/is-read";
  static const String markOneNotificationsAsRead =
      "/notifications/one-is-read/{id}";
}
