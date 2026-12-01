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
(var GameStrings {})
(tset package.loaded "org.allbinary.game.GameStrings" GameStrings)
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
(set GameStrings.__index GameStrings)
(set GameStrings.className "GameStrings")
(set GameStrings.javaClassName "org.allbinary.game.GameStrings")
(fn GameStrings._init_fields [self]
  (set self.PROCESS_TICK "processTick")
  (set self.ON_GAME_INITIALIZED "onGameInitialized")
  (set self.UPDATESURFACE "updateSurface")
  (set self.ON_SET_DISPLAYABLE "onSetDisplayable")
  (set self.UNPAUSE "unPause")
  (set self.TOGGLE_MENU "toggleMenu")
  (set self.SET_GAME_OVER "setGameOver")
  (set self.GAME_STATE "Game State: ")
  (set self.SET_GAME_STATE "setGameState")
  (set self.STOP_GAME_CANVAS_RUNNABLE_INTERFACE "stopGameCanvasRunnableInterface"))
(fn GameStrings._jinit [self]
  (GameStrings._init_fields self)
  self)
(fn GameStrings.new []
  (GameStrings._jinit (setmetatable {} GameStrings)))
(fn GameStrings.getInstance []
  GameStrings.instance_f)
(set GameStrings.instance_f (GameStrings.new))
GameStrings

