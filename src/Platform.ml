(** Platform module - detect current platform *)

type os = [ `ios | `android | `macos | `windows | `web ]

(** Current platform. Use with if/ternary expressions, not pattern matching,
    to allow Metro bundler to inline platform-specific code. *)
external os : os = "OS"
[@@mel.module "react-native"] [@@mel.scope "Platform"]

external version : int = "Version"
[@@mel.module "react-native"] [@@mel.scope "Platform"]

external isPad : bool = "isPad"
[@@mel.module "react-native"] [@@mel.scope "Platform"]

external isTV : bool = "isTV"
[@@mel.module "react-native"] [@@mel.scope "Platform"]

external isTesting : bool = "isTesting"
[@@mel.module "react-native"] [@@mel.scope "Platform"]

(** Select platform-specific values *)
external select : ios:'a -> android:'a -> ?web:'a -> ?default:'a -> unit -> 'a = "select"
[@@mel.module "react-native"] [@@mel.scope "Platform"]
