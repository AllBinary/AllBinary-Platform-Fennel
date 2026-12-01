;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.game.configuration.persistance
(var PersistanceStrings {})
(tset package.loaded "org.allbinary.game.configuration.persistance.PersistanceStrings" PersistanceStrings)
(require "java.lang.String")
(fn java_lazy [name]
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set PersistanceStrings.__index PersistanceStrings)
(set PersistanceStrings.className "PersistanceStrings")
(set PersistanceStrings.javaClassName "org.allbinary.game.configuration.persistance.PersistanceStrings")
(fn PersistanceStrings._init_fields [self]
  (set self.SAVING "Saving: ")
  (set self.NUMBER_OF_RECORDS "Number of records: ")
  (set self.LOADING_ID "Loading data with id: ")
  (set self.LOAD_ALL "loadAll")
  (set self.DELETING_WITH_ID "Deleting data with id: ")
  (set self.CLOSING_RECORDSTORE "Closing RecordStore")
  (set self.NOT_SAVING "Not Saving: ")
  (set self.ERROR_LOADING "Error Loading gameActionInput: ")
  (set self.ERROR_LOADING_ID "Error Loading id: ")
  (set self.ID " id: ")
  (set self.GAME_ACTION_INPUT " GameActionInput: "))
(fn PersistanceStrings._jinit [self]
  (PersistanceStrings._init_fields self)
  self)
(fn PersistanceStrings.new []
  (PersistanceStrings._jinit (setmetatable {} PersistanceStrings)))
(fn PersistanceStrings.getInstance []
  PersistanceStrings.instance_f)
(set PersistanceStrings.instance_f (PersistanceStrings.new))
PersistanceStrings

