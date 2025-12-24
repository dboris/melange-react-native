(** Native methods available on React Native components *)

module type T = sig
  type t
end

module Make (E : T) = struct
  external find_node_handle : E.t -> NativeTypes.node_handle = "findNodeHandle"
  [@@mel.module "react-native"]

  external set_native_props : E.t -> < .. > Js.t -> unit = "setNativeProps"
  [@@mel.send]

  external focus : E.t -> unit = "focus" [@@mel.send]
  external blur : E.t -> unit = "blur" [@@mel.send]

  external measure :
    E.t ->
    (x:float -> y:float -> width:float -> height:float -> pageX:float -> pageY:float -> unit) ->
    unit = "measure"
  [@@mel.send]

  external measure_in_window :
    E.t -> (x:float -> y:float -> width:float -> height:float -> unit) -> unit
    = "measureInWindow"
  [@@mel.send]

  external measure_layout :
    E.t ->
    relative_to_native_node:NativeTypes.node_handle ->
    on_success:(left:float -> top:float -> width:float -> height:float -> unit) ->
    on_fail:(unit -> unit) ->
    unit = "measureLayout"
  [@@mel.send]
end
