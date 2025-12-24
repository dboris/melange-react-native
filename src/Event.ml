(** Event types for React Native *)

(** Layout event data *)
type layoutEvent = {
  layout: < x: float; y: float; width: float; height: float > Js.t
}

(** Press event - used for touch handlers *)
type pressEvent

(** Scroll event *)
type scrollEvent

(** Text layout event *)
type textLayoutEvent

(** Target change event *)
type targetEvent

(** Content size change event *)
type contentSizeChangeEvent = {
  contentSize: < width: float; height: float > Js.t
}
