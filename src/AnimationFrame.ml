(** AnimationFrame - requestAnimationFrame API *)

(** Request ID for cancellation *)
type requestID

(** Request an animation frame callback *)
external request : (float -> unit) -> requestID = "requestAnimationFrame"

(** Request with unit callback (no timestamp) *)
external requestSimple : (unit -> unit) -> requestID = "requestAnimationFrame"

(** Cancel a pending animation frame request *)
external cancel : requestID -> unit = "cancelAnimationFrame"
