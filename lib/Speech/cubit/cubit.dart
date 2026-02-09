import 'package:ai_transcript/Speech/cubit/states.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

class SpeechCubit extends Cubit<SpeechStates> {
  SpeechCubit() : super(SpeechInitalState());

  static SpeechCubit get(context) => BlocProvider.of(context);

  TextEditingController textController = TextEditingController(text: "");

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
}
