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
;; package org.allbinary.game.input
(var GameInputStrings {})
(tset package.loaded "org.allbinary.game.input.GameInputStrings" GameInputStrings)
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
(set GameInputStrings.__index GameInputStrings)
(set GameInputStrings.className "GameInputStrings")
(set GameInputStrings.javaClassName "org.allbinary.game.input.GameInputStrings")
(fn GameInputStrings._init_fields [self]
  (set self.PROCESS_INPUT "processInput")
  (set self.KEY_PRESSED "keyPressed")
  (set self.KEY_RELEASED "keyReleased")
  (set self.KEY_REPEATED "keyRepeated")
  (set self.ON_PRESS_GAME_KEY "onPressGameKeyEvent")
  (set self.ON_DOWN_GAME_KEY "onDownGameKeyEvent")
  (set self.ON_UP_GAME_KEY "onUpGameKeyEvent")
  (set self.NO_KEY "Key Code Not Mapped For Game: ")
  (set self.ADD_KEY_EVENT "addGameKeyEvent")
  (set self.REMOVE_KEY_EVENT "removeGameKeyEvent")
  (set self.STRAFE_LEFT "strafeLeft")
  (set self.STRAFE_RIGHT "strafeRight")
  (set self.PROCESS_MOTION_INPUT "processMotionInput")
  (set self.UDPATE_CURRENT_TOUCH_INPUT_FACTORY "updateCurrentTouchInputFactory")
  (set self.ENABLE_PLAYER_GAME_INPUTS "Enabling PlayerGameInputs: ")
  (set self.ENABLE_PLAYER_GAME_INPUT "Enabling PlayerGameInput: "))
(fn GameInputStrings._jinit [self]
  (GameInputStrings._init_fields self)
  self)
(fn GameInputStrings.new []
  (GameInputStrings._jinit (setmetatable {} GameInputStrings)))
(fn GameInputStrings.getInstance []
  GameInputStrings.instance_f)
(set GameInputStrings.instance_f (GameInputStrings.new))
GameInputStrings

