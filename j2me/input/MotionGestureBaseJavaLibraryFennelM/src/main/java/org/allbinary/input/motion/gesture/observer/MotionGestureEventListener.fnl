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
;; package org.allbinary.input.motion.gesture.observer
(var MotionGestureEventListener {})
(tset package.loaded "org.allbinary.input.motion.gesture.observer.MotionGestureEventListener" MotionGestureEventListener)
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
(var BaseMotionGestureEventListener (require "org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener"))
(var MotionGestureEvent (java_lazy "org.allbinary.input.motion.gesture.observer.MotionGestureEvent"))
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
(set MotionGestureEventListener.__index MotionGestureEventListener)
(set MotionGestureEventListener.className "MotionGestureEventListener")
(set MotionGestureEventListener.javaClassName "org.allbinary.input.motion.gesture.observer.MotionGestureEventListener")
(setmetatable MotionGestureEventListener {"__index" BaseMotionGestureEventListener})
(do
  (set MotionGestureEventListener.java_interfaces (fn []
      [BaseMotionGestureEventListener])))
(fn MotionGestureEventListener.onPressedMotionGestureEvent [self ev]
  (error "abstract method onPressedMotionGestureEvent")
  (values))
(fn MotionGestureEventListener.onUpMotionGestureEvent [self ev]
  (error "abstract method onUpMotionGestureEvent")
  (values))
(fn MotionGestureEventListener.onDownMotionGestureEvent [self ev]
  (error "abstract method onDownMotionGestureEvent")
  (values))
(fn MotionGestureEventListener.onLeftMotionGestureEvent [self ev]
  (error "abstract method onLeftMotionGestureEvent")
  (values))
(fn MotionGestureEventListener.onRightMotionGestureEvent [self ev]
  (error "abstract method onRightMotionGestureEvent")
  (values))
(fn MotionGestureEventListener.onDiagonalDownRightMotionGestureEvent [self ev]
  (error "abstract method onDiagonalDownRightMotionGestureEvent")
  (values))
(fn MotionGestureEventListener.onDiagonalDownLeftMotionGestureEvent [self ev]
  (error "abstract method onDiagonalDownLeftMotionGestureEvent")
  (values))
(fn MotionGestureEventListener.onDiagonalUpRightMotionGestureEvent [self ev]
  (error "abstract method onDiagonalUpRightMotionGestureEvent")
  (values))
(fn MotionGestureEventListener.onDiagonalUpLeftMotionGestureEvent [self ev]
  (error "abstract method onDiagonalUpLeftMotionGestureEvent")
  (values))
(fn MotionGestureEventListener.released [self ev]
  (error "abstract method released")
  (values))
MotionGestureEventListener

