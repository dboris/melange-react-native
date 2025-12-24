(** PerformanceObserver API for React Native

    Observes performance measurement events and notifies via callback.
    Based on W3C Performance Timeline Level 2.

    @since React Native 0.82
*)

(** Performance entry from observation *)
type performanceEntry = Performance.performanceEntry

(** List of performance entries *)
type performanceObserverEntryList

(** Get all entries from the list *)
external getEntries : performanceObserverEntryList -> performanceEntry array = "getEntries" [@@mel.send]

(** Get entries by type *)
external getEntriesByType : performanceObserverEntryList -> string -> performanceEntry array = "getEntriesByType" [@@mel.send]

(** Get entries by name *)
external getEntriesByName : performanceObserverEntryList -> string -> performanceEntry array = "getEntriesByName" [@@mel.send]

(** PerformanceObserver instance *)
type t

(** Callback invoked when performance entries are recorded *)
type callback = performanceObserverEntryList -> t -> unit

(** Options for observe() *)
type observeOptions

external observeOptions :
  ?entryTypes:string array ->
  ?type_:string ->
  ?buffered:bool ->
  unit ->
  observeOptions = "" [@@mel.obj]

(** Create a new PerformanceObserver *)
external make : callback -> t = "PerformanceObserver" [@@mel.new]

(** Start observing performance entries *)
external observe : t -> observeOptions -> unit = "observe" [@@mel.send]

(** Stop observing *)
external disconnect : t -> unit = "disconnect" [@@mel.send]

(** Get pending entries and clear buffer *)
external takeRecords : t -> performanceEntry array = "takeRecords" [@@mel.send]

(** Get list of supported entry types *)
external supportedEntryTypes : string array = "supportedEntryTypes"
[@@mel.scope "PerformanceObserver"]
