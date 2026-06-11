import 'package:flutter/material.dart';

import '../../services/ai_service.dart';

class AiMentorScreen extends StatefulWidget {
  const AiMentorScreen({super.key});

  @override
  State<AiMentorScreen> createState() =>
      _AiMentorScreenState();
}

class _AiMentorScreenState
    extends State<AiMentorScreen> {
  final TextEditingController _controller =
      TextEditingController();

  final ScrollController _scrollController =
      ScrollController();

  bool isLoading = false;

  final List<Map<String, dynamic>> messages = [
    {
      "isUser": false,
      "message":
          "👋 Welcome to OMKI AI Mentor.\n\nAsk me anything about learning, coding, AI, business, marketing or career growth.",
    }
  ];

  Future<void> sendMessage() async {
    final text = _controller.text.trim();

    if (text.isEmpty) return;

    setState(() {
      messages.add({
        "isUser": true,
        "message": text,
      });

      isLoading = true;
    });

    _controller.clear();

    _scrollToBottom();

    final aiReply =
        await AiService.askAi(text);

    if (!mounted) return;

    setState(() {
      messages.add({
        "isUser": false,
        "message": aiReply,
      });

      isLoading = false;
    });

    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(
      const Duration(milliseconds: 150),
      () {
        if (!_scrollController.hasClients) {
          return;
        }

        _scrollController.animateTo(
          _scrollController
              .position.maxScrollExtent,
          duration:
              const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      },
    );
  }

  Widget buildMessage(
    Map<String, dynamic> item,
  ) {
    final bool isUser = item["isUser"];

    return Align(
      alignment: isUser
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        margin:
            const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        constraints: const BoxConstraints(
          maxWidth: 320,
        ),
        decoration: BoxDecoration(
          color: isUser
              ? Colors.deepPurple
              : Colors.white,
          borderRadius:
              BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(
                alpha: 0.10,
              ),
              blurRadius: 6,
            ),
          ],
        ),
        child: Text(
          item["message"],
          style: TextStyle(
            color: isUser
                ? Colors.white
                : Colors.black87,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xffF8FAFC),
      appBar: AppBar(
        backgroundColor:
            Colors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text(
          "OMKI AI Mentor",
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller:
                  _scrollController,
              padding:
                  const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder:
                  (context, index) {
                return buildMessage(
                  messages[index],
                );
              },
            ),
          ),

          if (isLoading)
            const Padding(
              padding: EdgeInsets.only(
                bottom: 10,
              ),
              child:
                  CircularProgressIndicator(),
            ),

          Container(
            padding:
                const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller:
                        _controller,
                    textInputAction:
                        TextInputAction.send,
                    onSubmitted:
                        (_) => sendMessage(),
                    decoration:
                        InputDecoration(
                      hintText:
                          "Ask your AI Mentor...",
                      filled: true,
                      fillColor:
                          Colors.grey.shade100,
                      border:
                          OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(
                          18,
                        ),
                        borderSide:
                            BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                FloatingActionButton(
                  mini: true,
                  backgroundColor:
                      Colors.deepPurple,
                  onPressed:
                      isLoading
                          ? null
                          : sendMessage,
                  child: const Icon(
                    Icons.send,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}