import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:flutter/material.dart';
import '../utils/constants.dart';

class SocketService with ChangeNotifier {
  late IO.Socket socket;
  bool _isConnected = false;
  List<Map<String, dynamic>> _messages = [];
  
  bool get isConnected => _isConnected;
  List<Map<String, dynamic>> get messages => _messages;

  void connect(String userId) {
    socket = IO.io(AppConstants.socketUrl, <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': true,
      'forceNew': true,
    });

    socket.on('connect', (_) {
      print('✅ Connected to socket server');
      _isConnected = true;
      socket.emit('join', userId);
      notifyListeners();
    });

    socket.on('receive_message', (data) {
      print('📩 New message: $data');
      _messages.insert(0, data);
      notifyListeners();
    });

    socket.on('connect_error', (error) {
      print('❌ Socket connection error: $error');
      _isConnected = false;
      notifyListeners();
    });

    socket.on('disconnect', (_) {
      print('❌ Disconnected from socket server');
      _isConnected = false;
      notifyListeners();
    });
  }

  void sendMessage({
    required String senderId,
    required String receiverId,
    required String text,
  }) {
    final messageData = {
      'senderId': senderId,
      'receiverId': receiverId,
      'text': text,
      '_id': DateTime.now().millisecondsSinceEpoch.toString(),
      'createdAt': DateTime.now().toIso8601String(),
    };
    
    socket.emit('send_message', messageData);
    _messages.insert(0, messageData);
    notifyListeners();
  }

  void clearMessages() {
    _messages.clear();
    notifyListeners();
  }

  void disconnect() {
    socket.disconnect();
    _isConnected = false;
    _messages.clear();
    notifyListeners();
  }
}