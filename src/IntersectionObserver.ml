(** IntersectionObserver API for React Native

    Provides asynchronous observation of changes in intersection between
    a target element and an ancestor element or viewport.

    Note: This API is currently in Canary/Experimental channel in React Native.
    @since React Native 0.83
*)

(** DOMRectReadOnly representing element bounds *)
type domRectReadOnly = {
  x: float;
  y: float;
  width: float;
  height: float;
  top: float;
  right: float;
  bottom: float;
  left: float;
}

(** High resolution timestamp *)
type domHighResTimeStamp = float

(** Native element reference type *)
type element

(** IntersectionObserverEntry - describes intersection state at a moment in time *)
type intersectionObserverEntry = {
  boundingClientRect: domRectReadOnly;
  intersectionRatio: float;
  intersectionRect: domRectReadOnly;
  isIntersecting: bool;
  rnRootIntersectionRatio: float;  (** React Native specific *)
  rootBounds: domRectReadOnly Js.Nullable.t;
  target: element;
  time: domHighResTimeStamp;
}

(** Options for creating an IntersectionObserver *)
type intersectionObserverOptions

external intersectionObserverOptions :
  ?root:element Js.Nullable.t ->
  ?rootMargin:string ->
  ?threshold:float array ->
  ?rnRootThreshold:float array ->
  unit ->
  intersectionObserverOptions = "" [@@mel.obj]

(** IntersectionObserver instance *)
type t

(** Callback invoked when intersection changes *)
type callback = intersectionObserverEntry array -> t -> unit

(** Create a new IntersectionObserver with options *)
external make : callback -> intersectionObserverOptions -> t = "IntersectionObserver"
[@@mel.new]

(** Create a new IntersectionObserver with default options *)
external makeWithDefaults : callback -> t = "IntersectionObserver"
[@@mel.new]

(** The root element used for intersection testing *)
external root : t -> element Js.Nullable.t = "root" [@@mel.get]

(** The rootMargin string *)
external rootMargin : t -> string = "rootMargin" [@@mel.get]

(** Sorted array of thresholds *)
external thresholds : t -> float array = "thresholds" [@@mel.get]

(** React Native specific: thresholds relative to root area *)
external rnRootThresholds : t -> float array Js.Nullable.t = "rnRootThresholds" [@@mel.get]

(** Start observing a target element *)
external observe : t -> element -> unit = "observe" [@@mel.send]

(** Stop observing a target element *)
external unobserve : t -> element -> unit = "unobserve" [@@mel.send]

(** Stop observing all targets *)
external disconnect : t -> unit = "disconnect" [@@mel.send]

(** Get pending intersection entries *)
external takeRecords : t -> intersectionObserverEntry array = "takeRecords" [@@mel.send]
