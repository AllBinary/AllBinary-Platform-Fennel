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
;; package org.allbinary.game.state
(var GameStateFactory {})
(tset package.loaded "org.allbinary.game.state.GameStateFactory" GameStateFactory)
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
(set GameStateFactory.__index GameStateFactory)
(set GameStateFactory.className "GameStateFactory")
(set GameStateFactory.javaClassName "org.allbinary.game.state.GameStateFactory")
(fn GameStateFactory._init_fields [self]
  (set self.index 0)
  (set self.NO_GAME_STATE (self:createGameState "NO_GAME_STATE"))
  (set self.PLAYING_GAME_STATE (self:createGameState "PLAYING_GAME_STATE"))
  (set self.SHOW_END_RESULT_GAME_STATE (self:createGameState "SHOW_END_RESULT_GAME_STATE"))
  (set self.SHOW_HIGH_SCORE_GAME_STATE (self:createGameState "SHOW_HIGH_SCORE_GAME_STATE")))
(fn GameStateFactory.getInstance []
  (if (rawequal GameStateFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set GameStateFactory.instance_f (GameStateFactory.new))))
  GameStateFactory.instance_f)
(fn GameStateFactory._jinit [self]
  (GameStateFactory._init_fields self)
  self)
(fn GameStateFactory.new [...]
  (var self (setmetatable {} GameStateFactory))
  (GameStateFactory._jinit self ...)
  self)
(fn GameStateFactory.createGameState [self name]
  (GameState.new name ((fn []
      (var value self.index)
      (set self.index (+ value 1))
      value))))
(set GameStateFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
GameStateFactory

