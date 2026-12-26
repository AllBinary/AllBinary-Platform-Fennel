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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicTouchInputFactory (java_lazy "org.allbinary.input.motion.button.BasicTouchInputFactory"))
(var CurrentlyPressedTouchButtonSingleton (java_lazy "org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton"))
(var MultitouchReleaseHelper (java_lazy "org.allbinary.input.motion.button.MultitouchReleaseHelper"))
(var ReleaseHelper (java_lazy "org.allbinary.input.motion.button.ReleaseHelper"))
(var TouchButton (java_lazy "org.allbinary.input.motion.button.TouchButton"))
(var TouchButtonFactory (java_lazy "org.allbinary.input.motion.button.TouchButtonFactory"))
(var TouchButtonInput (java_lazy "org.allbinary.input.motion.button.TouchButtonInput"))
(var TouchScreenFactory (java_lazy "org.allbinary.input.motion.button.TouchScreenFactory"))
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set TouchButtonRecognizer.__index TouchButtonRecognizer)
(set TouchButtonRecognizer.className "TouchButtonRecognizer")
(set TouchButtonRecognizer.javaClassName "org.allbinary.input.motion.button.TouchButtonRecognizer")
(fn TouchButtonRecognizer._init_fields [self]
  (set self.lockObject_pTouchButtonRecognizer (SynchObject.new))
  (set self.logUtil (LogUtil.getInstance))
  (set self.rectangleCollisionUtil_pTouchButtonRecognizer (RectangleCollisionUtil.getInstance))
  (set self.upGameKeyEventHandler (UpGameKeyEventHandler.getInstance))
  (set self.downGameKeyEventHandler_pTouchButtonRecognizer (DownGameKeyEventHandler.getInstance))
  (set self.lastPressedTouchButtonInput_pTouchButtonRecognizer (. (BasicTouchInputFactory.getInstance) "NONE"))
  (set self.currentlyPressedTouchButtonSingleton (CurrentlyPressedTouchButtonSingleton.getInstance))
  (if (= self.releaseHelper_pTouchButtonRecognizer nil)
    (do
      (set self.releaseHelper_pTouchButtonRecognizer nil))))
(fn TouchButtonRecognizer._jinit [self]
  (TouchButtonRecognizer._init_fields self)
  (if (: (TouchScreenFactory.getInstance) "isMultiTouch")
    (do
      (set self.releaseHelper_pTouchButtonRecognizer (MultitouchReleaseHelper.new self)))
    (do
      (set self.releaseHelper_pTouchButtonRecognizer (ReleaseHelper.new self))))
  self)
(fn TouchButtonRecognizer.new [...]
  (var self (setmetatable {} TouchButtonRecognizer))
  (TouchButtonRecognizer._jinit self ...)
  self)
(fn TouchButtonRecognizer.processRelease [self touchButtonInput deviceId]
  (self.releaseHelper_pTouchButtonRecognizer:release touchButtonInput deviceId)
  (var gameKeyEvent (touchButtonInput:getGameKeyEvent))
  (self.upGameKeyEventHandler:fireEvent gameKeyEvent)
  (: (self.upGameKeyEventHandler:getInstanceForDevice deviceId) "fireEvent" gameKeyEvent)
  (self.currentlyPressedTouchButtonSingleton:remove touchButtonInput)
  (values))
(fn TouchButtonRecognizer.releaseTouchButtonInput [self x y deviceId]
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (do
    (if (= self.lockObject_pTouchButtonRecognizer nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var touchButtonInput self.lastPressedTouchButtonInput_pTouchButtonRecognizer)
    (if (self.currentlyPressedTouchButtonSingleton:contains touchButtonInput)
      (do
        (set self.lastPressedTouchButtonInput_pTouchButtonRecognizer (. (BasicTouchInputFactory.getInstance) "NONE"))
        (self:processRelease touchButtonInput deviceId)
        (set jf_ret_19 true) (set jf_val_19 true))
      (do
        (var list_jf (: (TouchButtonFactory.getInstance) "getList"))
        (var rectangle nil)
        (var point nil)
        (var touchButton nil)
        (for [index (- (list_jf:size) 1) 0 (- 1) &until jf_ret_19]
          (set touchButton (. list_jf.objectArray (+ index 1)))
          (set rectangle (touchButton:getRectangle))
          (set point (rectangle:getPoint))
          (if (self.rectangleCollisionUtil_pTouchButtonRecognizer:isInside (point:getX) (point:getY) (rectangle:getMaxX) (rectangle:getMaxY) x y)
            (do
              (set touchButtonInput (touchButton:getTouchButtonInput))
              (self:processRelease touchButtonInput deviceId)
              (set jf_ret_19 true) (set jf_val_19 true))))))
    (if jf_ret_19 jf_val_19
      (do
      false))))
(fn TouchButtonRecognizer.pressTouchButtonInput [self x y deviceId]
  (var jf_ret_21 false)
  (var jf_val_21 nil)
  (do
    (if (= self.lockObject_pTouchButtonRecognizer nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var list_jf (: (TouchButtonFactory.getInstance) "getList"))
    (var rectangle nil)
    (var point nil)
    (var touchButton nil)
    (var touchButtonInput nil)
    (var gameKeyEvent nil)
    (for [index (- (list_jf:size) 1) 0 (- 1) &until jf_ret_21]
      (set touchButton (. list_jf.objectArray (+ index 1)))
      (set rectangle (touchButton:getRectangle))
      (set point (rectangle:getPoint))
      (if (self.rectangleCollisionUtil_pTouchButtonRecognizer:isInside (point:getX) (point:getY) (rectangle:getMaxX) (rectangle:getMaxY) x y)
        (do
          (set touchButtonInput (touchButton:getTouchButtonInput))
          (if (not (pick-values 1 (self.currentlyPressedTouchButtonSingleton:contains touchButtonInput)))
            (do
              (self.releaseHelper_pTouchButtonRecognizer:release touchButtonInput deviceId)
              (set self.lastPressedTouchButtonInput_pTouchButtonRecognizer touchButtonInput)
              (self.currentlyPressedTouchButtonSingleton:add touchButtonInput)
              (set gameKeyEvent (touchButtonInput:getGameKeyEvent))
              (self.downGameKeyEventHandler_pTouchButtonRecognizer:fireEvent gameKeyEvent)
              (: (self.downGameKeyEventHandler_pTouchButtonRecognizer:getInstanceForDevice deviceId) "fireEvent" gameKeyEvent)))
          (set jf_ret_21 true) (set jf_val_21 true))))
    (if jf_ret_21 jf_val_21
      (do
      false))))
TouchButtonRecognizer

