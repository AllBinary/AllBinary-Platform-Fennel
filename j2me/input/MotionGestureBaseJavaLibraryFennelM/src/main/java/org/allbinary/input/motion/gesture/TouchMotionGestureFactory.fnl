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
;; package org.allbinary.input.motion.gesture
(var TouchMotionGestureFactory {})
(tset package.loaded "org.allbinary.input.motion.gesture.TouchMotionGestureFactory" TouchMotionGestureFactory)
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
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var MotionGestureInput (java_lazy "org.allbinary.input.motion.gesture.MotionGestureInput"))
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
(set TouchMotionGestureFactory.__index TouchMotionGestureFactory)
(set TouchMotionGestureFactory.className "TouchMotionGestureFactory")
(set TouchMotionGestureFactory.javaClassName "org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
(fn TouchMotionGestureFactory._init_fields [self]
  (if (= self.LEFT nil)
    (do
      (set self.LEFT nil)))
  (if (= self.RIGHT nil)
    (do
      (set self.RIGHT nil)))
  (if (= self.UP nil)
    (do
      (set self.UP nil)))
  (if (= self.DOWN nil)
    (do
      (set self.DOWN nil)))
  (if (= self.PRESSED nil)
    (do
      (set self.PRESSED nil)))
  (if (= self.RELEASED nil)
    (do
      (set self.RELEASED nil)))
  (if (= self.DIAGONAL_DOWN_RIGHT nil)
    (do
      (set self.DIAGONAL_DOWN_RIGHT nil)))
  (if (= self.DIAGONAL_DOWN_LEFT nil)
    (do
      (set self.DIAGONAL_DOWN_LEFT nil)))
  (if (= self.DIAGONAL_UP_RIGHT nil)
    (do
      (set self.DIAGONAL_UP_RIGHT nil)))
  (if (= self.DIAGONAL_UP_LEFT nil)
    (do
      (set self.DIAGONAL_UP_LEFT nil)))
  (if (= self.SCROLL_UP nil)
    (do
      (set self.SCROLL_UP nil)))
  (if (= self.SCROLL_DOWN nil)
    (do
      (set self.SCROLL_DOWN nil)))
  (if (= self.NO_MOTION nil)
    (do
      (set self.NO_MOTION nil)))
  (if (= self.LAST_MOTION nil)
    (do
      (set self.LAST_MOTION nil))))
(fn TouchMotionGestureFactory.getInstance []
  (if (rawequal TouchMotionGestureFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set TouchMotionGestureFactory.instance_f (TouchMotionGestureFactory.new))))
  TouchMotionGestureFactory.instance_f)
(fn TouchMotionGestureFactory._jinit [self]
  (TouchMotionGestureFactory._init_fields self)
  (var MAX (. (InputFactory.getInstance) "MAX"))
  (set self.LEFT (MotionGestureInput.new (- MAX 3) "Left Touch"))
  (set self.RIGHT (MotionGestureInput.new (- MAX 4) "Right Touch"))
  (set self.UP (MotionGestureInput.new (- MAX 5) "Up Touch"))
  (set self.DOWN (MotionGestureInput.new (- MAX 6) "Down Touch"))
  (set self.PRESSED (MotionGestureInput.new (- MAX 7) "Screen Press"))
  (set self.RELEASED (MotionGestureInput.new (- MAX 8) "Released"))
  (set self.DIAGONAL_DOWN_RIGHT (MotionGestureInput.new (- MAX 9) "Diagonal Dn R"))
  (set self.DIAGONAL_DOWN_LEFT (MotionGestureInput.new (- MAX 10) "Diagonal Dn L"))
  (set self.DIAGONAL_UP_RIGHT (MotionGestureInput.new (- MAX 11) "Diagonal Up R"))
  (set self.DIAGONAL_UP_LEFT (MotionGestureInput.new (- MAX 12) "Diagonal Up L"))
  (set self.SCROLL_UP (MotionGestureInput.new (- MAX 13) "Scroll Up"))
  (set self.SCROLL_DOWN (MotionGestureInput.new (- MAX 14) "Scroll Down"))
  (set self.NO_MOTION (MotionGestureInput.new (- MAX 2) "No Motion"))
  (set self.LAST_MOTION (MotionGestureInput.new (- MAX 19) "Last Motion"))
  self)
(fn TouchMotionGestureFactory.new [...]
  (var self (setmetatable {} TouchMotionGestureFactory))
  (TouchMotionGestureFactory._jinit self ...)
  self)
(set TouchMotionGestureFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
TouchMotionGestureFactory

