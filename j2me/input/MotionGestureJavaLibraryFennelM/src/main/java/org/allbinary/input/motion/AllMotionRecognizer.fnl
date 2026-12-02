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
;; package org.allbinary.input.motion
(var AllMotionRecognizer {})
(tset package.loaded "org.allbinary.input.motion.AllMotionRecognizer" AllMotionRecognizer)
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
(var CustomGPoint (java_lazy "org.allbinary.graphics.CustomGPoint"))
(var GPointCircularPool (java_lazy "org.allbinary.graphics.GPointCircularPool"))
(var TouchButtonRecognizer (java_lazy "org.allbinary.input.motion.button.TouchButtonRecognizer"))
(var MotionGestureRecognizer (java_lazy "org.allbinary.input.motion.gesture.MotionGestureRecognizer"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var MotionRecognizer (require "org.allbinary.input.motion.MotionRecognizer"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set AllMotionRecognizer.__index AllMotionRecognizer)
(set AllMotionRecognizer.className "AllMotionRecognizer")
(set AllMotionRecognizer.javaClassName "org.allbinary.input.motion.AllMotionRecognizer")
(setmetatable AllMotionRecognizer {"__index" MotionRecognizer})
(fn AllMotionRecognizer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.motionGestureRecognizer nil)
    (do
      (set self.motionGestureRecognizer nil)))
  (set self.touchButtonProcessing false)
  (if (= self.touchButtonRecognizer nil)
    (do
      (set self.touchButtonRecognizer nil)))
  (if (= self.id nil)
    (do
      (set self.id 0)))
  (if (= self.lastX nil)
    (do
      (set self.lastX 0)))
  (if (= self.lastY nil)
    (do
      (set self.lastY 0))))
(fn AllMotionRecognizer._jinit [self]
  (java_super_init MotionRecognizer self)
  (AllMotionRecognizer._init_fields self)
  (set self.id ((fn []
      (var value AllMotionRecognizer.index)
      (set AllMotionRecognizer.index (+ value 1))
      value)))
  (set self.motionGestureRecognizer (MotionGestureRecognizer.new self.id))
  (set self.touchButtonRecognizer (TouchButtonRecognizer.new))
  self)
(fn AllMotionRecognizer.new [...]
  (var self (setmetatable {} AllMotionRecognizer))
  (AllMotionRecognizer._jinit self ...)
  self)
(fn AllMotionRecognizer.processStartMotionEvent [self x y deviceId modifiers]
  (if (self.touchButtonRecognizer:pressTouchButtonInput x y deviceId)
    (do
      (set self.touchButtonProcessing true)))
  (if (not self.touchButtonProcessing)
    (do
      (var point (AllMotionRecognizer.pointCircularPool:getNextInstance))
      (point:setX x)
      (point:setY y)
      (self.motionGestureRecognizer:processPressedMotionEvent point deviceId modifiers))))
(do
  (java_overload AllMotionRecognizer "processStartMotionEvent" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")))))
(fn AllMotionRecognizer.processEndMotionEvent [self x y deviceId modifiers]
  (if (self.touchButtonRecognizer:releaseTouchButtonInput x y deviceId)
    nil)
  (if (not self.touchButtonProcessing)
    (do
      (var point (AllMotionRecognizer.pointCircularPool:getNextInstance))
      (point:setX x)
      (point:setY y)
      (self.motionGestureRecognizer:processReleasedMotionEvent point deviceId modifiers)))
  (if self.touchButtonProcessing
    (do
      (set self.touchButtonProcessing false))))
(do
  (java_overload AllMotionRecognizer "processEndMotionEvent" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")))))
(fn AllMotionRecognizer.processDraggedMotionEvent [self x y deviceId modifiers]
  (if self.touchButtonProcessing
    (do
      (self.touchButtonRecognizer:pressTouchButtonInput x y deviceId)))
  (if (not self.touchButtonProcessing)
    (do
      (var point (AllMotionRecognizer.pointCircularPool:getNextInstance))
      (point:setX x)
      (point:setY y)
      (self.motionGestureRecognizer:processDraggedMotionEvent point deviceId modifiers))))
(do
  (java_overload AllMotionRecognizer "processDraggedMotionEvent" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")))))
(fn AllMotionRecognizer.processMovedMotionEvent [self x y deviceId modifiers]
  (if (or (not (rawequal x self.lastX)) (not (rawequal y self.lastY)))
    (do
      (set self.lastX x)
      (set self.lastY y)
      (var point (AllMotionRecognizer.pointCircularPool:getNextInstance))
      (point:setX x)
      (point:setY y)
      (self.motionGestureRecognizer:processMovedMotionEvent point deviceId modifiers))))
(do
  (java_overload AllMotionRecognizer "processMovedMotionEvent" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")))))
(fn AllMotionRecognizer.processScrolledMotionEvent [self x y deviceId modifiers]
  (var point (AllMotionRecognizer.pointCircularPool:getNextInstance))
  (point:setX x)
  (point:setY y)
  (self.motionGestureRecognizer:processScrolledMotionEvent point deviceId modifiers)
  (values))
(do
  (java_overload AllMotionRecognizer "processScrolledMotionEvent" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")))))
(fn AllMotionRecognizer.getMotionGestureRecognizer [self]
  self.motionGestureRecognizer)
(java_overload AllMotionRecognizer "getMotionGestureRecognizer" 0)
(set AllMotionRecognizer.index 0)
(set AllMotionRecognizer.pointCircularPool (GPointCircularPool.new 40))
AllMotionRecognizer

