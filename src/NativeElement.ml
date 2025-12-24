(** Native element type for React Native components *)

type element

type ref = element Ref.t

include NativeMethods.Make (struct
  type t = element
end)
