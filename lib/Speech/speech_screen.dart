import 'package:ai_transcript/Speech/cubit/cubit.dart';
import 'package:ai_transcript/Speech/cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SpeechScreen extends StatelessWidget {
  SpeechScreen({super.key});
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SpeechCubit>(
      create: (context) => SpeechCubit()..initSpeech(),
      child: BlocConsumer<SpeechCubit, SpeechStates>(
        builder: (context, state) {
          var _cubit = SpeechCubit.get(context);
          var size = MediaQuery.sizeOf(context);

          return Scaffold(
            resizeToAvoidBottomInset: true,
            appBar: AppBar(
              title: Text(
                "AI Transcript",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
              ),
              centerTitle: true,
            ),
            body: SingleChildScrollView(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    spacing: 8,
                    children: [
                      Text(
                        "Record audio or upload file to tanscribe with AI",
                        style: TextStyle(
                            fontWeight: FontWeight.w500, fontSize: 12),
                      ),
                      InkWell(
                        onTap: () {
                          if (_cubit.speechToText.isNotListening) {
                            _cubit.startListening();
                          } else {
                            _cubit.stopListening();
                          }
                        },
                        child: Card(
                          color: _cubit.speechToText.isListening
                              ? Colors.deepOrange
                              : const Color(0xFF73BBF7),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 8,
                              children: [
                                Icon(
                                  _cubit.speechToText.isListening
                                      ? Icons.stop
                                      : Icons.mic_none_rounded,
                                  size: 28,
                                  color: Colors.white,
                                ),
                                Text(
                                  _cubit.speechToText.isListening
                                      ? "Stop Recording"
                                      : "Start Recording",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        spacing: 4,
                        children: [
                          Expanded(
                            child: Divider(
                              color: Colors.grey,
                              height: 0.5,
                            ),
                          ),
                          Text(
                            "OR",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                          Expanded(
                            child: Divider(
                              color: Colors.grey,
                              height: 0.5,
                            ),
                          ),
                        ],
                      ),
                      InkWell(
                        onTap: () {
                          _cubit.pickAudioFile();
                        },
                        child: Card(
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Container(
                              width: double.infinity,
                              child: Column(
                                spacing: 8,
                                children: [
                                  Icon(
                                    Icons.file_upload_outlined,
                                    size: 36,
                                    color: const Color(0xFF73BBF7),
                                  ),
                                  Text(
                                    "Upload Audio File ",
                                    style: TextStyle(
                                        color: Colors.grey[600],
                                        fontWeight: FontWeight.w500,
                                        fontSize: 16),
                                  ),
                                  Card(
                                    elevation: 4,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        "MP3,WAV,M4A,WEBM,OGG",
                                        style: TextStyle(
                                            color: Colors.grey[600],
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        spacing: 4,
                        children: [
                          Expanded(
                            child: Divider(
                              color: Colors.grey,
                              height: 0.5,
                            ),
                          ),
                          Text(
                            "OR",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                          Expanded(
                            child: Divider(
                              color: Colors.grey,
                              height: 0.5,
                            ),
                          ),
                        ],
                      ),
                      Card(
                        elevation: 4,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 8,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                spacing: 8,
                                children: [
                                  Icon(
                                    Icons.article_outlined,
                                    size: 18,
                                    color: Color(0xFF73BBF7),
                                  ),
                                  Text(
                                    "Paste Text Transcript",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14),
                                  )
                                ],
                              ),
                              Form(
                                key: _formKey,
                                child: TextFormField(
                                  controller: _cubit.textController,
                                  style: TextStyle(
                                      decoration: TextDecoration.none,
                                      fontSize: 12),
                                  keyboardType: TextInputType.multiline,
                                  maxLines: null,
                                  onTapOutside: (event) {
                                    FocusScope.of(context)
                                        .requestFocus(new FocusNode());
                                  },
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'Text is empty';
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    hintText: "Paste Your Transcript here..",
                                    border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Colors.grey, width: 1.0),
                                        borderRadius: BorderRadius.circular(4)),
                                    focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Colors.grey, width: 1.0),
                                        borderRadius: BorderRadius.circular(4)),
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () => {
                                  if (_formKey.currentState!.validate())
                                    {_cubit.Transcribe_Text()}
                                },
                                style: ButtonStyle(
                                    backgroundColor: WidgetStatePropertyAll(
                                        Color(0xFF73BBF7))),
                                child: Text(
                                  "Process Text",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      Card(
                        elevation: 4,
                        child: ExpansionTile(
                          expansionAnimationStyle: AnimationStyle(
                            duration: Duration(milliseconds: 500),
                          ),
                          title: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            spacing: 8,
                            children: [
                              Icon(
                                Icons.settings_outlined,
                                size: 18,
                                color: Color(0xFF73BBF7),
                              ),
                              Text(
                                "Settings",
                                style: TextStyle(
                                    fontWeight: FontWeight.w700, fontSize: 14),
                              )
                            ],
                          ),
                          children: [
                            Container(
                              margin: EdgeInsets.only(top: 5),
                              padding: EdgeInsets.all(8),
                              child: TextFormField(
                                controller: _cubit.defultPromptController,
                                style: TextStyle(
                                    decoration: TextDecoration.none,
                                    fontSize: 12),
                                keyboardType: TextInputType.multiline,
                                maxLines: 5,
                                onTapOutside: (event) {
                                  FocusScope.of(context)
                                      .requestFocus(new FocusNode());
                                },
                                decoration: InputDecoration(
                                  labelText: "System Prompt",
                                  hintText: "Paste Your Transcript here..",
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Colors.grey, width: 1.0),
                                      borderRadius: BorderRadius.circular(4)),
                                  focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Colors.grey, width: 1.0),
                                      borderRadius: BorderRadius.circular(4)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (_cubit.answerController.text.isNotEmpty)
                        Card(
                          elevation: 4,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              spacing: 8,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  spacing: 8,
                                  children: [
                                    Image.asset(
                                      'assets/cleaned.png',
                                      height: 20,
                                      width: 18,
                                      fit: BoxFit.cover,
                                    ),
                                    Text(
                                      "Cleaned Transcription",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 14),
                                    )
                                  ],
                                ),
                                TextFormField(
                                  readOnly: true,
                                  controller: _cubit.answerController,
                                  style: TextStyle(
                                      decoration: TextDecoration.none,
                                      fontSize: 12),
                                  keyboardType: TextInputType.multiline,
                                  maxLines: null,
                                  onTapOutside: (event) {
                                    FocusScope.of(context)
                                        .requestFocus(new FocusNode());
                                  },
                                  decoration: InputDecoration(
                                    hintText: "Paste Your Transcript here..",
                                    border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Colors.grey, width: 1.0),
                                        borderRadius: BorderRadius.circular(4)),
                                    focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Colors.grey, width: 1.0),
                                        borderRadius: BorderRadius.circular(4)),
                                  ),
                                ),
                                ElevatedButton.icon(
                                  icon: Icon(
                                    Icons.copy_rounded,
                                    color: Colors.white,
                                  ),
                                  label: Text(
                                    "Copy",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14),
                                  ),
                                  onPressed: () => {
                                    Clipboard.setData(ClipboardData(
                                            text: _cubit.answerController.text))
                                        .then((value) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(
                                        content: Text('Copied to Clipboard'),
                                        action: SnackBarAction(
                                          label: 'Undo',
                                          onPressed: () {},
                                        ),
                                      ));
                                    })
                                  },
                                  style: ButtonStyle(
                                      backgroundColor: WidgetStatePropertyAll(
                                          Color(0xFF73BBF7))),
                                )
                              ],
                            ),
                          ),
                        )
                    ],
                  ),
                ),
              ),
            ),
          );
        },
        listener: (context, state) {},
      ),
    );
  }
}
