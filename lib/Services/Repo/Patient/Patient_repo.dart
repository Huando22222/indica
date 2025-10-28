import 'package:fomes_mobile/Services/http/Result.dart';

abstract class Patient_repo {
  Future<Result> Get_InfoPatient(Map<String, dynamic> body);
  Future<Result> Get_Sche002byUserName(Map<String, dynamic> body);
  Future<Result> Get_ListExServicebyUserName(Map<String, dynamic> body);
  Future<Result> Get_ListExDate(Map<String, dynamic> body);
  Future<Result> Get_ListExSameServicebyUserName(Map<String, dynamic> body);
  Future<Result> Get_ResultXNByRegid(Map<String, dynamic> body);
  Future<Result> Get_ListServiceResultXNByRegid(Map<String, dynamic> body);
  Future<Result> Get_SameServiceResultXNByRegid(Map<String, dynamic> body);
  Future<Result> Get_ResultKinhLacByRegid(Map<String, dynamic> body);
  Future<Result> Get_ResultSameKinhLac(Map<String, dynamic> body);
  Future<Result> Commit_ChiSoCoThe(Map<String, dynamic> body);
  Future<Result> Get_ChiSoCoThe(Map<String, dynamic> body);
  Future<Result> Get_BoTamSoat(Map<String, dynamic> body);
  Future<Result> Get_ChiTietBoTamSoat(Map<String, dynamic> body);
  Future<Result> Get_KetQuaXetNghiem(Map<String, dynamic> body);
  Future<Result> Get_Sche002byUserDoctor(Map<String, dynamic> body);
  Future<Result> Get_ListExDateByPTNID(Map<String, dynamic> body);
  Future<Result> Get_ListExServicebyPTNID(Map<String, dynamic> body);
  Future<Result> Get_ResultSameKinhLacByPTNID(Map<String, dynamic> body);
  Future<Result> Get_SameServiceResultXNByPTNID(Map<String, dynamic> body);
  Future<Result> Get_ListExSameServicebyPTNID(Map<String, dynamic> body);
  Future<Result> Get_LisMepDate(Map<String, dynamic> body);
  Future<Result> Get_LisMepDateAllDate(Map<String, dynamic> body);
  Future<Result> Get_ListPTN(Map<String, dynamic> body);
  Future<Result> Get_ListPTNInDay_PhongMach(Map<String, dynamic> body);
  Future<Result> Mock_UserforPatient(Map<String, dynamic> body);
  Future<Result> Get_ListServiceResultXNByRegid_Hir(Map<String, dynamic> body);
  Future<Result> Get_ResultXNByRegidHir(Map<String, dynamic> body);
  Future<Result> Check_AccountMapMobiFomes(Map<String, dynamic> body);
  Future<Result> SendOTP(Map<String, dynamic> body);
  Future<Result> VerifyOTP(Map<String, dynamic> body);
  Future<Result> UpdatePassword(Map<String, dynamic> body);
  Future<Result> Mock_AccountMobiWithAccountFomes(Map<String, dynamic> body);
  // Future<Result> ActiveCreateAllAccount(Map<String, dynamic> body);
  Future<Result> ActiveCount(Map<String, dynamic> body);
}
