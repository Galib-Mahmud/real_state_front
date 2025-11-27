import 'package:get/get.dart';
import 'package:realstate/features/message/controllers/chat_controller.dart';

class ChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(fenix: true, () => ChatController());
  }
}
