import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter/services.dart';

class ReferralService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final Uuid _uuid = Uuid();
  static const platform = MethodChannel('android_intent_channel');

  Future<String> getReferralCode() async {
    return await _generateReferralCode();
  }

  Future<String> _generateReferralCode() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? existingCode = prefs.getString('referralCode');

    if (existingCode != null) {
      return existingCode;
    }

    String newCode = _uuid.v4().substring(0, 6).toUpperCase();
    prefs.setString('referralCode', newCode);
    return newCode;
  }

  Future<void> saveReferralData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? deviceId = prefs.getString('deviceId');

    if (deviceId == null) {
      deviceId = _uuid.v4();
      prefs.setString('deviceId', deviceId);
    }

    String referralCode = await _generateReferralCode();

    DocumentReference userRef = _firestore.collection('users').doc(deviceId);

    await userRef.set({
      'deviceId': deviceId,
      'referralCode': referralCode,
      'referralCount': 0,
    }, SetOptions(merge: true));
  }

  Future<String> generateReferralLink(String referralCode) async {
    return 'https://drawing-app-f806d.web.app/referral.html?ref=$referralCode';
  }

  /// NEW METHOD: For custom HTML intent-based deep linking
  Future<void> handleInitialIntent() async {
    try {
      final String? intentUri = await platform.invokeMethod('getIntentUri');
      if (intentUri != null && intentUri.contains("ref=")) {
        final uri = Uri.parse(intentUri);
        final code = uri.queryParameters["ref"];
        if (code != null) {
          await _saveReferral(code);
        }
      }
    } catch (e) {
      print("📱 Error reading intent: $e");
    }
  }

  
Future<bool> isRewardGiven() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getBool('rewardGiven') ?? false;
}

Future<void> checkAndRewardUser(String deviceId) async {
  DocumentReference userRef = _firestore.collection('users').doc(deviceId);
  DocumentSnapshot userSnapshot = await userRef.get();

  if (!userSnapshot.exists) return;

  Map<String, dynamic> userData = userSnapshot.data() as Map<String, dynamic>;
  int referralCount = userData['referralCount'] ?? 0;

  if (referralCount >= 1) {
    await userRef.update({'rewardGiven': true});
    
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('rewardGiven', true); // ✅ Save locally *after* success

    print("🎉 Reward granted to $deviceId");
  }
}


  Future<bool> hasCompletedReferrals() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? deviceId = prefs.getString('deviceId');
    if (deviceId == null) return false;

    DocumentSnapshot userSnapshot =
        await _firestore.collection('users').doc(deviceId).get();
    if (!userSnapshot.exists) return false;

    Map<String, dynamic> data = userSnapshot.data() as Map<String, dynamic>;
    int referralCount = data['referralCount'] ?? 0;

    return referralCount >= 1;
  }

  Future<void> _saveReferral(String referralCode) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? deviceId = prefs.getString('deviceId');
    if (deviceId == null) return;

    DocumentReference userRef = _firestore.collection('users').doc(deviceId);
    DocumentSnapshot userSnapshot = await userRef.get();

    if (!userSnapshot.exists) return;

    Map<String, dynamic> userData = userSnapshot.data() as Map<String, dynamic>;

    if (userData['referredBy'] == null) {
      await userRef.update({'referredBy': referralCode});

      QuerySnapshot referrerQuery = await _firestore
          .collection('users')
          .where('referralCode', isEqualTo: referralCode)
          .limit(1)
          .get();

      if (referrerQuery.docs.isNotEmpty) {
        DocumentReference referrerRef = referrerQuery.docs.first.reference;
        await referrerRef.update({
          'referralCount': FieldValue.increment(1),
        });

        await checkAndRewardUser(referrerQuery.docs.first.id);
      }
    }
  }
}
