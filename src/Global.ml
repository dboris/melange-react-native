(** Global React Native variables and functions *)

(** __DEV__ - true in development mode *)
external __DEV__ : bool = "__DEV__"

(** HermesInternal - access to Hermes engine internals (if using Hermes) *)
external hermesInternal : < .. > Js.t option = "HermesInternal"
[@@mel.scope "global"]

(** Check if running in development mode *)
let isDev () = __DEV__

(** Check if Hermes engine is being used *)
let isHermes () =
  match hermesInternal with
  | Some _ -> true
  | None -> false
