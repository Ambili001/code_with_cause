// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

//import 'dart:nativewrappers/_internal/vm/lib/ffi_allocation_patch.dart';
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'dart:convert';
import 'dart:async';
import 'package:code_with_cause/app_state.dart';

class ChatInterface extends StatefulWidget {
  const ChatInterface({
    super.key,
    this.width,
    this.height,
    required this.title,
  });

  final double? width;
  final double? height;
  final String title;

  @override
  State<ChatInterface> createState() => _ChatInterfaceWidgetState();
}

class _ChatInterfaceWidgetState extends State<ChatInterface> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool _isLoading = false;

  String _currentStreamingMessage = '';
  bool _isStreaming = false;

  static const String _apiUrl =
      'https://tryzens-ai.app.n8n.cloud/webhook/1ec4d8e5-69d3-490f-b0b6-67f054d76674/chat';

  void _addMessageToAppState(String message, bool isUser) {
    final newMessage = ChatMessageStruct(
      message: message,
      isUser: isUser,
      timestamp: DateTime.now().millisecondsSinceEpoch,
    );
    setState(() {
      FFAppState().chatMessages = [
        ...FFAppState().chatMessages,
        newMessage,
      ];
    });
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Send button clicked!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
    final userMessage = _messageController.text.trim();
    _messageController.clear();

    _addMessageToAppState(userMessage, true);

    setState(() {
      _isLoading = true;
      _isStreaming = true;
      _currentStreamingMessage = '';
    });

    _addMessageToAppState('', false);

    _callChatbot(userMessage);
  }

  void _updateLastMessage(String message) {
    if (FFAppState().chatMessages.isEmpty) return;

    setState(() {
      final messages = List<ChatMessageStruct>.from(FFAppState().chatMessages);
      final lastIndex = messages.length - 1;

      // Update the last message
      messages[lastIndex] = ChatMessageStruct(
        message: message,
        isUser: messages[lastIndex].isUser,
        timestamp: messages[lastIndex].timestamp,
      );

      FFAppState().chatMessages = messages;
    });
  }

  // Add bot response (simulated)
  Future<void> _callChatbot(String message) async {
    try {
      final request = http.Request('POST', Uri.parse(_apiUrl));
      request.headers['Content-Type'] = 'application/json';
      request.headers['Accept'] = 'text/event-stream'; // For SSE

      request.body = jsonEncode({
        'userId': FFAppState().userId ?? 'anonymous',
        'email': FFAppState().email ?? '',
        'chatInput': message,
        'sessionId': "test-session-123",
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      });
      debugPrint(request.body);
      // Direct HTTP call instead of using FlutterFlow API
      final streamedResponse = await request.send();
      if (streamedResponse.statusCode == 200) {
        // Handle streaming response
        await _handleStreamingResponse(streamedResponse);
      } else {
        _updateLastMessage(
            'Sorry, I encountered an error (${streamedResponse.statusCode})');
      }
    } catch (e, stackTrace) {
      debugPrint('Error calling chatbot: $e');
      debugPrint('Stack trace: $stackTrace');
      _addMessageToAppState(
        'Sorry, I couldn\'t connect to the server.',
        false,
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();

    super.dispose();
  }

  Future<void> _handleStreamingResponse(http.StreamedResponse response) async {
    final stream = response.stream.transform(const Utf8Decoder());

    await for (String chunk in stream) {
      if (!_isStreaming) break; // Stop if user navigated away

      // Parse the chunk
      final lines = chunk.split('\n');

      for (String line in lines) {
        if (line.trim().isEmpty) continue;

        try {
          // Handle Server-Sent Events format

          // Parse JSON chunk
          final jsonData = jsonDecode(line);
          // ✅ Check for different JSON structures from n8n
          String? textChunk;

          // Structure 1: {"type":"item", "content":"text here"}
          if (jsonData['type'] == 'item' && jsonData['content'] != null) {
            textChunk = jsonData['content'] as String;
          }
          // Structure 2: {"type":"begin"} or {"type":"end"}
          else if (jsonData['type'] == 'begin') {
            debugPrint('✅ Stream begin');
            continue;
          } else if (jsonData['type'] == 'end') {
            debugPrint('✅ Stream end');
            break;
          }
          // Structure 3: {"text":"..."} or {"message":"..."}
          else if (jsonData['text'] != null) {
            textChunk = jsonData['text'] as String;
          } else if (jsonData['message'] != null) {
            textChunk = jsonData['message'] as String;
          } else if (jsonData['content'] != null) {
            textChunk = jsonData['content'] as String;
          }
          // Append to current message
          if (textChunk != null && textChunk.isNotEmpty) {
            _currentStreamingMessage += textChunk;
            _updateLastMessage(_currentStreamingMessage);
          }
        } catch (e) {
          debugPrint('Error parsing chunk: $e');
          // If not JSON, treat as plain text
          _currentStreamingMessage += line;
          _updateLastMessage(_currentStreamingMessage);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          _buildHeader(context),
          Expanded(
            child: FFAppState().chatMessages.isEmpty
                ? _buildEmptyState()
                : _buildMessageList(),
          ),
          if (_isLoading)
            Container(
              height: 30,
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _isStreaming ? 'Typing...' : 'Thinking...',
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
            ),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.chat_bubble_outline, size: 48, color: Colors.grey[400]),
          const SizedBox(height: 12),
          Text('Start a conversation!',
              style: FlutterFlowTheme.of(context).bodyLarge),
          const SizedBox(height: 6),
          Text(
            'Ask me about CSR activities',
            style: FlutterFlowTheme.of(context).bodySmall.override(
                  fontFamily: 'Readex Pro',
                  color: Colors.grey,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            // Chat Icon
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.chat_bubble,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),

            // Title and Subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'AI Assistant',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Ask me about CSR activities',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            // Close Button
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                },
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageList() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(8),
      itemCount: FFAppState().chatMessages.length,
      itemBuilder: (context, index) {
        final message = FFAppState().chatMessages[index];
        return _buildMessageBubble(message, index);
      },
    );
  }

  Widget _buildMessageBubble(ChatMessageStruct message, int index) {
    final isUser = message.isUser;
    final messageText = message.message;
    final isCurrentlyStreaming = _isStreaming &&
        index == FFAppState().chatMessages.length - 1 &&
        !isUser;

    return Padding(
      padding: EdgeInsets.only(
        bottom: 8,
        left: isUser ? 60 : 8,
        right: isUser ? 8 : 60,
      ),
      child: Align(
        alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.75,
            maxHeight: MediaQuery.of(context).size.height * 0.6,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: isUser ? FlutterFlowTheme.of(context).primary : Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SelectableText(
                  messageText.isEmpty && isCurrentlyStreaming
                      ? '●●●'
                      : messageText + (isCurrentlyStreaming ? ' |' : ''),
                  style: TextStyle(
                    color: isUser ? Colors.white : Colors.black87,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                if (messageText.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    _formatTimestamp(message.timestamp),
                    style: TextStyle(
                      fontSize: 10,
                      color: isUser ? Colors.white70 : Colors.grey[600],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      constraints: BoxConstraints(maxHeight: 120),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        boxShadow: [
          BoxShadow(
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 100),
                child: TextField(
                  controller: _messageController,
                  enabled: !_isLoading,
                  decoration: InputDecoration(
                    hintText: 'Type your message...',
                    hintStyle: TextStyle(color: Colors.grey[500], fontSize: 14),
                    filled: true,
                    fillColor: FlutterFlowTheme.of(context).primaryBackground,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    isDense: true,
                  ),
                  onSubmitted: (_) => _sendMessage(),
                  maxLines: 4,
                  minLines: 1,
                  textCapitalization: TextCapitalization.sentences,
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _isLoading
                    ? Colors.grey
                    : FlutterFlowTheme.of(context).primary,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.send, color: Colors.white, size: 18),
                onPressed: _isLoading ? null : _sendMessage,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTimestamp(int? timestamp) {
    if (timestamp == null) return '';

    try {
      final dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
      final now = DateTime.now();

      if (dateTime.day == now.day &&
          dateTime.month == now.month &&
          dateTime.year == now.year) {
        final hour = dateTime.hour.toString().padLeft(2, '0');
        final minute = dateTime.minute.toString().padLeft(2, '0');
        return '$hour:$minute';
      }

      return '${dateTime.day}/${dateTime.month}';
    } catch (e) {
      return '';
    }
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Container(
  //     decoration: BoxDecoration(
  //       color: Colors.transparent,
  //     ),
  //     child: Container(
  //       width: double.infinity,
  //       height: 600,
  //       decoration: BoxDecoration(
  //         color: FlutterFlowTheme.of(context).secondaryBackground,
  //         boxShadow: [
  //           BoxShadow(
  //             blurRadius: 8,
  //             color: Color(0x33000000),
  //             offset: Offset(
  //               0,
  //               2,
  //             ),
  //             spreadRadius: 0,
  //           )
  //         ],
  //         borderRadius: BorderRadius.circular(16),
  //       ),
  //       child: Padding(
  //         padding: EdgeInsets.all(16),
  //         child: SingleChildScrollView(
  //           primary: false,
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               Container(
  //                 width: double.infinity,
  //                 height: 60,
  //                 decoration: BoxDecoration(
  //                   color: FlutterFlowTheme.of(context).primary,
  //                   borderRadius: BorderRadius.only(
  //                     bottomLeft: Radius.circular(0),
  //                     bottomRight: Radius.circular(0),
  //                     topLeft: Radius.circular(16),
  //                     topRight: Radius.circular(16),
  //                   ),
  //                 ),
  //                 child: Padding(
  //                   padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16, 16),
  //                   child: Row(
  //                     mainAxisSize: MainAxisSize.max,
  //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                     children: [
  //                       Text(
  //                         'Chat Assistant',
  //                         style:
  //                             FlutterFlowTheme.of(context).titleMedium.override(
  //                                   font: GoogleFonts.interTight(
  //                                     fontWeight: FlutterFlowTheme.of(context)
  //                                         .titleMedium
  //                                         .fontWeight,
  //                                     fontStyle: FlutterFlowTheme.of(context)
  //                                         .titleMedium
  //                                         .fontStyle,
  //                                   ),
  //                                   color: FlutterFlowTheme.of(context).info,
  //                                   letterSpacing: 0.0,
  //                                   fontWeight: FlutterFlowTheme.of(context)
  //                                       .titleMedium
  //                                       .fontWeight,
  //                                   fontStyle: FlutterFlowTheme.of(context)
  //                                       .titleMedium
  //                                       .fontStyle,
  //                                 ),
  //                       ),
  //                       IconButton(
  //                         icon: Icon(
  //                           Icons.close,
  //                           color: FlutterFlowTheme.of(context).info,
  //                           size: 20,
  //                         ),
  //                         onPressed: () => Navigator.of(context).pop(),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //               Container(
  //                 width: double.infinity,
  //                 height: 480,
  //                 decoration: BoxDecoration(
  //                   color: FlutterFlowTheme.of(context).secondaryBackground,
  //                 ),
  //                 child: Padding(
  //                   padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16, 16),
  //                   child: Column(
  //                     mainAxisSize: MainAxisSize.min,
  //                     children: [
  //                       Builder(
  //                         builder: (context) {
  //                           final chatItems =
  //                               FFAppState().chatMessages.toList();
  //                           return ListView.builder(
  //                             padding: const EdgeInsets.symmetric(
  //                               horizontal: 8,
  //                               vertical: 16,
  //                             ),
  //                             shrinkWrap: true,
  //                             scrollDirection: Axis.vertical,
  //                             itemCount: chatItems.length,
  //                             itemBuilder: (context, chatItemsIndex) {
  //                               final chatItemsItem = chatItems[chatItemsIndex];
  //                               final isUser = chatItemsItem.isUser;
  //                               return Align(
  //                                 alignment: isUser
  //                                     ? Alignment.centerRight
  //                                     : Alignment.centerLeft,
  //                                 child: Container(
  //                                   margin: EdgeInsets.only(
  //                                     bottom: 12,
  //                                     left: isUser ? 60 : 0,
  //                                     right: isUser ? 0 : 60,
  //                                   ),
  //                                   padding: const EdgeInsets.all(12),
  //                                   decoration: BoxDecoration(
  //                                     color: isUser
  //                                         ? const Color(0xFF6C63FF)
  //                                         : const Color(0xFFF0F0F0),
  //                                     borderRadius: BorderRadius.circular(16),
  //                                   ),
  //                                   child: Text(
  //                                     chatItemsItem.message,
  //                                     style: TextStyle(
  //                                       color: isUser
  //                                           ? Colors.white
  //                                           : Colors.black87,
  //                                       fontSize: 14,
  //                                     ),
  //                                   ),
  //                                 ),
  //                               );
  //                             },
  //                           );
  //                         },
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //               Container(
  //                 width: double.infinity,
  //                 height: 60,
  //                 decoration: BoxDecoration(
  //                   color: FlutterFlowTheme.of(context).secondaryBackground,
  //                   borderRadius: BorderRadius.only(
  //                     bottomLeft: Radius.circular(16),
  //                     bottomRight: Radius.circular(16),
  //                     topLeft: Radius.circular(0),
  //                     topRight: Radius.circular(0),
  //                   ),
  //                   border: Border.all(
  //                     color: FlutterFlowTheme.of(context).alternate,
  //                     width: 1,
  //                   ),
  //                 ),
  //                 child: Padding(
  //                   padding: EdgeInsetsDirectional.fromSTEB(12, 12, 12, 12),
  //                   child: Row(
  //                     mainAxisSize: MainAxisSize.max,
  //                     children: [
  //                       Expanded(
  //                         child: TextFormField(
  //                           controller: _messageController,
  //                           autofocus: false,
  //                           textInputAction: TextInputAction.done,
  //                           obscureText: false,
  //                           decoration: InputDecoration(
  //                             hintText: 'Type your message...',
  //                             hintStyle: FlutterFlowTheme.of(context)
  //                                 .bodyMedium
  //                                 .override(
  //                                   font: GoogleFonts.inter(
  //                                     fontWeight: FlutterFlowTheme.of(context)
  //                                         .bodyMedium
  //                                         .fontWeight,
  //                                     fontStyle: FlutterFlowTheme.of(context)
  //                                         .bodyMedium
  //                                         .fontStyle,
  //                                   ),
  //                                   letterSpacing: 0.0,
  //                                   fontWeight: FlutterFlowTheme.of(context)
  //                                       .bodyMedium
  //                                       .fontWeight,
  //                                   fontStyle: FlutterFlowTheme.of(context)
  //                                       .bodyMedium
  //                                       .fontStyle,
  //                                 ),
  //                             enabledBorder: OutlineInputBorder(
  //                               borderSide: BorderSide(
  //                                 color: FlutterFlowTheme.of(context).alternate,
  //                                 width: 1,
  //                               ),
  //                               borderRadius: BorderRadius.circular(24),
  //                             ),
  //                             focusedBorder: OutlineInputBorder(
  //                               borderSide: BorderSide(
  //                                 color: Color(0x00000000),
  //                                 width: 1,
  //                               ),
  //                               borderRadius: BorderRadius.circular(24),
  //                             ),
  //                             errorBorder: OutlineInputBorder(
  //                               borderSide: BorderSide(
  //                                 color: Color(0x00000000),
  //                                 width: 1,
  //                               ),
  //                               borderRadius: BorderRadius.circular(24),
  //                             ),
  //                             focusedErrorBorder: OutlineInputBorder(
  //                               borderSide: BorderSide(
  //                                 color: Color(0x00000000),
  //                                 width: 1,
  //                               ),
  //                               borderRadius: BorderRadius.circular(24),
  //                             ),
  //                             filled: true,
  //                             fillColor: FlutterFlowTheme.of(context)
  //                                 .primaryBackground,
  //                             contentPadding: EdgeInsetsDirectional.fromSTEB(
  //                                 12, 16, 12, 16),
  //                           ),
  //                           style: FlutterFlowTheme.of(context)
  //                               .bodyMedium
  //                               .override(
  //                                 font: GoogleFonts.inter(
  //                                   fontWeight: FlutterFlowTheme.of(context)
  //                                       .bodyMedium
  //                                       .fontWeight,
  //                                   fontStyle: FlutterFlowTheme.of(context)
  //                                       .bodyMedium
  //                                       .fontStyle,
  //                                 ),
  //                                 letterSpacing: 0.0,
  //                                 fontWeight: FlutterFlowTheme.of(context)
  //                                     .bodyMedium
  //                                     .fontWeight,
  //                                 fontStyle: FlutterFlowTheme.of(context)
  //                                     .bodyMedium
  //                                     .fontStyle,
  //                               ),
  //                           minLines: 1,
  //                         ),
  //                       ),
  //                       IconButton(
  //                         icon: Icon(
  //                           Icons.send,
  //                           color: FlutterFlowTheme.of(context).primary,
  //                           size: 20,
  //                         ),
  //                         onPressed: _sendMessage,
  //                       ),
  //                     ].divide(SizedBox(width: 8)),
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }
}
