import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  static const SHARED_PREF_NAME = "mypreferences";
  static const KEY_S_ID = "s_id";
  static const KEY_ID = "staff_id";
  static const KEY_DIV = "division_name";
  static const KEY_DIV_ID = "division_id";
  static const KEY_STAT = "station_name";
  static const KEY_STAT_ID = "station_id";
  static const KEY_REG = "region_name";
  static const KEY_REG_ID = "region_id";
  static const KEY_USER = "user_role";
  static const KEY_ID_HR = "id_hr";
  static const KEY_NAME = "firstname";

  static SharedPreferences? _preferences;

  SharedPref._();

  static Future<void> initialize() async {
    _preferences = await SharedPreferences.getInstance();
  }

  static Future<SharedPref> getInstance() async {
    if (_preferences == null) {
      await initialize();
    }
    return SharedPref._();
  }

  Future<void> storeSId(String sId) async {
    await _preferences?.setString(KEY_S_ID, sId);
  }

  String? getSId() {
    return _preferences?.getString(KEY_S_ID);
  }

  Future<void> storeStaff(String staffId) async {
    await _preferences?.setString(KEY_ID, staffId);
  }

  String? getStaff() {
    return _preferences?.getString(KEY_ID);
  }

  Future<void> storeDivision(String division) async {
    await _preferences?.setString(KEY_DIV, division);
  }

  String? getDivision() {
    return _preferences?.getString(KEY_DIV);
  }

  Future<void> storeDivisionID(String divisionID) async {
    await _preferences?.setString(KEY_DIV_ID, divisionID);
  }

  String? getDivisionID() {
    return _preferences?.getString(KEY_DIV_ID);
  }

  Future<void> storeStation(String station) async {
    await _preferences?.setString(KEY_STAT, station);
  }

  String? getStation() {
    return _preferences?.getString(KEY_STAT);
  }

  Future<void> storeStationID(String stationID) async {
    await _preferences?.setString(KEY_STAT_ID, stationID);
  }

  String? getStationID() {
    return _preferences?.getString(KEY_STAT_ID);
  }

  Future<void> storeRegion(String region) async {
    await _preferences?.setString(KEY_REG, region);
  }

  String? getRegion() {
    return _preferences?.getString(KEY_REG);
  }

  Future<void> storeRegionID(String regionID) async {
    await _preferences?.setString(KEY_REG_ID, regionID);
  }

  String? getRegionID() {
    return _preferences?.getString(KEY_REG_ID);
  }

  Future<void> storeUserRole(String userRole) async {
    await _preferences?.setString(KEY_USER, userRole);
  }

  String? getuserRole() {
    return _preferences?.getString(KEY_USER);
  }

  Future<void> storeIdHr(String idHr) async {
    await _preferences?.setString(KEY_ID_HR, idHr);
  }

  String? getIdHr() {
    return _preferences?.getString(KEY_ID_HR);
  }


  Future<void> storeName(String name) async {
    await _preferences?.setString(KEY_NAME, name);
  }

  String? getName() {
    return _preferences?.getString(KEY_NAME);
  }

}



