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
(var IntermissionFactory {})
(tset package.loaded "org.allbinary.game.IntermissionFactory" IntermissionFactory)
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
(set IntermissionFactory.__index IntermissionFactory)
(set IntermissionFactory.className "IntermissionFactory")
(set IntermissionFactory.javaClassName "org.allbinary.game.IntermissionFactory")
(fn IntermissionFactory._init_fields [self]
  (set self.START_LEVEL_INTERMISSION_GAME_STATE (: (GameStateFactory.getInstance) "createGameState" "START_LEVEL_INTERMISSION_GAME_STATE"))
  (set self.WAIT_LEVEL_INTERMISSION_GAME_STATE (: (GameStateFactory.getInstance) "createGameState" "WAIT_LEVEL_INTERMISSION_GAME_STATE"))
  (set self.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE (: (GameStateFactory.getInstance) "createGameState" "SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE"))
  (set self.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE (: (GameStateFactory.getInstance) "createGameState" "SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE")))
(fn IntermissionFactory._jinit [self]
  (IntermissionFactory._init_fields self)
  self)
(fn IntermissionFactory.new []
  (IntermissionFactory._jinit (setmetatable {} IntermissionFactory)))
(fn IntermissionFactory.getInstance []
  IntermissionFactory.instance_f)
(set IntermissionFactory.instance_f (IntermissionFactory.new))
IntermissionFactory

