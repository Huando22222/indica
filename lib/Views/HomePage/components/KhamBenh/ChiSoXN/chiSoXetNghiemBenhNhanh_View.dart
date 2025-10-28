import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_charts/charts.dart' as charts;
import 'package:syncfusion_flutter_charts/charts.dart';

class chiSoXetNghiemBenhNhanh_View extends StatelessWidget {
  chiSoXetNghiemBenhNhanh_View({Key? key}) : super(key: key);
  final utils = CommonFunts();
  final indexSelectBoTamSoat = 0.obs;
  final lstBoTamSoat = [].obs;
  final lstKetQuaXetNghiem = [].obs;
  final lstSeries = <String>[].obs;
  final pageIndex = 1.obs;
  final pageCount = 0.obs;
  get_BoXetNghiem() async {
    Patient_Controler kbCltr = Get.find();
    indexSelectBoTamSoat.value = 0;
    var res = await kbCltr.Get_BoTamSoat();
    if (res.Succeeded) {
      lstBoTamSoat.value = CommonFunts.TolowerAllkeys(res.Data as List);
      if (lstBoTamSoat.length > 0)
        get_KetquaXetNghiem(lstBoTamSoat[0]['kitid']);
    }
  }

  // get_ChiTietBoXetNghiem(String kitid) async {
  //   Patient_Controler kbCltr = Get.find();

  //   var res = await kbCltr.Get_ChiTietBoTamSoat(kitid: kitid);
  //   if (res.Succeeded) {
  //     var lstChiTiet = CommonFunts.TolowerAllkeys(res.Data as List);
  //   }
  // }

  get_KetquaXetNghiem(String kitid) async {
    Patient_Controler kbCltr = Get.find();
    lstKetQuaXetNghiem.value = [];
    var res = await kbCltr.Get_KetQuaXetNghiem(
        pageIndex: pageIndex.value, kitid: kitid);
    if (res.Succeeded) {
      lstKetQuaXetNghiem.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
      pageCount.value = lstKetQuaXetNghiem[0]['pages'];

      //CommonFunts.TolowerAllkeys(res.Data as List);
      lstSeries.clear();
      for (var i = 0; i < lstKetQuaXetNghiem.length; i++) {
        for (String key in (lstKetQuaXetNghiem[i].keys)) {
          if (!lstSeries.contains(key) &&
              key != 'created_at' &&
              key != 'pages') {
            lstSeries.add(key);
          }
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    get_BoXetNghiem();
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Chỉ số xét nghiệm",
            style: CommonConsts.TextStyle_Font01.copyWith(color: Colors.white),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          reverse: true,
          child: Container(
            height: Get.height - 80,
            child: Column(
              children: [
                panel_NhomTamSoat(),
                _panelPaging(),
                Expanded(
                  child: panel_ChartTamSoat(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  charts.SplineSeries<chisoXn, String> itemSeries(
      {required String serieName,
      required keySeries,
      required bool Visible,
      required List<dynamic> data}) {
    List<chisoXn> dataSource = [];
    for (int i = 0; i < data.length; i++) {
      chisoXn csct = chisoXn(
          CommonFunts.toDateTime(data[i]['created_at'].toString(),
              formatDate: 'dd-MM-yy'),
          utils.convertToDouble(data[i][serieName]));
      //print(csct);
      dataSource.add(csct);
    }
    return charts.SplineSeries<chisoXn, String>(
        // isVisible: Visible,
        name: serieName,
        dataSource: dataSource,
        xValueMapper: (chisoXn csct, _) => csct.lanDo,
        yValueMapper: (chisoXn csct, _) => csct.chiSo,
        markerSettings: charts.MarkerSettings(
            isVisible: true,
            height: 6,
            width: 6,
            shape: charts.DataMarkerType.circle,
            borderWidth: 3,
            borderColor: Colors.red),
        dataLabelSettings: charts.DataLabelSettings(isVisible: true));
  }

  Widget panel_NhomTamSoat() {
    return Container(
      height: Get.height * 0.4,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              padding: const EdgeInsets.only(left: 10),
              height: 40,
              decoration: CommonConsts.decorPanelGroupKhamBenh(),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Nhóm tầm soát',
                    style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                        color: CommonConsts.prkColor, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
              child: Obx(() => ListView.builder(
                  itemCount: lstBoTamSoat.length,
                  itemBuilder: (context, index) {
                    return Obx(
                        () => itemNhomTamSoat(lstBoTamSoat[index], index));
                  })))
        ],
      ),
    );
  }

  Widget _panelPaging() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
          height: 35,
          decoration: CommonConsts.decorPanelFunctionTop(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlinedButton(
                  style: OutlinedButton.styleFrom(side: BorderSide.none),
                  onPressed: () {
                    if (pageIndex.value > 1) {
                      pageIndex.value = pageIndex.value - 1;
                      get_KetquaXetNghiem(
                          lstBoTamSoat[indexSelectBoTamSoat.value]['kitid']);
                    }
                  },
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Colors.blue,
                  )),
              Obx(() => Text(
                    'Trang ' +
                        pageIndex.value.toString() +
                        '/' +
                        pageCount.value.toString(),
                    style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                        color: CommonConsts.prkColor),
                  )),
              OutlinedButton(
                  style: OutlinedButton.styleFrom(side: BorderSide.none),
                  onPressed: () {
                    if (pageIndex.value < pageCount.value) {
                      pageIndex.value = pageIndex.value + 1;
                      get_KetquaXetNghiem(
                          lstBoTamSoat[indexSelectBoTamSoat.value]['kitid']);
                    }
                  },
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.blue,
                  ))
            ],
          )),
    );
  }

  Widget panel_ChartTamSoat() {
    return Obx(() => Container(
          // color: Colors.red,
          child: charts.SfCartesianChart(
              series: <charts.CartesianSeries>[
                for (int i = 0; i < lstSeries.length; i++)
                  itemSeries(
                      serieName: lstSeries[i],
                      keySeries: lstSeries[i],
                      Visible: true,
                      data: lstKetQuaXetNghiem)
              ],
              //primaryXAxis: charts.NumericAxis(isVisible: false),
              primaryXAxis: CategoryAxis(),
              //primaryYAxis: charts.NumericAxis(isVisible: false),
              legend: charts.Legend(
                  isVisible: true, position: charts.LegendPosition.bottom)),
        ));
  }

  ListTile itemNhomTamSoat(dynamic item, int index) {
    return ListTile(
      onTap: () {
        indexSelectBoTamSoat.value = index;
        pageIndex.value = 1;
        get_KetquaXetNghiem(item["kitid"]);
      },
      selected: (index == indexSelectBoTamSoat.value),
      title: Text(
        item['kitname'],
        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
            color: (index == indexSelectBoTamSoat.value)
                ? Colors.green
                : CommonConsts.prkColor),
      ),
      // trailing: IconButton(
      //     icon: Icon(
      //       Icons.view_headline_rounded,
      //       color: CommonConsts.prkColor,
      //     ),
      //     onPressed: () {}),
    );
  }
}

class chisoXn {
  final String lanDo;
  final double chiSo;
  chisoXn(this.lanDo, this.chiSo);
}
