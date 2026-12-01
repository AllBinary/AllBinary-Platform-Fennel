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
;; package org.allbinary.input.motion.button
(var ReleaseHelper {})
(tset package.loaded "org.allbinary.input.motion.button.ReleaseHelper" ReleaseHelper)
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
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var TouchButtonInput (java_lazy "org.allbinary.input.motion.button.TouchButtonInput"))
(var TouchButtonRecognizer (java_lazy "org.allbinary.input.motion.button.TouchButtonRecognizer"))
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
(set ReleaseHelper.__index ReleaseHelper)
(set ReleaseHelper.className "ReleaseHelper")
(set ReleaseHelper.javaClassName "org.allbinary.input.motion.button.ReleaseHelper")
(fn ReleaseHelper._init_fields [self]
  (if (= self.touchButtonRecognizer nil)
    (do
      (set self.touchButtonRecognizer nil))))
(fn ReleaseHelper._jinit [self touchButtonRecognizer]
  (ReleaseHelper._init_fields self)
  (set self.touchButtonRecognizer touchButtonRecognizer)
  self)
(fn ReleaseHelper.new [...]
  (var self (setmetatable {} ReleaseHelper))
  (ReleaseHelper._jinit self ...)
  self)
(fn ReleaseHelper.release [self touchButtonInput deviceId]
  (var nextTouchButtonInput nil)
  (var gameKeyEvent nil)
  (for [index (- (self.touchButtonRecognizer.currentlyPressedTouchButtonSingleton:size) 1) 0 (- 1)]
    (set nextTouchButtonInput (self.touchButtonRecognizer.currentlyPressedTouchButtonSingleton:get index))
    (set gameKeyEvent (nextTouchButtonInput:getGameKeyEvent))
    (self.touchButtonRecognizer.upGameKeyEventHandler:fireEvent gameKeyEvent)
    (: (self.touchButtonRecognizer.upGameKeyEventHandler:getInstanceForDevice deviceId) "fireEvent" gameKeyEvent)
    (self.touchButtonRecognizer.currentlyPressedTouchButtonSingleton:removeAt index)))
ReleaseHelper

