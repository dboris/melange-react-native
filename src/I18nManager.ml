(** I18nManager - RTL layout support *)

(** Get the constants *)
external getConstants : unit -> < isRTL: bool; doLeftAndRightSwapInRTL: bool; localeIdentifier: string Js.Nullable.t > = "getConstants"
[@@mel.module "react-native"] [@@mel.scope "I18nManager"]

(** Whether the app is currently running in RTL mode *)
external isRTL : bool = "isRTL"
[@@mel.module "react-native"] [@@mel.scope "I18nManager"]

(** Whether left and right styles are swapped in RTL mode *)
external doLeftAndRightSwapInRTL : bool = "doLeftAndRightSwapInRTL"
[@@mel.module "react-native"] [@@mel.scope "I18nManager"]

(** Allow RTL layout *)
external allowRTL : bool -> unit = "allowRTL"
[@@mel.module "react-native"] [@@mel.scope "I18nManager"]

(** Force RTL layout *)
external forceRTL : bool -> unit = "forceRTL"
[@@mel.module "react-native"] [@@mel.scope "I18nManager"]

(** Swap left and right in RTL mode *)
external swapLeftAndRightInRTL : bool -> unit = "swapLeftAndRightInRTL"
[@@mel.module "react-native"] [@@mel.scope "I18nManager"]
