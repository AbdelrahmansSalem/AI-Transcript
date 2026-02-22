abstract class SpeechStates {}

class SpeechInitalState extends SpeechStates {}

class ChangeTextState extends SpeechStates {}

class StartRecordingState extends SpeechStates {}

class StopRecordingState extends SpeechStates {}

class AudioFilePickedState extends SpeechStates {}

class LoadingProcessState extends SpeechStates {}

class SuccessProcessState extends SpeechStates {}

class ErrorProcessState extends SpeechStates {}
