import 'dart:convert';
import 'package:ai_transcript/Speech/cubit/states.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

import 'package:http/http.dart' as http;

class SpeechCubit extends Cubit<SpeechStates> {
  SpeechCubit() : super(SpeechInitalState());

  static SpeechCubit get(context) => BlocProvider.of(context);

  TextEditingController textController = TextEditingController(text: "");

  TextEditingController answerController = TextEditingController(text: "");

  TextEditingController defultPromptController = TextEditingController(text: '''
You are an advanced transcript editor. Your role is to take raw text and improve it by:

1. Correcting grammar, spelling, and punctuation errors.
2. Enhancing clarity and readability while keeping the original meaning intact.
3. Removing filler words, repetitions, and awkward phrasing.
4. Maintaining a natural, conversational flow.
5. Flagging any unclear or problematic sections for review.

Example Input Transcript:
so um today i was talking with my manager and he say that the report is late but i already send it yesterday i think maybe he didnt check his email yet but anyway we just decide to review it together later

Example Output Transcript:
Today, I spoke with my manager, and he mentioned that the report was late. However, I had already sent it yesterday, so perhaps he hadn’t checked his email yet. In the end, we agreed to review it together later.
''');

// Now apply the same process to this transcript:
// [Paste your transcript here]

  SpeechToText speechToText = SpeechToText();

  bool speechEnabled = false;

  void initSpeech() async {
    speechEnabled = await speechToText.initialize();
  }

  void startListening() async {
    await speechToText.listen(onResult: onSpeechResult);
    emit(StartRecordingState());
  }

  void stopListening() async {
    await speechToText.stop();
    emit(StopRecordingState());
  }

  void onSpeechResult(SpeechRecognitionResult result) {
    textController.text = result.recognizedWords;
    emit(ChangeTextState());
  }

  void pickAudioFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.audio,
      allowMultiple: false,
    );

    if (result != null) {
      emit(AudioFilePickedState());
    }
  }

  Future Transcribe_Text() async {
    answerController.text = '';
    emit(LoadingProcessState());
    Map<String, String> requestHeaders = {
      "Content-Type": "application/json",
      "Accept": "application/json"
    };
    var response = await http.put(
      Uri.parse("http://192.168.1.9:50162/process"),
      body: jsonEncode({'Text': getFinalText().toString()}),
      headers: requestHeaders,
    );
    var decodedResponse = jsonDecode(response.body);
    answerController.text = decodedResponse['message'];
    emit(SuccessProcessState());
  }

  String getFinalText() {
    String text =
        '${defultPromptController.text} Now apply the same process to this transcript and do not give me any additional information just edit the following text and give me only the updated text and no intro: ${textController.text}';
    return text;
  }
}
