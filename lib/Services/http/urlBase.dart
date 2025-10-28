class urlBase {
  // static String url_fomesapi = 'http://118.69.152.3:5300'; //phòng khám MEC
  static String url_fomesapi =
      'http://27.72.144.168:5200'; //phòng khám trường thắng
  // static String url_fomesapi = 'http://14.161.43.109:5300'; //phòng khám demo
  // static String url_fomesapi = 'http://118.70.126.194:5300'; //phòng khám indica
  static String url_Base = '';
  static const url_callapi = '';

  static const register_fomes = '/api/Account/register_fomesApp';
  static const authenticate = '/api/Account/authenticate';
  static const GenerateJWToken_NotSignIn =
      '/api/Account/GenerateJWToken_NotSignIn';
  static const update_Introduce = '/api/PhongKham/Update_INTRODUCE';
  static const Get_Introduce = '/api/PhongKham/Get_Introduce';
  static const Get_ListSche = '/api/PhongKham/Get_ScheDoctor';
  static const Update_Sche = '/api/PhongKham/Insert_ScheDoctor';
  static const Update_ScheById = '/api/PhongKham/Update_ScheById';
  static const Update_ScheClinicById = '/api/PhongKham/Update_ScheClinicById';
  static const Delete_ScheById = '/api/PhongKham/Delete_ScheById';
  static const Delete_ScheClinicById = '/api/PhongKham/Delete_ScheClinicById';
  static const Delete_ScheByDay = '/api/PhongKham/Delete_ScheByDay';
  static const Delete_ScheClinicByDay = '/api/PhongKham/Delete_ScheClinicByDay';
  static const Get_DayOffDoctor = '/api/PhongKham/Get_DayOffDoctor';
  static const Insert_DayOffDoctor = '/api/PhongKham/Insert_DayOffDoctor';
  static const Get_ListImage = '/api/PhongKham/Get_ListImage';
  static const Insert_Sche002 = '/api/PhongKham/Insert_Sche002';
  static const Update_Sche002 = '/api/PhongKham/Update_Sche002';
  static const Insert_ImageClinic = '/api/PhongKham/Insert_Image';
  static const Update_NoteImage = '/api/PhongKham/Update_NoteImage';
  static const Insert_MultiImage = '/api/PhongKham/Insert_MultiImage';
  static const Delete_ImageClinic = '/api/PhongKham/Delete_ImageClinic';
  static const Get_ScheClinic = '/api/PhongKham/Get_ScheClinic';
  static const Get_DayOffClinic = '/api/PhongKham/Get_DayOffClinic';
  static const Insert_ScheClinic = '/api/PhongKham/Insert_ScheClinic';
  static const Insert_DayOffClinic = '/api/PhongKham/Insert_DayOffClinic';
  static const Get_L002 = '/api/PhongKham/Get_L002';
  static const Get_L003 = '/api/PhongKham/Get_L003';
  static const Get_L004 = '/api/PhongKham/Get_L004';
  static const Get_Roles = '/api/PhongKham/Get_Roles';
  static const Get_Sche002 = '/api/PhongKham/Get_Sche002';
  static const DelLogic_Sche002 = '/api/PhongKham/DelLogic_Sche002';
  static const Insert_IdUserServers_Roles =
      '/api/PhongKham/Insert_IdUserServers_Roles';
  static const Get_Notifi = '/api/PhongKham/Get_Notifi';
  static const Call_Request = '/api/PhongKham/Call_Request';
  static const Insert_Notifi02 = '/api/PhongKham/Insert_Notifi02';
  static const Get_Feedback = '/api/PhongKham/Get_Feedback';
  static const Insert_Conversation = '/api/PhongKham/Insert_Conversation';
  static const Get_FeedbackForDoctor = '/api/PhongKham/Get_FeedbackForDoctor';
  static const GetLatLngD001 = '/api/PhongKham/GetLatLngD001';
  static const Get_ChietKhau = '/api/PhongKham/Get_ChietKhau';

  ///List clinic
  static const Get_ListClinic = '/api/PhongKham/Get_ListClinic';
  static const Get_ListAllClinicManageByFomes =
      '/api/PhongKham/Get_ListAllClinicManageByFomes';
  /**List of service */
  static const Get_ListService = '/api/PhongKham/Get_ListService';
  /**List group of service */
  static const Get_ListGrp_Service = '/api/PhongKham/Get_ListGrp_Service';
  /**List packages service */
  static const Get_ListSem001 = '/api/PhongKham/Get_ListSem001';
  /**List detail packages of service */
  static const Get_ListSem002 = '/api/PhongKham/Get_ListSem002';
  static const Get_ListServiceByName = '/api/PhongKham/Get_ListServiceByName';
  static const Get_ListSem001ByName = '/api/PhongKham/Get_ListSem001ByName';
  static const Commit_IdUserInfo = '/api/PhongKham/Commit_IdUserInfo';
  static const Get_IdUserInfo = '/api/PhongKham/Get_IdUserInfo';
  static const Get_InfoDoctorFromFomesServer =
      '/api/PhongKham/Get_InfoDoctorFromFomesServer';
  static const Get_InfoPatientFromFomesServer =
      '/api/PhongKham/Get_InfoPatientFromFomesServer';
  static const Get_InfoDoctor = '/api/PhongKham/Get_InfoDoctor';
  static const Get_Sche_HirByDate = '/api/PhongKham/Get_Sche_HirByDate';
  static const Get_Sche_HirByByPtnName =
      '/api/PhongKham/Get_Sche_HirByByPtnName';
  static const Get_DoanhSoKhoaThucHien =
      '/api/PhongKham/Get_DoanhSoKhoaThucHien';
  static const Get_DoanhSoNhomDichVu = '/api/PhongKham/Get_DoanhSoNhomDichVu';
  static const Get_DoanhSoNhomThuoc = '/api/PhongKham/Get_DoanhSoNhomThuoc';
  static const Get_DoanhSoTongHop = '/api/PhongKham/Get_DoanhSoTongHop';
  static const Get_IdUser = '/api/PhongKham/Get_IdUser';
  static const Check_ExistAccountInServer =
      '/api/PhongKham/Check_ExistAccountInServer';
  /*
  ///Get info of doctor
  */
  static const Insert_FeedBackTopic = '/api/PhongKham/Insert_FeedBackTopic';

  ///Get list doctor register app
  static const Get_ListDoctor = '/api/BacSi/Get_ListDoctor';
  static const Get_ListDoctor_PhongMach = '/api/BacSi/Get_ListDoctor_PhongMach';

  ///Update summary doctor
  static const Update_SummaryDoctor = '/api/BacSi/Update_SummaryDoctor';

  static const Update_SummayConsultant = '/api/BacSi/Update_SummayConsultant';

  static const Commit_Consultant = '/api/PhongKham/Commit_Consultant';

  static const Commit_DetailConsultant = '/api/BacSi/Commit_DetailConsultant';

  static const Delete_Consultant = '/api/PhongKham/Delete_Consultant';

  static const Delete_DetailConsultant = '/api/BacSi/Delete_DetailConsultant';

  static const GetList_Consultant = '/api/BacSi/GetList_Consultant';

  static const GetList_DetailConsultant = '/api/BacSi/GetList_DetailConsultant';

  static const Get_ListREG001 = '/api/BacSi/Get_ListREG001';
  static const Get_ListREG001_byPtnName = '/api/BacSi/Get_ListREG001_byPtnName';
  static const Get_ListREG001_byDate = '/api/BacSi/Get_ListREG001_byDate';
  static const Get_ListREG004 = '/api/BacSi/Get_ListREG004';
  static const Get_ListREG004Paging = '/api/BacSi/Get_ListREG004Paging';
  static const Get_ListREG002 = '/api/BacSi/Get_ListREG002';
  static const Get_ListREG002ByPtnId = '/api/BacSi/Get_ListREG002ByPtnId';
  static const Get_LichDieuTri = '/api/BacSi/Get_LichDieuTri';
  static const Get_ChiTietLichDieuTri = '/api/BacSi/Get_ChiTietLichDieuTri';
  static const Get_REP001 = '/api/BacSi/Get_REP001';
  static const Get_REP001_html = '/api/BacSi/Get_REP001_html';
  static const Get_MEP002 = '/api/BacSi/Get_MEP002';
  static const Get_ListREG002ByNameForDoctor =
      '/api/BacSi/Get_ListREG002ByNameForDoctor';
  static const Get_ListREG002ByDateForDoctor =
      '/api/BacSi/Get_ListREG002ByDateForDoctor';
  static const Get_SerSignR2ByDateForDoctor =
      '/api/BacSi/Get_SerSignR2ByDateForDoctor';
  static const SerSign_Report = '/api/BacSi/SerSign_Report';
  static const Commit_Report = '/api/BacSi/Commit_Report';
  static const Get_ListMED002 = '/api/BacSi/Get_ListMED002';
  static const Commit_DonThuoc = '/api/BacSi/Commit_DonThuoc';
  static const Commit_DonThuoc_PhongMach =
      '/api/BacSi/Commit_DonThuoc_PhongMach';
  static const Get_ListMEP001 = '/api/BacSi/Get_ListMEP001';
  static const Get_ListMED002ByRegId = '/api/BacSi/Get_ListMED002ByRegId';
  static const Get_ListMED002ByDate = '/api/BacSi/Get_ListMED002ByDate';
  static const Get_ListMED002ByMEPID = '/api/BacSi/Get_ListMED002ByMEPID';
  static const Get_Report = '/api/BacSi/Get_Report';
  static const Delete_Mep = '/api/BacSi/Delete_Mep';
  static const Get_PTN001 = '/api/BacSi/Get_PTN001';
  static const Get_REG002ByRegserId = '/api/BacSi/Get_REG002ByRegserId';
  static const Get_ListMED002ByMEPID_ForView =
      '/api/BacSi/Get_ListMED002ByMEPID_ForView';
  static const Get_InfoPartner = '/api/BacSi/Get_InfoPartner';
  static const Commit_TPI005 = '/api/BacSi/Commit_TPI005';
  static const GetList_ContentConsultant =
      '/api/BacSi/GetList_ContentConsultant';
  static const StopAccount = '/api/BacSi/StopAccount';
  //patient
  static const Get_InfoPatient = '/api/BenhNhan/Get_InfoPatient';
  static const Get_Sche002byUserName = '/api/BenhNhan/Get_Sche002byUserName';
  static const Get_ListExDate = '/api/BenhNhan/Get_ListExDate';
  static const Get_ListExServicebyUserName =
      '/api/BenhNhan/Get_ListExServicebyUserName';
  static const Get_ListExSameServicebyUserName =
      '/api/BenhNhan/Get_ListExSameServicebyUserName';
  static const Get_ResultXNByRegid = '/api/BenhNhan/Get_ResultXNByRegid';
  static const Get_ListServiceResultXNByRegid =
      '/api/BenhNhan/Get_ListServiceResultXNByRegid';
  static const Get_ListServiceResultXNByRegid_Hir =
      '/api/BenhNhan/Get_ListServiceResultXNByRegid_Hir';
  static const Get_ResultXNByRegidHir = '/api/BenhNhan/Get_ResultXNByRegidHir';
  static const Get_SameServiceResultXNByRegid =
      '/api/BenhNhan/Get_SameServiceResultXNByRegid';
  static const Get_ResultKinhLacByRegid =
      '/api/BenhNhan/Get_ResultKinhLacByRegid';
  static const Get_ResultSameKinhLac = '/api/BenhNhan/Get_ResultSameKinhLac';
  static const Commit_ChiSoCoThe = '/api/BenhNhan/Commit_ChiSoCoThe';
  static const Get_ChiSoCoThe = '/api/BenhNhan/Get_ChiSoCoThe';
  static const Get_SER011 = '/api/BenhNhan/Get_SER011';
  static const Get_TES002 = '/api/BenhNhan/Get_TES002';
  static const Get_LAB001 = '/api/BenhNhan/Get_LAB001';
  static const Get_Sche002byUserDoctor =
      '/api/BenhNhan/Get_Sche002byUserDoctor';
  static const Get_ListExDateByPTNID = '/api/BenhNhan/Get_ListExDateByPTNID';
  static const Get_ListExServicebyPTNID =
      '/api/BenhNhan/Get_ListExServicebyPTNID';
  static const Get_ResultSameKinhLacByPTNID =
      '/api/BenhNhan/Get_ResultSameKinhLacByPTNID';
  static const Get_SameServiceResultXNByPTNID =
      '/api/BenhNhan/Get_SameServiceResultXNByPTNID';
  static const Get_ListExSameServicebyPTNID =
      '/api/BenhNhan/Get_ListExSameServicebyPTNID';
  static const Get_LisMepDate = '/api/BenhNhan/Get_LisMepDate';
  static const Get_LisMepDateAllDate = '/api/BenhNhan/Get_LisMepDateAllDate';
  static const Get_ListPTN = '/api/BenhNhan/Get_ListPTN';
  static const Get_ListPTNInDay_PhongMach =
      '/api/BenhNhan/Get_ListPTNInDay_PhongMach';
  static const Mock_UserforPatient = '/api/BenhNhan/Mock_UserforPatient';
  static const Check_AccountMapMobiFomes =
      '/api/BenhNhan/Check_AccountMapMobiFomes';
  static const SendOTP = '/api/BenhNhan/SendOTP';
  static const VerifyOTP = '/api/BenhNhan/VerifyOTP';
  static const UpdatePassword = '/api/BenhNhan/UpdatePassword';
  static const Mock_AccountMobiWithAccountFomes =
      '/api/BenhNhan/Mock_AccountMobiWithAccountFomes';
  // static const ActiveCreateAllAccount = '/api/BenhNhan/ActiveCreateAllAccount';
  static const ActiveCount = '/api/BenhNhan/ActiveCount';
}
