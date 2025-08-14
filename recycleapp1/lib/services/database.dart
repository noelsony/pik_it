import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseMethods {
  Future addUserDetails(Map<String, dynamic> userInfoMap, String id) async {
    return await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .set(userInfoMap);
  }

  Future<QuerySnapshot> getUserbyemail(String email) async {
    return await FirebaseFirestore.instance
        .collection("users")
        .where("email", isEqualTo: email)
        .get();
  }

  Future addUserTrash(
    Map<String, dynamic> userInfoMap,
    String id,
    String trashid,
  ) async {
    return await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .collection("Trash")
        .doc(trashid)
        .set(userInfoMap);
  }

  Future addAdminTrash(Map<String, dynamic> userInfoMap, String id) async {
    return await FirebaseFirestore.instance
        .collection("Trash")
        .doc(id)
        .set(userInfoMap);
  }

  Future<Stream<QuerySnapshot>> getallTrash(String id) async {
    return await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .collection("Trash")
        .snapshots();
  }

  Future<Stream<QuerySnapshot>> getAdminTrash() async {
    return await FirebaseFirestore.instance.collection("Trash").snapshots();
  }

  Future deleteAdminTrash(String id) async {
    return await FirebaseFirestore.instance
        .collection("Trash")
        .doc(id)
        .delete();
  }

  Future deleteUserTrash(String id, String trashid) async {
    return await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .collection("Trash")
        .doc(trashid)
        .delete();
  }
    Future addUserWater(
    Map<String, dynamic> userInfoMap,
    String id,
    String waterid,
  ) async {
    return await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .collection("Water")
        .doc(waterid)
        .set(userInfoMap);
  }

  Future addAdminWater(Map<String, dynamic> userInfoMap, String id) async {
    return await FirebaseFirestore.instance
        .collection("Water")
        .doc(id)
        .set(userInfoMap);
  }

  Future<Stream<QuerySnapshot>> getallWater(String id) async {
    return await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .collection("Water")
        .snapshots();
  }

  Future<Stream<QuerySnapshot>> getAdminWater() async {
    return await FirebaseFirestore.instance.collection("Water").snapshots();
  }

  Future deleteAdminWater(String id) async {
    return await FirebaseFirestore.instance
        .collection("Water")
        .doc(id)
        .delete();
  }

  Future deleteUserWater(String id, String waterid) async {
    return await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .collection("Water")
        .doc(waterid)
        .delete();
  }
}