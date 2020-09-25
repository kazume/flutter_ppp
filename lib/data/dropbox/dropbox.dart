// import 'package:dropbox_client/dropbox_client.dart' as drop;
// import 'package:path_provider/path_provider.dart';
//
// class Dropbox {
//   static String accessToken;
//
//   // init dropbox client. (call only once!)
//   static Future<String> getAccessToken() async {
//     accessToken = await drop.Dropbox.getAccessToken();
//     return accessToken;
//   }
//
//   // this will run Dropbox app if possible, if not it will run authorization using a web browser.
//   static Future<bool> initDropbox() async => drop.Dropbox.init(
//         '3timesP',
//         '16xcce5apq4o88n',
//         'b3nyhclqes742bo',
//       );
//
//   static Future<bool> testDownload() async {
//     final tempDir = await getTemporaryDirectory();
//     final filepath = '${tempDir.path}/file.txt';
//     final result = await drop.Dropbox.download('/dropbox_file.txt', filepath,
//         (downloaded, total) {
//       print('progress $downloaded / $total');
//     });
//     print('download return type is ${result.runtimeType}');
//     print('and its value is $result');
//
//     return result == 1;
//   }
//
// //  static Future<void> loginWithAccessToken() async =>
// //      drop.Dropbox.authorizeWithAccessToken(accessToken);
//
// //  // unlink removes authorization
// //  static Future<void> testLogout() async => drop.Dropbox.unlink();
//
//   static Future<void> testLogin() async => await drop.Dropbox.authorize();
//
//   static Future<bool> testUpload(String pathToFile) async {
//     if (pathToFile?.isNotEmpty != true) {
//       return false;
//     }
//     final index = pathToFile.lastIndexOf('/');
//     final remoteFilename =
//         (index == -1) ? pathToFile : pathToFile.substring(index);
//
//     final result = await drop.Dropbox.upload(pathToFile, remoteFilename,
//         (uploaded, total) {
//       print('progress $uploaded / $total');
//     });
//     print('upload result type is ${result.runtimeType}');
//     print('and its value is $result');
//     return result == 1;
//   }
// }
