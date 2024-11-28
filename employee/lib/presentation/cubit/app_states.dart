abstract class AppStates {}


class AppInitState extends AppStates{}
class ChangeBnbState extends AppStates{}
class ChangeLanguageState extends AppStates{}



class ProfileLoadingState extends AppStates{}
class ProfileErrorState extends AppStates{}
class ProfileSuccessState extends AppStates{}