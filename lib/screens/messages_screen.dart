import 'package:flutter/material.dart';
import '../services/api_service.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  List<Map<String, dynamic>> _admins = [];
  List<Map<String, dynamic>> _messages = [];
  Map<String, dynamic>? _selectedAdmin;
  bool _showChat = false;
  bool _loadingAdmins = true;
  bool _loadingMessages = false;
  bool _sendingMessage = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _fetchAdmins();
    _searchController.addListener(() {
      setState(() => _searchQuery = _searchController.text.toLowerCase());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // ✅ GET /messages/ — fetch all admins available for messaging
  Future<void> _fetchAdmins() async {
    setState(() => _loadingAdmins = true);
    try {
      final dynamic response = await ApiService.get('messages');
      debugPrint('📋 Admins response: $response');

      List<dynamic> users = [];
      if (response is Map) {
        users = (response['users'] ?? response['data'] ?? []) as List;
      } else if (response is List) {
        users = response;
      }

      setState(() {
        _admins = users.map((u) => Map<String, dynamic>.from(u)).toList();
        _loadingAdmins = false;
      });
    } catch (e) {
      debugPrint('❌ Fetch admins error: $e');
      setState(() => _loadingAdmins = false);
    }
  }

  // ✅ GET /messages/:userId — fetch messages with selected admin
  Future<void> _fetchMessages(String userId) async {
    setState(() => _loadingMessages = true);
    try {
      final dynamic response = await ApiService.get('messages/$userId');
      debugPrint('💬 Messages response: $response');

      List<dynamic> msgs = [];
      if (response is Map) {
        msgs = (response['messages'] ?? response['data'] ?? []) as List;
      } else if (response is List) {
        msgs = response;
      }

      setState(() {
        _messages = msgs.map((m) => Map<String, dynamic>.from(m)).toList();
        _loadingMessages = false;
      });

      _scrollToBottom();
    } catch (e) {
      debugPrint('❌ Fetch messages error: $e');
      setState(() => _loadingMessages = false);
    }
  }

  // ✅ POST /messages/ — send a message
  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty || _selectedAdmin == null) return;

    final receiverId = (_selectedAdmin!['_id'] ?? _selectedAdmin!['id'] ?? '').toString();
    if (receiverId.isEmpty) return;

    setState(() => _sendingMessage = true);
    _messageController.clear();

    try {
    final dynamic response = await ApiService.postWithToken('messages', {
  'to': receiverId,
  'text': text,
});

      debugPrint('✅ Message sent: $response');

      // Add message locally for instant feedback
      final newMsg = response is Map
          ? (response['data'] ?? response)
          : {'text': text, 'createdAt': DateTime.now().toIso8601String()};

      if (newMsg is Map) {
        setState(() {
          _messages.add(Map<String, dynamic>.from(newMsg));
          _sendingMessage = false;
        });
      } else {
        setState(() => _sendingMessage = false);
      }

      _scrollToBottom();
    } catch (e) {
      debugPrint('❌ Send message error: $e');
      setState(() => _sendingMessage = false);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to send message'), backgroundColor: Colors.red),
      );
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // ✅ Helper: get first letter of name
  String _getInitial(Map<String, dynamic> user) {
    final name = (user['fullName'] ?? user['name'] ?? 'A').toString();
    return name.isNotEmpty ? name[0].toUpperCase() : 'A';
  }

  // ✅ Helper: check if a message was sent by me
  bool _isMe(Map<String, dynamic> message) {
    final sender = message['sender'];
    if (sender == null) return false;
    // sender is a populated object with _id
    final senderId = sender is Map
        ? (sender['_id'] ?? sender['id'] ?? '').toString()
        : sender.toString();
    return _isMySenderId(senderId);
  }

  String _myId = '';
  bool _isMySenderId(String id) => id == _myId;

  Future<void> _loadMyId() async {
    final userData = await ApiService.getUserData();
    if (userData != null && mounted) {
      setState(() => _myId = (userData['id'] ?? userData['_id'] ?? '').toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    // Load my ID once
    if (_myId.isEmpty) _loadMyId();

    // Filter admins by search
    final filteredAdmins = _admins.where((a) {
      final name = (a['fullName'] ?? a['name'] ?? '').toString().toLowerCase();
      return name.contains(_searchQuery);
    }).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;

        if (isMobile) {
          return _showChat
              ? _buildChatArea()
              : _buildAdminList(filteredAdmins, isMobile);
        } else {
          return Row(
            children: [
              SizedBox(width: 280, child: _buildAdminList(filteredAdmins, isMobile)),
              Expanded(child: _buildChatArea()),
            ],
          );
        }
      },
    );
  }

  // ─── Admin List ───────────────────────────────
  Widget _buildAdminList(List<Map<String, dynamic>> admins, bool isMobile) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Messages',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1A1035)),
                ),
                const SizedBox(height: 2),
                Text('Chat with admins & support', style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
                const SizedBox(height: 10),
                // Search
                Container(
                  height: 38,
                  decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(8)),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search by name...',
                      hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                      prefixIcon: Icon(Icons.search_rounded, size: 16, color: Colors.grey.shade500),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // List
          Expanded(
            child: _loadingAdmins
                ? const Center(child: CircularProgressIndicator(color: Color(0xFF3D1A6E)))
                : admins.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.people_outline, size: 40, color: Colors.grey.shade400),
                            const SizedBox(height: 8),
                            Text('No admins found', style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: _fetchAdmins,
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          itemCount: admins.length,
                          itemBuilder: (context, index) {
                            final admin = admins[index];
                            final adminId = (admin['_id'] ?? admin['id'] ?? '').toString();
                            final selectedId = (_selectedAdmin?['_id'] ?? _selectedAdmin?['id'] ?? '').toString();
                            final isSelected = adminId == selectedId;
                            final name = (admin['fullName'] ?? admin['name'] ?? 'Admin').toString();
                            final initial = _getInitial(admin);

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedAdmin = admin;
                                  if (isMobile) _showChat = true;
                                });
                                _fetchMessages(adminId);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                decoration: BoxDecoration(
                                  color: isSelected ? const Color(0xFFF0E6FF) : Colors.transparent,
                                  border: isSelected
                                      ? const Border(left: BorderSide(color: Color(0xFF3D1A6E), width: 3))
                                      : null,
                                ),
                                child: Row(
                                  children: [
                                    // Avatar
                                    Container(
                                      width: 38,
                                      height: 38,
                                      decoration: BoxDecoration(
                                        color: isSelected ? const Color(0xFF3D1A6E) : Colors.grey.shade200,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: Text(
                                          initial,
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color: isSelected ? Colors.white : Colors.grey.shade700,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            name,
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                              color: isSelected ? const Color(0xFF3D1A6E) : const Color(0xFF1A1035),
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            admin['email']?.toString() ?? 'Admin',
                                            style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Admin badge
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFEDE7F6),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: const Text(
                                        'Admin',
                                        style: TextStyle(fontSize: 9, color: Color(0xFF3D1A6E), fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }

  // ─── Chat Area ────────────────────────────────
  Widget _buildChatArea() {
    final isMobile = MediaQuery.of(context).size.width < 600;

    if (_selectedAdmin == null) {
      return Container(
        color: const Color(0xFFF5F5F5),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.chat_bubble_outline_rounded, size: 48, color: Colors.grey.shade400),
              const SizedBox(height: 12),
              Text('Select an admin to start chatting', style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
            ],
          ),
        ),
      );
    }

    final adminName = (_selectedAdmin!['fullName'] ?? _selectedAdmin!['name'] ?? 'Admin').toString();
    final initial = _getInitial(_selectedAdmin!);

    return Column(
      children: [
        // Chat Header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
          ),
          child: Row(
            children: [
              // Back button on mobile
              if (isMobile)
                GestureDetector(
                  onTap: () => setState(() => _showChat = false),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Icon(Icons.arrow_back_rounded, color: Colors.grey.shade700, size: 20),
                  ),
                ),
              // Avatar
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(color: Color(0xFF3D1A6E), shape: BoxShape.circle),
                child: Center(
                  child: Text(initial, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(adminName, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1A1035))),
                    const SizedBox(height: 1),
                    Text(
                      _selectedAdmin!['email']?.toString() ?? 'Admin',
                      style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                    ),
                  ],
                ),
              ),
              // Refresh button
              IconButton(
                onPressed: () {
                  final adminId = (_selectedAdmin!['_id'] ?? _selectedAdmin!['id'] ?? '').toString();
                  _fetchMessages(adminId);
                },
                icon: Icon(Icons.refresh_rounded, color: Colors.grey.shade600, size: 18),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        ),

        // Messages
        Expanded(
          child: _loadingMessages
              ? const Center(child: CircularProgressIndicator(color: Color(0xFF3D1A6E)))
              : _messages.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.chat_bubble_outline_rounded, size: 40, color: Colors.grey.shade300),
                          const SizedBox(height: 8),
                          Text('No messages yet.\nSay hello! 👋', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade400, fontSize: 13)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.all(12),
                      itemCount: _messages.length,
                      itemBuilder: (context, index) {
                        final message = _messages[index];
                        final isMe = _isMe(message);
                        final text = (message['text'] ?? '').toString();
                        final time = _formatTime(message['createdAt']?.toString() ?? '');

                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              // Admin avatar
                              if (!isMe) ...[
                                Container(
                                  width: 28, height: 28,
                                  decoration: const BoxDecoration(color: Color(0xFF3D1A6E), shape: BoxShape.circle),
                                  child: Center(child: Text(initial, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white))),
                                ),
                                const SizedBox(width: 6),
                              ],

                              // Bubble
                              Flexible(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: isMe ? const Color(0xFF3D1A6E) : Colors.white,
                                    borderRadius: BorderRadius.only(
                                      topLeft: const Radius.circular(12),
                                      topRight: const Radius.circular(12),
                                      bottomLeft: Radius.circular(isMe ? 12 : 0),
                                      bottomRight: Radius.circular(isMe ? 0 : 12),
                                    ),
                                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 4)],
                                  ),
                                  child: Column(
                                    crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                                    children: [
                                      Text(text, style: TextStyle(fontSize: 13, color: isMe ? Colors.white : const Color(0xFF1A1035))),
                                      const SizedBox(height: 3),
                                      Text(time, style: TextStyle(fontSize: 9, color: isMe ? Colors.white60 : Colors.grey.shade400)),
                                    ],
                                  ),
                                ),
                              ),

                              // My avatar
                              if (isMe) ...[
                                const SizedBox(width: 6),
                                Container(
                                  width: 28, height: 28,
                                  decoration: BoxDecoration(color: Colors.grey.shade200, shape: BoxShape.circle),
                                  child: Center(child: Text(_myId.isNotEmpty ? 'Me' : 'S', style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Color(0xFF3D1A6E)))),
                                ),
                              ],
                            ],
                          ),
                        );
                      },
                    ),
        ),

        // Message Input
        Container(
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Colors.grey.shade200)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  constraints: const BoxConstraints(minHeight: 40, maxHeight: 100),
                  decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(20)),
                  child: TextField(
                    controller: _messageController,
                    maxLines: null,
                    style: const TextStyle(fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: _sendingMessage ? null : _sendMessage,
                child: Container(
                  width: 38, height: 38,
                  decoration: BoxDecoration(
                    color: _sendingMessage ? Colors.grey.shade400 : const Color(0xFF3D1A6E),
                    shape: BoxShape.circle,
                  ),
                  child: _sendingMessage
                      ? const Padding(
                          padding: EdgeInsets.all(10),
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                        )
                      : const Icon(Icons.send_rounded, color: Colors.white, size: 16),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatTime(String isoString) {
    if (isoString.isEmpty) return '';
    final dt = DateTime.tryParse(isoString);
    if (dt == null) return '';
    final local = dt.toLocal();
    final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
    final minute = local.minute.toString().padLeft(2, '0');
    final period = local.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }
}