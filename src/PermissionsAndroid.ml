(** PermissionsAndroid - Android runtime permissions *)

(** Permission strings *)
type permission = string

let readCalendar = "android.permission.READ_CALENDAR"
let writeCalendar = "android.permission.WRITE_CALENDAR"
let camera = "android.permission.CAMERA"
let readContacts = "android.permission.READ_CONTACTS"
let writeContacts = "android.permission.WRITE_CONTACTS"
let getAccounts = "android.permission.GET_ACCOUNTS"
let accessFineLocation = "android.permission.ACCESS_FINE_LOCATION"
let accessCoarseLocation = "android.permission.ACCESS_COARSE_LOCATION"
let accessBackgroundLocation = "android.permission.ACCESS_BACKGROUND_LOCATION"
let recordAudio = "android.permission.RECORD_AUDIO"
let readPhoneState = "android.permission.READ_PHONE_STATE"
let callPhone = "android.permission.CALL_PHONE"
let readCallLog = "android.permission.READ_CALL_LOG"
let writeCallLog = "android.permission.WRITE_CALL_LOG"
let addVoicemail = "com.android.voicemail.permission.ADD_VOICEMAIL"
let useSip = "android.permission.USE_SIP"
let processOutgoingCalls = "android.permission.PROCESS_OUTGOING_CALLS"
let bodySensors = "android.permission.BODY_SENSORS"
let sendSms = "android.permission.SEND_SMS"
let receiveSms = "android.permission.RECEIVE_SMS"
let readSms = "android.permission.READ_SMS"
let receiveWapPush = "android.permission.RECEIVE_WAP_PUSH"
let receiveMms = "android.permission.RECEIVE_MMS"
let readExternalStorage = "android.permission.READ_EXTERNAL_STORAGE"
let writeExternalStorage = "android.permission.WRITE_EXTERNAL_STORAGE"
let bluetoothConnect = "android.permission.BLUETOOTH_CONNECT"
let bluetoothScan = "android.permission.BLUETOOTH_SCAN"
let bluetoothAdvertise = "android.permission.BLUETOOTH_ADVERTISE"
let accessMediaLocation = "android.permission.ACCESS_MEDIA_LOCATION"
let acceptHandover = "android.permission.ACCEPT_HANDOVER"
let activityRecognition = "android.permission.ACTIVITY_RECOGNITION"
let answerPhoneCalls = "android.permission.ANSWER_PHONE_CALLS"
let readPhoneNumbers = "android.permission.READ_PHONE_NUMBERS"
let uwbRanging = "android.permission.UWB_RANGING"
let postNotifications = "android.permission.POST_NOTIFICATIONS"
let nearbyWifiDevices = "android.permission.NEARBY_WIFI_DEVICES"
let readMediaImages = "android.permission.READ_MEDIA_IMAGES"
let readMediaVideo = "android.permission.READ_MEDIA_VIDEO"
let readMediaAudio = "android.permission.READ_MEDIA_AUDIO"

(** Result of permission request *)
type result = string

let granted = "granted"
let denied = "denied"
let neverAskAgain = "never_ask_again"

(** Check if permission has been granted *)
external check : permission -> bool Js.Promise.t = "check"
[@@mel.module "react-native"] [@@mel.scope "PermissionsAndroid"]

(** Request a permission *)
external request : permission -> ?rationale:< title: string; message: string; buttonPositive: string; buttonNegative: string option; buttonNeutral: string option > -> unit -> result Js.Promise.t = "request"
[@@mel.module "react-native"] [@@mel.scope "PermissionsAndroid"]

(** Request multiple permissions *)
external requestMultiple : permission array -> < .. > Js.Promise.t = "requestMultiple"
[@@mel.module "react-native"] [@@mel.scope "PermissionsAndroid"]
