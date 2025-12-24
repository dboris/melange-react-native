(** InteractionManager - manage long-running work and animation interactions *)

type interactionHandle

type cancellable = {
  cancel: unit -> unit;
  done_: unit Js.Promise.t; [@mel.as "done"]
}

(** Schedule a function to run after all interactions have completed *)
external runAfterInteractions : (unit -> unit) -> cancellable = "runAfterInteractions"
[@@mel.module "react-native"] [@@mel.scope "InteractionManager"]

(** Create a handle to notify the manager that an interaction has started *)
external createInteractionHandle : unit -> interactionHandle = "createInteractionHandle"
[@@mel.module "react-native"] [@@mel.scope "InteractionManager"]

(** Clear the interaction handle when the interaction has completed *)
external clearInteractionHandle : interactionHandle -> unit = "clearInteractionHandle"
[@@mel.module "react-native"] [@@mel.scope "InteractionManager"]

(** Set the deadline for interactions (in ms) *)
external setDeadline : float -> unit = "setDeadline"
[@@mel.module "react-native"] [@@mel.scope "InteractionManager"]
