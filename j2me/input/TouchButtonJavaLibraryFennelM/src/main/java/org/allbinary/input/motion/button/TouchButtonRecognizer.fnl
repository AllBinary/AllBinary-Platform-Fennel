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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TouchButtonRecognizer {})
(tset package.loaded "org.allbinary.input.motion.button.TouchButtonRecognizer" TouchButtonRecognizer)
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
(var DownGameKeyEventHandler (java_lazy "org.allbinary.game.input.event.DownGameKeyEventHandler"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var UpGameKeyEventHandler (java_lazy "org.allbinary.game.input.event.UpGameKeyEventHandler"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var RectangleCollisionUtil (java_lazy "org.allbinary.math.RectangleCollisionUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicTouchInputFactory (java_lazy "org.allbinary.input.motion.button.BasicTouchInputFactory"))
(var CurrentlyPressedTouchButtonSingleton (java_lazy "org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton"))
(var MultitouchReleaseHelper (java_lazy "org.allbinary.input.motion.button.MultitouchReleaseHelper"))
(var ReleaseHelper (java_lazy "org.allbinary.input.motion.button.ReleaseHelper"))
(var TouchButton (java_lazy "org.allbinary.input.motion.button.TouchButton"))
(var TouchButtonFactory (java_lazy "org.allbinary.input.motion.button.TouchButtonFactory"))
(var TouchButtonInput (java_lazy "org.allbinary.input.motion.button.TouchButtonInput"))
(var TouchScreenFactory (java_lazy "org.allbinary.input.motion.button.TouchScreenFactory"))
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
(set TouchButtonRecognizer.__index TouchButtonRecognizer)
(set TouchButtonRecognizer.className "TouchButtonRecognizer")
(set TouchButtonRecognizer.javaClassName "org.allbinary.input.motion.button.TouchButtonRecognizer")
(fn TouchButtonRecognizer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.rectangleCollisionUtil (RectangleCollisionUtil.getInstance))
  (set self.upGameKeyEventHandler (UpGameKeyEventHandler.getInstance))
  (set self.downGameKeyEventHandler (DownGameKeyEventHandler.getInstance))
  (set self.lastPressedTouchButtonInput (. (BasicTouchInputFactory.getInstance) "NONE"))
  (set self.currentlyPressedTouchButtonSingleton (CurrentlyPressedTouchButtonSingleton.getInstance))
  (if (= self.releaseHelper nil)
    (do
      (set self.releaseHelper nil))))
(fn TouchButtonRecognizer._jinit [self]
  (TouchButtonRecognizer._init_fields self)
  (if (: (TouchScreenFactory.getInstance) "isMultiTouch")
    (do
      (set self.releaseHelper (MultitouchReleaseHelper.new self)))
    (do
      (set self.releaseHelper (ReleaseHelper.new self))))
  self)
(fn TouchButtonRecognizer.new [...]
  (var self (setmetatable {} TouchButtonRecognizer))
  (TouchButtonRecognizer._jinit self ...)
  self)
(fn TouchButtonRecognizer.processRelease [self touchButtonInput deviceId]
  (self.releaseHelper:release touchButtonInput deviceId)
  (var gameKeyEvent (touchButtonInput:getGameKeyEvent))
  (self.upGameKeyEventHandler:fireEvent gameKeyEvent)
  (: (self.upGameKeyEventHandler:getInstanceForDevice deviceId) "fireEvent" gameKeyEvent)
  (self.currentlyPressedTouchButtonSingleton:remove touchButtonInput)
  (values))
(fn TouchButtonRecognizer.releaseTouchButtonInput [self x y deviceId]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var touchButtonInput self.lastPressedTouchButtonInput)
  (if (self.currentlyPressedTouchButtonSingleton:contains touchButtonInput)
    (do
      (set self.lastPressedTouchButtonInput (. (BasicTouchInputFactory.getInstance) "NONE"))
      (self:processRelease touchButtonInput deviceId)
      (set jf_ret_12 true) (set jf_val_12 true))
    (do
      (var list_jf (: (TouchButtonFactory.getInstance) "getList"))
      (var rectangle nil)
      (var point nil)
      (var touchButton nil)
      (for [index (- (list_jf:size) 1) 0 (- 1) &until jf_ret_12]
        (set touchButton (. list_jf.objectArray (+ index 1)))
        (set rectangle (touchButton:getRectangle))
        (set point (rectangle:getPoint))
        (if (self.rectangleCollisionUtil:isInside (point:getX) (point:getY) (rectangle:getMaxX) (rectangle:getMaxY) x y)
          (do
            (set touchButtonInput (touchButton:getTouchButtonInput))
            (self:processRelease touchButtonInput deviceId)
            (set jf_ret_12 true) (set jf_val_12 true))))))
  (if jf_ret_12 jf_val_12
    (do
    false)))
(fn TouchButtonRecognizer.pressTouchButtonInput [self x y deviceId]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
  (var list_jf (: (TouchButtonFactory.getInstance) "getList"))
  (var rectangle nil)
  (var point nil)
  (var touchButton nil)
  (var touchButtonInput nil)
  (var gameKeyEvent nil)
  (for [index (- (list_jf:size) 1) 0 (- 1) &until jf_ret_14]
    (set touchButton (. list_jf.objectArray (+ index 1)))
    (set rectangle (touchButton:getRectangle))
    (set point (rectangle:getPoint))
    (if (self.rectangleCollisionUtil:isInside (point:getX) (point:getY) (rectangle:getMaxX) (rectangle:getMaxY) x y)
      (do
        (set touchButtonInput (touchButton:getTouchButtonInput))
        (if (not (pick-values 1 (self.currentlyPressedTouchButtonSingleton:contains touchButtonInput)))
          (do
            (self.releaseHelper:release touchButtonInput deviceId)
            (set self.lastPressedTouchButtonInput touchButtonInput)
            (self.currentlyPressedTouchButtonSingleton:add touchButtonInput)
            (set gameKeyEvent (touchButtonInput:getGameKeyEvent))
            (self.downGameKeyEventHandler:fireEvent gameKeyEvent)
            (: (self.downGameKeyEventHandler:getInstanceForDevice deviceId) "fireEvent" gameKeyEvent)))
        (set jf_ret_14 true) (set jf_val_14 true))))
  (if jf_ret_14 jf_val_14
    (do
    false)))
TouchButtonRecognizer

