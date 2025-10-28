import 'package:fomes_mobile/Services/http/Result.dart';

abstract class SignIn_repo {
  Future<Result> login(Map<String, String> authenticate);
}
