import '../../models/home_alert.dart';
import 'alert_resolver.dart';

class HomeAlertUI {
  final HomeAlert alert;
  final icon;
  final color;
  final String actionText;
  final Function onAction;

  HomeAlertUI({
    required this.alert,
    required this.icon,
    required this.color,
    required this.actionText,
    required this.onAction,
  });

  static HomeAlertUI from(HomeAlert alert) {
    return HomeAlertUI(
      alert: alert,
      icon: AlertResolver.icon(alert.type),
      color: AlertResolver.color(alert.type),
      actionText: AlertResolver.actionText(alert.type),
      onAction: AlertResolver.onAction(alert.type, alert.meta),
    );
  }
}
