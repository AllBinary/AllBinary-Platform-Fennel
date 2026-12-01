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
;; package org.allbinary.input.gyro
(var OrientationMotionGestureFactory {})
(tset package.loaded "org.allbinary.input.gyro.OrientationMotionGestureFactory" OrientationMotionGestureFactory)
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
(var MotionGestureInput (java_lazy "org.allbinary.input.motion.gesture.MotionGestureInput"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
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
(set OrientationMotionGestureFactory.__index OrientationMotionGestureFactory)
(set OrientationMotionGestureFactory.className "OrientationMotionGestureFactory")
(set OrientationMotionGestureFactory.javaClassName "org.allbinary.input.gyro.OrientationMotionGestureFactory")
(fn OrientationMotionGestureFactory._init_fields [self]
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
  (if (= self.ROLL_LEFT nil)
    (do
      (set self.ROLL_LEFT nil)))
  (if (= self.ROLL_RIGHT nil)
    (do
      (set self.ROLL_RIGHT nil))))
(fn OrientationMotionGestureFactory.getInstance []
  (if (rawequal OrientationMotionGestureFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set OrientationMotionGestureFactory.instance_f (OrientationMotionGestureFactory.new))))
  OrientationMotionGestureFactory.instance_f)
(fn OrientationMotionGestureFactory._jinit [self]
  (OrientationMotionGestureFactory._init_fields self)
  (var MAX (. (InputFactory.getInstance) "MAX"))
  (set self.LEFT (MotionGestureInput.new (- MAX 20) "Left Orient"))
  (set self.RIGHT (MotionGestureInput.new (- MAX 21) "Right Orient"))
  (set self.UP (MotionGestureInput.new (- MAX 22) "Up Orient"))
  (set self.DOWN (MotionGestureInput.new (- MAX 23) "Down Orient"))
  (set self.ROLL_LEFT (MotionGestureInput.new (- MAX 24) "Roll Left"))
  (set self.ROLL_RIGHT (MotionGestureInput.new (- MAX 25) "Roll Right"))
  self)
(fn OrientationMotionGestureFactory.new [...]
  (var self (setmetatable {} OrientationMotionGestureFactory))
  (OrientationMotionGestureFactory._jinit self ...)
  self)
(set OrientationMotionGestureFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
OrientationMotionGestureFactory

