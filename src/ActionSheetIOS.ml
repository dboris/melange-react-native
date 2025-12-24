(** ActionSheetIOS - iOS-only action sheet *)

(** Options for showActionSheetWithOptions *)
external options :
  options:string array ->
  ?cancelButtonIndex:int ->
  ?destructiveButtonIndex:int ->
  ?anchor:int ->
  ?tintColor:Color.t ->
  ?cancelButtonTintColor:Color.t ->
  ?title:string ->
  ?message:string ->
  ?disabledButtonIndices:int array ->
  ?userInterfaceStyle:[ `light | `dark ] ->
  unit ->
  _ = "" [@@mel.obj]

(** Display an action sheet *)
external showActionSheetWithOptions : _ -> (int -> unit) -> unit = "showActionSheetWithOptions"
[@@mel.module "react-native"] [@@mel.scope "ActionSheetIOS"]

(** Options for showShareActionSheetWithOptions *)
external shareOptions :
  ?url:string ->
  ?message:string ->
  ?subject:string ->
  ?anchor:int ->
  ?excludedActivityTypes:string array ->
  unit ->
  _ = "" [@@mel.obj]

type shareError = { stack: string option }

(** Display a share sheet *)
external showShareActionSheetWithOptions :
  _ -> (shareError -> unit) -> (bool -> string -> unit) -> unit = "showShareActionSheetWithOptions"
[@@mel.module "react-native"] [@@mel.scope "ActionSheetIOS"]

(** Dismiss the currently displayed action sheet (if any) *)
external dismissActionSheet : unit -> unit = "dismissActionSheet"
[@@mel.module "react-native"] [@@mel.scope "ActionSheetIOS"]
