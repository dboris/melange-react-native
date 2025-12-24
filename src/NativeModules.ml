(** NativeModules - access to native modules *)

(** Dictionary of all native modules *)
external nativeModules : 'a Js.Dict.t = "NativeModules"
[@@mel.module "react-native"]

(** Get a specific native module by name *)
let get name = Js.Dict.get nativeModules name

(** Require a native component by name *)
external requireNativeComponent :
  string -> 'props React.component = "requireNativeComponent"
[@@mel.module "react-native"]
