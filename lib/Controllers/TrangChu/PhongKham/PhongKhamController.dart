import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Models/IdUser/IdUserInfo.dart';
import 'package:fomes_mobile/Services/Repo/PhongKham/D001_repoImpl.dart';
import 'package:fomes_mobile/Services/http/Result.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PhongKhamController extends GetxController {
  late D001_repoImpl d001Repo = D001_repoImpl();
  final SignIn_Controller signCtrl = Get.find();
  @override
  void onInit() {
    super.onInit();

    d001Repo.initHtppService();
  }

  Future<Result> Update_Introduce(String content) async {
    var result = await d001Repo.Update_INTRODUCE({
      'keyServer': signCtrl.DCOMID.value,
      'dataBody': {'introduce': content, 'dcomid': 'string'}
    });
    return result;
  }

  Future<Result> Update_ScheById(int id, String fTime, String tTime) async {
    var result = await d001Repo.Update_ScheById({
      'keyServer': signCtrl.DCOMID.value,
      'dataBody': {'id': id, 'fTime': fTime, 'tTime': tTime}
    });
    return result;
  }

  Future<Result> Update_ScheClinicById(
      int id, String fTime, String tTime) async {
    var result = await d001Repo.Update_ScheClinicById({
      'keyServer': signCtrl.DCOMID.value,
      'dataBody': {'id': id, 'fTime': fTime, 'tTime': tTime}
    });
    return result;
  }

  Future<Result> Delete_ScheById(int id) async {
    var result = await d001Repo.Delete_ScheById({
      'keyServer': signCtrl.DCOMID.value,
      'dataBody': {'id': id, 'fTime': '', 'tTime': ''}
    });
    return result;
  }

  Future<Result> Delete_ScheByDay(String day) async {
    var result = await d001Repo.Delete_ScheByDay({
      'keyServer': signCtrl.DCOMID.value,
      'dataBody': {'empId': signCtrl.EMPID.value, 'day': day}
    });
    return result;
  }

  Future<Result> Delete_ScheClinicById(int id) async {
    var result = await d001Repo.Delete_ScheClinicById(
        {'keyServer': signCtrl.DCOMID.value, 'dataBody': id});
    return result;
  }

  Future<Result> Delete_ScheClinicByDay(String day) async {
    var result = await d001Repo.Delete_ScheClinicByDay(
        {'keyServer': signCtrl.DCOMID.value, 'dataBody': day});
    return result;
  }

  Future<Result> Get_Introduce() async {
    try {
      var result = await d001Repo.Get_INTRODUCE({
        "keyServer": signCtrl.DCOMID.value,
        "infoUser": {"userName": "", "roles": ""},
        "dataBody": ""
      });
      return result;
    } catch (e) {}
    var result = Result();
    result.Succeeded = false;
    return result;
  }

  Future<Result> Get_InfoDoctor({String? username}) async {
    var result = await d001Repo.Get_InfoDoctor({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      "typeServer": CommonConsts.FOMESCurrentType,
      'dataBody': username ?? signCtrl.Username.value
    });
    return result;
  }

  Future<Result> Update_ScheDoctor(String keyServer, String empId, String fTime,
      String tTime, String day) async {
    var result = await d001Repo.Update_listShce({
      'keyServer': signCtrl.DCOMID.value,
      'dataBody': {
        'empId': signCtrl.EMPID.value,
        'fTime': fTime,
        'tTime': tTime,
        'day': day
      }
    });
    return result;
  }

  Future<Result> Update_ScheClinic(
      String fTime, String tTime, String day) async {
    var result = await d001Repo.Insert_ScheClinic({
      'keyServer': signCtrl.DCOMID.value,
      'dataBody': {'fTime': fTime, 'tTime': tTime, 'day': day}
    });
    return result;
  }

  Future<Result> _Get_ListSche(String? empId) async {
    var result = await d001Repo.Get_listShce({
      'keyServer': signCtrl.DCOMID.value,
      'dataBody': {'empId': empId ?? signCtrl.EMPID.value}
    });
    return result;
  }

  Future<Result> Get_ListClinic({String? dcomid}) async {
    var result = await d001Repo.Get_ListClinic({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': dcomid ?? ''
    });
    signCtrl.ListClinic.value = result.Data;

    return result;
  }

  Future<Result> Get_ListAllClinicManageByFomes({String? dcomid}) async {
    var result = await d001Repo.Get_ListAllClinicManageByFomes();
    if (result.Succeeded) signCtrl.ListClinic.value = result.Data;

    return result;
  }

  Future<Result> Get_ListGrp_Service() async {
    var result = await d001Repo.Get_ListGrp_Service(
        {'keyServer': signCtrl.DCOMID.value, 'dataBody': ''});

    return result;
  }

  Future<Result> Get_ListService(String ser_grpId) async {
    var result = await d001Repo.Get_ListService(
        {'keyServer': signCtrl.DCOMID.value, 'dataBody': ser_grpId});

    return result;
  }

  Future<Result> Get_ListSem001() async {
    var result = await d001Repo.Get_ListSem001(
        {'keyServer': signCtrl.DCOMID.value, 'dataBody': ''});

    return result;
  }

  Future<Result> Get_ListSem002(String sempacketId) async {
    var result = await d001Repo.Get_ListSem002(
        {'keyServer': signCtrl.DCOMID.value, 'dataBody': sempacketId});

    return result;
  }

  Future<List<dynamic>> Get_lstDayOff(dynamic empData) async {
    try {
      var empID = null;
      if (empData != null && empData != '') empID = empData['empid'];
      CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
      var result = await d001Repo.Get_DayOff({
        'keyServer': signCtrl.DCOMID.value,
        'dataBody': {'empId': empID ?? signCtrl.EMPID.value}
      });
      CommonConsts.showdismiss();
      var lst = result.Data as List<dynamic>;
      return lst;
    } catch (e) {
      return [];
    }
  }

  Future<List<dynamic>> Get_lstDayOffClinic(String empId) async {
    var result = await d001Repo.Get_DayOffClinic(
        {'keyServer': signCtrl.DCOMID.value, 'dataBody': ''});
    var lst = result.Data as List<dynamic>;
    return lst;
  }

  Future<Result> Get_ChietKhau(String fdate, String tDate) async {
    var result = await d001Repo.Get_ChietKhau({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': '', 'roles': ''},
      'typeServer': 'FOMES',
      'dataBody': {
        'fDate': fdate,
        'tDate': tDate,
        'hirId': signCtrl.hirid.value,
        'hirHid': signCtrl.hirhid.value
      }
    });

    return result;
  }

  Future<Result> Insert_DayOff(String date, String empId) async {
    var result = await d001Repo.Insert_DayOff({
      'keyServer': signCtrl.DCOMID.value,
      'dataBody': {'empId': signCtrl.EMPID.value, 'dayoff': date}
    });

    return result;
  }

  Future<Result> Get_ListServiceByName(String serviceName) async {
    var result = await d001Repo.Get_ListServiceByName(
        {'keyServer': signCtrl.DCOMID.value, 'dataBody': serviceName});

    return result;
  }

  Future<Result> Get_ListSem001ByName(String semGrpName) async {
    var result = await d001Repo.Get_ListSem001ByName({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {
        'userName': signCtrl.Username.value,
        'roles': signCtrl.roles[0]
      },
      'dataBody': semGrpName
    });

    return result;
  }

  Future<Result> Insert_DayOffClinic(String date, String empId) async {
    var result = await d001Repo.Insert_DayOffClinic({
      'keyServer': signCtrl.DCOMID.value,
      'dataBody': {'dayoff': date}
    });

    return result;
  }

  Future<Result> Insert_ImageClinic(String byteImage) async {
    var result = await d001Repo.Insert_ImageClinic({
      'keyServer': signCtrl.DCOMID.value,
      'dataBody': {'d_IMAG': byteImage}
    });
    return result;
  }

  Future<Result> Update_NoteImage(
      {required int id, required String note}) async {
    var result = await d001Repo.Update_NoteImage({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': '', 'roles': ''},
      'dataBody': {'id': id, 'note': note}
    });
    return result;
  }

  Future<Result> Insert_MultiImageClinic(
      List<Map<dynamic, dynamic>> lstImage) async {
    var result = await d001Repo.Insert_MultiImageClinic({
      'keyServer': signCtrl.DCOMID.value,
      'dataBody': [lstImage]
    });
    return result;
  }

  Future<Result> Get_ListImage() async {
    var result = await d001Repo.Get_ListImage(
        {'keyServer': signCtrl.DCOMID.value, 'dataBody': ''});
    return result;
  }

  Future<Result> Delete_ImageClinic(int id) async {
    var result = await d001Repo.Delete_ImageClinic(
        {'keyServer': signCtrl.DCOMID.value, 'dataBody': id});
    return result;
  }

  Future<Result> Get_L002({String? name}) async {
    var result = await d001Repo.Get_L002({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': '', 'roles': ''},
      'dataBody': {'id': '', 'name': name ?? ''}
    });
    return result;
  }

  Future<Result> Get_L003({required String id, String? name}) async {
    var result = await d001Repo.Get_L003({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': '', 'roles': ''},
      'dataBody': {'id': id, 'name': name ?? ''}
    });
    return result;
  }

  Future<Result> Get_L004({required String id, String? name}) async {
    var result = await d001Repo.Get_L004({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': '', 'roles': ''},
      'dataBody': {'id': id, 'name': name ?? ''}
    });
    return result;
  }

  Future<Result> Get_Roles({required String dcomid}) async {
    var result = await d001Repo.Get_Roles({
      'keyServer': '',
      'infoUser': {'userName': '', 'roles': ''},
      'dataBody': {'userName': signCtrl.Username.value, 'dcomid': dcomid}
    });
    return result;
  }

  Future<Result> DelLogic_Sche002({required String scheId}) async {
    var result = await d001Repo.DelLogic_Sche002({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': scheId
    });
    return result;
  }

  Future<Result> Get_Sche002({required String scheId}) async {
    var result = await d001Repo.Get_Sche002({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': scheId
    });
    return result;
  }

  Future<Result> Commit_IdUserInfo({required IdUserInfo idUserInfo}) async {
    var result = await d001Repo.Commit_IdUserInfo({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': {
        'avatar': idUserInfo.Avatar,
        'fullName': idUserInfo.FullName,
        'birthday': idUserInfo.Birthday,
        'sex': idUserInfo.Sex,
        'email': idUserInfo.Email,
        'phone': idUserInfo.Phone,
        'married': idUserInfo.Married,
        'address': idUserInfo.Address,
        'wardId': idUserInfo.WardId,
        'distId': idUserInfo.DistId,
        'provinceId': idUserInfo.ProvinceId,
        'countryId': idUserInfo.CountryId,
        'citizenID': idUserInfo.CitizenID
      }
    });
    print(result.Message);
    return result;
  }

  Future<Result> Get_IdUserInfo({String? username}) async {
    var result = await d001Repo.Get_IdUserInfo({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {
        'userName': username ?? signCtrl.Username.value,
        'roles': signCtrl.roles.isNotEmpty ? signCtrl.roles[0] : ''
      },
      'dataBody': ''
    });
    return result;
  }

  Future<Result> Get_UserInfo({required String userName}) async {
    var result = await d001Repo.Get_IdUserInfo({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': userName, 'roles': signCtrl.roles[0]},
      'dataBody': ''
    });
    return result;
  }

  Future<Result> Get_InfoDoctorFromFomesServer() async {
    var result = await d001Repo.Get_InfoDoctorFromFomesServer({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {
        'userName': signCtrl.Username.value,
        'roles': signCtrl.roles[0]
      },
      'dataBody': ''
    });
    return result;
  }

  Future<Result> Get_InfoPatientFromFomesServer() async {
    var result = await d001Repo.Get_InfoPatientFromFomesServer({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {
        'userName': signCtrl.Username.value,
        'roles': signCtrl.roles[0]
      },
      'dataBody': ''
    });
    return result;
  }

  Future<Result> Insert_IdUserServers_Roles(
      {required String userName, required String dicomId}) async {
    var result = await d001Repo.Insert_IdUserServers_Roles({
      'keyServer': dicomId,
      'infoUser': {'userName': userName, 'roles': ''},
      'dataBody': {'dcomid': dicomId, 'userName': userName}
    });
    return result;
  }

  Future<Result> Insert_FeedBackTopic(
      {required topicTitle,
      required String tbegin,
      required String tend,
      required String content,
      String? empid,
      List<Map>? attacth,
      String? ptnId}) async {
    var result = await d001Repo.Insert_FeedBackTopic({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': {
        'tkcid': '',
        'r_TKCID': '',
        'ptnid': ptnId ?? signCtrl.PTNID.value,
        'topiC_TITILE': topicTitle,
        'topic': true,
        'type': '',
        'tbegin': tbegin,
        'tend': tend,
        'inform': '',
        'inforM_TEXT': content,
        'qaid': '',
        'empid': empid,
        'decuser': '',
        'attach': attacth
      }
    });
    return result;
  }

  Future<Result> Insert_Conversation(
      {String? topicTitle,
      required String tbegin,
      required String tend,
      required String content,
      required String r_tkcid,
      String? empid,
      List<Map>? attacth,
      String? ptnId}) async {
    var result = await d001Repo.Insert_Conversation({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': {
        'tkcid': '',
        'r_TKCID': r_tkcid,
        'ptnid': ptnId,
        'topiC_TITILE': topicTitle,
        'topic': true,
        'type': '',
        'tbegin': tbegin,
        'tend': tend,
        'inform': '',
        'inforM_TEXT': content,
        'qaid': '',
        'empid': empid,
        'decuser': '',
        'attach': attacth
      }
    });
    return result;
  }

  Future<Result> Get_Feedback({String? r_tkcid, String? pntId}) async {
    var result = await d001Repo.Get_Feedback({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': {'r_TKCID': r_tkcid, 'ptnid': pntId ?? signCtrl.PTNID.value}
    });
    return result;
  }

  Future<Result> Get_FeedbackForDoctor({String? r_tkcid}) async {
    var result = await d001Repo.Get_FeedbackForDoctor({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': {'r_TKCID': r_tkcid, 'ptnid': ''}
    });
    return result;
  }

  Future<Result> GetLatLngD001() async {
    var result = await d001Repo.GetLatLngD001({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': ''
    });
    return result;
  }

  Future<Result> Insert_Sche002_Patient(
      {String? exempid,
      String? exdepid,
      String? request,
      String? symptom,
      String? apmT_DATE,
      String? apmT_TIME,
      List<dynamic>? detail}) async {
    var result = await d001Repo.Insert_Sche002({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {
        'userName': signCtrl.Username.value,
        'roles': signCtrl.roles.isNotEmpty ? signCtrl.roles[0] : ''
      },
      "typeServer": CommonConsts.FOMESCurrentType,
      'dataBody': {
        'notptn': (signCtrl.PTNID.value == '') ? true : false,
        'ptnid': (signCtrl.PTNID.value == '') ? null : signCtrl.PTNID.value,
        'ptnbod': null,
        'ptnmarried': null,
        'ptnemail': null,
        'ptnadd': null,
        'countryid': null,
        'provinceid': null,
        'distid': null,
        'wardid': null,
        'exempid': exempid,
        'exdepid': exdepid,
        'ptnname': (signCtrl.PTNID.value == '') ? null : signCtrl.ptnname.value,
        'ptnphone':
            (signCtrl.PTNID.value == '') ? null : signCtrl.ptnphone.value,
        'request': request,
        'symptom': symptom,
        'apmT_DATE': apmT_DATE,
        'apmT_TIME': apmT_TIME,
        'dateempid': null,
        'datedepid': null,
        'detailService': detail
      }
    });

    return result;
  }

  Future<Result> Insert_Sche002_ForDoctor(
      {String? exempid,
      String? exdepid,
      String? request,
      String? symptom,
      String? apmT_DATE,
      String? apmT_TIME,
      String? ptnname,
      String? ptnphone,
      String? ptnId,
      bool? noptn,
      List<dynamic>? detail}) async {
    var result = await d001Repo.Insert_Sche002({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {
        'userName': signCtrl.Username.value,
        'roles': signCtrl.roles[0]
      },
      "typeServer": CommonConsts.FOMESCurrentType,
      'dataBody': {
        'notptn': noptn ?? true,
        'ptnid': ptnId,
        'ptnbod': null,
        'ptnmarried': null,
        'ptnemail': null,
        'ptnadd': null,
        'countryid': null,
        'provinceid': null,
        'distid': null,
        'wardid': null,
        'exempid': exempid,
        'exdepid': exdepid,
        'ptnname': ptnname,
        'ptnphone': ptnphone,
        'request': request,
        'symptom': symptom,
        'apmT_DATE': apmT_DATE,
        'apmT_TIME': apmT_TIME,
        'dateempid': signCtrl.EMPID.value,
        'datedepid': signCtrl.humdeptid.value,
        'detailService': detail
      }
    });

    return result;
  }

  Future<Result> Insert_Sche002_ForHir(
      {String? exempid,
      String? exdepid,
      String? request,
      String? symptom,
      String? apmT_DATE,
      String? apmT_TIME,
      String? ptnname,
      String? ptnphone,
      String? ptnId,
      String? ptnimag,
      String? ptnsex,
      String? ptnbod,
      bool? ptnmarried,
      String? ptnemail,
      String? ptnadd,
      String? countryid,
      String? provinceid,
      String? distid,
      String? wardid,
      bool? noptn,
      List<dynamic>? detail}) async {
    var result = await d001Repo.Insert_Sche002({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {
        'userName': signCtrl.Username.value,
        'roles': signCtrl.roles[0]
      },
      "typeServer": CommonConsts.FOMESCurrentType,
      'dataBody': {
        'notptn': noptn ?? true,
        'ptnid': ptnId,
        'ptnimag': ptnimag,
        'ptnbod': ptnbod,
        'ptnsex': ptnsex,
        'ptnmarried': ptnmarried,
        'ptnemail': ptnemail,
        'ptnadd': ptnadd,
        'countryid': countryid,
        'provinceid': provinceid,
        'distid': distid,
        'wardid': wardid,
        'exempid': exempid,
        'exdepid': exdepid,
        'ptnname': ptnname,
        'ptnphone': ptnphone,
        'request': request,
        'symptom': symptom,
        'apmT_DATE': apmT_DATE,
        'apmT_TIME': apmT_TIME,
        'dateempid':
            signCtrl.EMPID.value == 'null' ? null : signCtrl.EMPID.value,
        'datedepid': signCtrl.humdeptid.value == 'null'
            ? null
            : signCtrl.humdeptid.value,
        'hirgenid': signCtrl.hirid.value,
        'hirhid': signCtrl.hirhid.value,
        'specid': signCtrl.specid.value,
        'detailService': detail
      }
    });

    return result;
  }

  Future<Result> Insert_Sche002_Partner(
      {String? exempid,
      String? exdepid,
      String? request,
      String? symptom,
      String? apmT_DATE,
      String? apmT_TIME,
      String? ptnname,
      String? ptnphone,
      String? ptnId,
      bool? noptn,
      List<dynamic>? detail}) async {
    var result = await d001Repo.Insert_Sche002({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {
        'userName': signCtrl.Username.value,
        'roles': signCtrl.roles[0]
      },
      "typeServer": CommonConsts.FOMESCurrentType,
      'dataBody': {
        'notptn': noptn ?? true,
        'ptnid': ptnId,
        'exempid': exempid,
        'exdepid': exdepid,
        'ptnname': ptnname,
        'ptnphone': ptnphone,
        'request': request,
        'symptom': symptom,
        'apmT_DATE': apmT_DATE,
        'apmT_TIME': apmT_TIME,
        'dateempid': signCtrl.EMPID.value,
        'datedepid': signCtrl.humdeptid.value,
        'detailService': detail
      }
    });

    return result;
  }

  Future<Result> Update_Sche002(
      {String? id,
      String? exempid,
      String? exdepid,
      String? request,
      String? symptom,
      String? apmT_DATE,
      String? apmT_TIME,
      String? ptnname,
      String? ptnphone,
      String? ptnId,
      bool? notptn,
      List<dynamic>? detail}) async {
    var result = await d001Repo.Update_Sche002({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {
        'userName': signCtrl.Username.value,
        'roles': signCtrl.roles[0]
      },
      'dataBody': {
        'id': id,
        'notptn': notptn ?? true,
        'ptnid': ptnId,
        'exempid': exempid,
        'exdepid': exdepid,
        'ptnname': ptnname,
        'ptnphone': ptnphone,
        'request': request,
        'symptom': symptom,
        'apmT_DATE': apmT_DATE,
        'apmT_TIME': apmT_TIME,
        'detailService': detail
      }
    });

    return result;
  }

  Future<List<List<dynamic>>> Get_ListScheClinic(
      PhongKhamController pkCltr) async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    var res = await d001Repo.Get_ScheClinic(
        {'keyServer': signCtrl.DCOMID.value, 'dataBody': 'string'});
    if (res.Succeeded) {
      var lst = res.Data as List<dynamic>;
      List<dynamic> lstT2;
      lstT2 = lst.where((element) => element['day'] == 'T2').toList();
      List<dynamic> lstT3;
      lstT3 = lst.where((element) => element['day'] == 'T3').toList();
      List<dynamic> lstT4;
      lstT4 = lst.where((element) => element['day'] == 'T4').toList();
      List<dynamic> lstT5;
      lstT5 = lst.where((element) => element['day'] == 'T5').toList();
      List<dynamic> lstT6;
      lstT6 = lst.where((element) => element['day'] == 'T6').toList();
      List<dynamic> lstT7;
      lstT7 = lst.where((element) => element['day'] == 'T7').toList();
      List<dynamic> lstCN;
      lstCN = lst.where((element) => element['day'] == 'CN').toList();
      var lstRes = <List<dynamic>>[];
      if (lstT2.isNotEmpty) lstRes.add(lstT2);
      if (lstT3.isNotEmpty) lstRes.add(lstT3);
      if (lstT4.isNotEmpty) lstRes.add(lstT4);
      if (lstT5.isNotEmpty) lstRes.add(lstT5);
      if (lstT6.isNotEmpty) lstRes.add(lstT6);
      if (lstT7.isNotEmpty) lstRes.add(lstT7);
      if (lstCN.isNotEmpty) lstRes.add(lstCN);
      CommonConsts.showdismiss();
      return lstRes;
    }
    CommonConsts.showdismiss();
    return [];
  }

  Future<List<List<dynamic>>> Get_ListSche(
      PhongKhamController pkCltr, dynamic empData) async {
    var empID = null;
    if (empData != null) empID = empData['empid'];
    var res = await _Get_ListSche(empID);
    if (res.Succeeded) {
      var lst = res.Data as List<dynamic>;
      List<dynamic> lstT2;
      lstT2 = lst.where((element) => element['day'] == 'T2').toList();
      List<dynamic> lstT3;
      lstT3 = lst.where((element) => element['day'] == 'T3').toList();
      List<dynamic> lstT4;
      lstT4 = lst.where((element) => element['day'] == 'T4').toList();
      List<dynamic> lstT5;
      lstT5 = lst.where((element) => element['day'] == 'T5').toList();
      List<dynamic> lstT6;
      lstT6 = lst.where((element) => element['day'] == 'T6').toList();
      List<dynamic> lstT7;
      lstT7 = lst.where((element) => element['day'] == 'T7').toList();
      List<dynamic> lstCN;
      lstCN = lst.where((element) => element['day'] == 'CN').toList();
      var lstRes = <List<dynamic>>[];
      if (lstT2.isNotEmpty) lstRes.add(lstT2);
      if (lstT3.isNotEmpty) lstRes.add(lstT3);
      if (lstT4.isNotEmpty) lstRes.add(lstT4);
      if (lstT5.isNotEmpty) lstRes.add(lstT5);
      if (lstT6.isNotEmpty) lstRes.add(lstT6);
      if (lstT7.isNotEmpty) lstRes.add(lstT7);
      if (lstCN.isNotEmpty) lstRes.add(lstCN);
      return lstRes;
    }
    return [];
  }

  String converDay(String day) {
    var cday = '';
    if (day == 'T2') {
      cday = keyLang.a_78_Thu2.tr;
    } else if (day == 'T3') {
      cday = keyLang.a_79_Thu3.tr;
    } else if (day == 'T4') {
      cday = keyLang.a_80_Thu4.tr;
    } else if (day == 'T5') {
      cday = keyLang.a_81_Thu5.tr;
    } else if (day == 'T6') {
      cday = keyLang.a_82_Thu6.tr;
    } else if (day == 'T7') {
      cday = keyLang.a_83_Thu7.tr;
    } else if (day == 'CN') {
      cday = keyLang.a_84_ChuNhat.tr;
    }
    return cday;
  }

  List<String> toDaySche(List<dynamic> lst) {
    var day = '';
    var thu = '';
    var i = 0;
    for (var item in lst) {
      if (thu == '') {
        thu = item['day'].toString().contains('CN')
            ? 'Chủ nhật:'
            : 'Thứ ' + item['day'].toString().replaceAll('T', '') + ': ';
      }
      // day += (i == 0 ? "" : (i < 2 ? " " : "\n             ")) +
      //     item["fTime"] +
      //     " - " +
      //     item["tTime"];
      day += (i == 0 ? '' : '\n') + item['fTime'] + ' - ' + item['tTime'];

      i++;
    }
    var lstDay = <String>[thu, day];
    return lstDay;
  }

  String toDateTime(dynamic day, {String? formatDate}) {
    var rday = '';
    try {
      DateTime? dt = DateTime(2000);
      //print(day.runtimeType);
      if (day is DateTime) {
        dt = day;
      } else {
        dt = DateTime.tryParse(day);
      }
      rday = DateFormat(formatDate ?? 'dd/MM/yyyy').format(dt!).toString();
    } catch (e) {
      //var x = e;
    }
    return rday;
  }

  String toStringSche(String fTime, String tTime) {
    var day = fTime + ':' + tTime;
    return day;
  }

  Future<Result> Check_ExistAccountInServer({required String userName}) async {
    Result result = await d001Repo.Check_ExistAccountInServer({
      "keyServer": CommonConsts.DCOMID_main,
      'infoUser': {'userName': userName, 'roles': ''},
      "typeServer": CommonConsts.FOMESCurrentType,
      "dataBody": ''
    });
    return result;
  }
}
