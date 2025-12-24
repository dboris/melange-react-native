(** Linking API - deep linking and URL handling *)

(** Open a URL *)
external openURL : string -> unit Js.Promise.t = "openURL"
[@@mel.scope "Linking"] [@@mel.module "react-native"]

(** Check if a URL can be opened *)
external canOpenURL : string -> bool Js.Promise.t = "canOpenURL"
[@@mel.scope "Linking"] [@@mel.module "react-native"]

(** Get the URL that launched the app (if any) *)
external getInitialURL : unit -> string Js.Null.t Js.Promise.t = "getInitialURL"
[@@mel.scope "Linking"] [@@mel.module "react-native"]

(** Open the device settings *)
external openSettings : unit -> unit Js.Promise.t = "openSettings"
[@@mel.scope "Linking"] [@@mel.module "react-native"]

(** Android only: send an intent *)
external sendIntent : string -> unit = "sendIntent"
[@@mel.scope "Linking"] [@@mel.module "react-native"]

type urlEvent = {
  url: string;
}

type subscription

(** Add listener for URL events *)
external addEventListener : [ `url ] -> (urlEvent -> unit) -> subscription = "addEventListener"
[@@mel.scope "Linking"] [@@mel.module "react-native"]

(** Remove subscription *)
external removeSubscription : subscription -> unit = "remove" [@@mel.send]
