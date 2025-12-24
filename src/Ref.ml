(** Ref type for React Native components *)

type 'element t

type 'element value_ref = 'element Js.nullable React.ref
type 'element callback_ref = 'element Js.nullable -> unit

external value : 'element value_ref -> 'element t = "%identity"
external callback : 'element callback_ref -> 'element t = "%identity"
