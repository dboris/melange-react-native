(** UIManager - low-level UI management *)

(** Popup menu action types *)
type popupAction

external popupItemSelected : popupAction = "itemSelected"
[@@mel.module "react-native"] [@@mel.scope "UIManager", "PopupMenu"]

external popupDismissed : popupAction = "dismissed"
[@@mel.module "react-native"] [@@mel.scope "UIManager", "PopupMenu"]

(** Enable layout animations experimentally (Android) *)
external setLayoutAnimationEnabledExperimental : (bool -> unit) option = "setLayoutAnimationEnabledExperimental"
[@@mel.module "react-native"] [@@mel.scope "UIManager"]

(** Helper to safely enable layout animations on Android *)
let enableLayoutAnimations enabled =
  match setLayoutAnimationEnabledExperimental with
  | Some fn -> fn enabled
  | None -> ()

(** Set JS responder for a view *)
external setJSResponder : int -> bool -> unit = "setJSResponder"
[@@mel.module "react-native"] [@@mel.scope "UIManager"]

(** Clear JS responder *)
external clearJSResponder : unit -> unit = "clearJSResponder"
[@@mel.module "react-native"] [@@mel.scope "UIManager"]

(** Measure a view's layout *)
external measure :
  int ->
  (float -> float -> float -> float -> float -> float -> unit) ->
  unit = "measure"
[@@mel.module "react-native"] [@@mel.scope "UIManager"]

(** Measure a view in window coordinates *)
external measureInWindow :
  int ->
  (float -> float -> float -> float -> unit) ->
  unit = "measureInWindow"
[@@mel.module "react-native"] [@@mel.scope "UIManager"]

(** Measure layout relative to ancestor *)
external measureLayout :
  int ->
  int ->
  (unit -> unit) ->
  (float -> float -> float -> float -> unit) ->
  unit = "measureLayout"
[@@mel.module "react-native"] [@@mel.scope "UIManager"]
