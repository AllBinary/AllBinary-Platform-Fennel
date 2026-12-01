;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.game
(var PlayerTypesFactory {})
(tset package.loaded "org.allbinary.game.PlayerTypesFactory" PlayerTypesFactory)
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
(var PlayerType (java_lazy "org.allbinary.game.PlayerType"))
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
(set PlayerTypesFactory.__index PlayerTypesFactory)
(set PlayerTypesFactory.className "PlayerTypesFactory")
(set PlayerTypesFactory.javaClassName "org.allbinary.game.PlayerTypesFactory")
(fn PlayerTypesFactory._init_fields [self]
  (set self.PLAYER_TYPE_ONE (PlayerType.new "Player Type One" 0))
  (set self.PLAYER_TYPE_TWO (PlayerType.new "Player Type Two" 1))
  (set self.PLAYER_TYPE_THREE (PlayerType.new "Player Type Three" 2)))
(fn PlayerTypesFactory._jinit [self]
  (PlayerTypesFactory._init_fields self)
  self)
(fn PlayerTypesFactory.new []
  (PlayerTypesFactory._jinit (setmetatable {} PlayerTypesFactory)))
(fn PlayerTypesFactory.getInstance []
  PlayerTypesFactory.SINGLETON)
(set PlayerTypesFactory.SINGLETON (PlayerTypesFactory.new))
PlayerTypesFactory

