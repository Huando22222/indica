import 'package:fomes_mobile/Models/IdUser/infoRegister.dart';
import 'package:fomes_mobile/Services/http/Result.dart';

abstract class SignUp_Repo {
  Future<Result> register_fomes(infoRegister info);
  Future<Result> GenerateJWToken_NotSignIn();
}
