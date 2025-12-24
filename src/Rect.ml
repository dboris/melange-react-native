(** Rect type for edge insets and bounds *)

(** Edge insets / rect type *)
type t

(** Create edge insets with optional values *)
external make :
  ?left:float ->
  ?right:float ->
  ?top:float ->
  ?bottom:float ->
  unit ->
  t = "" [@@mel.obj]

(** Alias for View.edgeInsets compatibility *)
let edgeInsets = make
