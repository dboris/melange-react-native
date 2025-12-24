(** NativeEventEmitter - Event emitter for native modules *)

type t

type subscription = {
  remove: unit -> unit;
}

(** Create a new event emitter for a native module *)
external make : 'nativeModule -> t = "NativeEventEmitter"
[@@mel.module "react-native"] [@@mel.new]

(** Add a listener for an event *)
external addListener : t -> string -> ('a -> unit) -> subscription = "addListener"
[@@mel.send]

(** Remove all listeners for an event *)
external removeAllListeners : t -> string -> unit = "removeAllListeners"
[@@mel.send]

(** Get the listener count for an event *)
external listenerCount : t -> string -> int = "listenerCount"
[@@mel.send]
