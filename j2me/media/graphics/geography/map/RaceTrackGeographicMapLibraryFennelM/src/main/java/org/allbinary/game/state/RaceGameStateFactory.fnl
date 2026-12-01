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
;; package org.allbinary.game.state
(var RaceGameStateFactory {})
(tset package.loaded "org.allbinary.game.state.RaceGameStateFactory" RaceGameStateFactory)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var GameState (java_lazy "org.allbinary.game.state.GameState"))
(var GameStateFactory (java_lazy "org.allbinary.game.state.GameStateFactory"))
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
(set RaceGameStateFactory.__index RaceGameStateFactory)
(set RaceGameStateFactory.className "RaceGameStateFactory")
(set RaceGameStateFactory.javaClassName "org.allbinary.game.state.RaceGameStateFactory")
(fn RaceGameStateFactory._init_fields [self]
  (set self.START_GAME_STATE (: (GameStateFactory.getInstance) "createGameState" "START_GAME_STATE"))
  (set self.YELLOW_LIGHT_GAME_STATE (: (GameStateFactory.getInstance) "createGameState" "YELLOW_LIGHT_GAME_STATE"))
  (set self.RED_LIGHT_GAME_STATE (: (GameStateFactory.getInstance) "createGameState" "RED_LIGHT_GAME_STATE")))
(fn RaceGameStateFactory._jinit [self]
  (RaceGameStateFactory._init_fields self)
  self)
(fn RaceGameStateFactory.new []
  (RaceGameStateFactory._jinit (setmetatable {} RaceGameStateFactory)))
(fn RaceGameStateFactory.getInstance []
  (if (rawequal RaceGameStateFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set RaceGameStateFactory.instance_f (RaceGameStateFactory.new))))
  RaceGameStateFactory.instance_f)
(set RaceGameStateFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
RaceGameStateFactory

