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
(var GamePersistanceStrings {})
(tset package.loaded "org.allbinary.game.configuration.persistance.GamePersistanceStrings" GamePersistanceStrings)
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
(set GamePersistanceStrings.__index GamePersistanceStrings)
(set GamePersistanceStrings.className "GamePersistanceStrings")
(set GamePersistanceStrings.javaClassName "org.allbinary.game.configuration.persistance.GamePersistanceStrings")
(fn GamePersistanceStrings._init_fields [self]
  (set self.SAVED_GAME_RECORD_ID "_SG")
  (set self.SAVED_GAME_CONFIGURATION_RECORD_ID "_SGC")
  (set self.DEFAULT_INPUT_MAPPING_RECORD_ID "_DIM")
  (set self.SAVED_INPUT_CONFIGURATION_RECORD_ID "_SIC"))
(fn GamePersistanceStrings._jinit [self]
  (GamePersistanceStrings._init_fields self)
  self)
(fn GamePersistanceStrings.new []
  (GamePersistanceStrings._jinit (setmetatable {} GamePersistanceStrings)))
(fn GamePersistanceStrings.getInstance []
  GamePersistanceStrings.instance_f)
(set GamePersistanceStrings.instance_f (GamePersistanceStrings.new))
GamePersistanceStrings

