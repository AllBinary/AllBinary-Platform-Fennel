;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2009 AllBinary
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
;; package org.allbinary.android.input.motion.api5
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GameInputMotionEventProcessorAPI5 {})
(tset package.loaded "org.allbinary.android.input.motion.api5.GameInputMotionEventProcessorAPI5" GameInputMotionEventProcessorAPI5)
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
(var MotionEvent (java_lazy "android.view.MotionEvent"))
(var BaseGameInputMotionEventProcessor (require "org.allbinary.android.input.motion.BaseGameInputMotionEventProcessor"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var ScalableListener (java_lazy "org.allbinary.graphics.displayable.ScalableListener"))
(var AllMotionRecognizer (java_lazy "org.allbinary.input.motion.AllMotionRecognizer"))
(var MotionRecognizer (java_lazy "org.allbinary.input.motion.MotionRecognizer"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var GameInputMotionInfoAPI5 (java_lazy "org.allbinary.android.input.motion.api5.GameInputMotionInfoAPI5"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(set GameInputMotionEventProcessorAPI5.__index GameInputMotionEventProcessorAPI5)
(set GameInputMotionEventProcessorAPI5.className "GameInputMotionEventProcessorAPI5")
(set GameInputMotionEventProcessorAPI5.javaClassName "org.allbinary.android.input.motion.api5.GameInputMotionEventProcessorAPI5")
(setmetatable GameInputMotionEventProcessorAPI5 {"__index" BaseGameInputMotionEventProcessor})
(fn GameInputMotionEventProcessorAPI5._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.displayInfo (DisplayInfoSingleton.getInstance))
  (if (= self.motionRecognizerArray nil)
    (do
      (set self.motionRecognizerArray nil)))
  (if (= self.TOTAL_MINUS_ONE nil)
    (do
      (set self.TOTAL_MINUS_ONE 0))))
(fn GameInputMotionEventProcessorAPI5.getInstance []
  (if (rawequal GameInputMotionEventProcessorAPI5.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set GameInputMotionEventProcessorAPI5.instance_f (GameInputMotionEventProcessorAPI5.new))))
  GameInputMotionEventProcessorAPI5.instance_f)
(fn GameInputMotionEventProcessorAPI5._jinit [self]
  (java_super_init BaseGameInputMotionEventProcessor self)
  (GameInputMotionEventProcessorAPI5._init_fields self)
  (var size (. (GameInputMotionInfoAPI5.getInstance) "MAX_POINTERS"))
  (set self.motionRecognizerArray (java_new_array nil size))
  (set self.TOTAL_MINUS_ONE size)
  (for [index 0 (- size 1)]
    (tset self.motionRecognizerArray (+ index 1) (AllMotionRecognizer.new)))
  self)
(fn GameInputMotionEventProcessorAPI5.new [...]
  (var self (setmetatable {} GameInputMotionEventProcessorAPI5))
  (GameInputMotionEventProcessorAPI5._jinit self ...)
  self)
(fn GameInputMotionEventProcessorAPI5.isValid [self pointerId]
  (if (> pointerId self.TOTAL_MINUS_ONE)
    (do
      (var message "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: ")
      (ForcedLogUtil.log (.. ((. (require "allbinary_java") "to_string") message) ((. (require "allbinary_java") "to_string") pointerId)) self)
      false)
    (do
      true)))
(do
  (java_overload GameInputMotionEventProcessorAPI5 "isValid" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn GameInputMotionEventProcessorAPI5.process [self motionEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (var action (motionEvent:getAction))
      (var total (or self.motionRecognizerArray.n (length self.motionRecognizerArray)))
      (if (> total (motionEvent:getPointerCount))
        (do
          (set total (motionEvent:getPointerCount)))
        (do
          (var message "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): ")
          (ForcedLogUtil.log (.. ((. (require "allbinary_java") "to_string") message) ((. (require "allbinary_java") "to_string") (motionEvent:getPointerCount))) self)))
      (var totalMinusOne (- total 1))
      (if (rawequal action MotionEvent.ACTION_DOWN)
        (do
          (for [pointerIndex totalMinusOne 0 (- 1)]
            (var pointerId (motionEvent:getPointerId pointerIndex))
            (if (self:isValid pointerId)
              (do
                (var scalableListener (self.displayInfo:getScalableListener))
                (var x (java_int (/ (- (motionEvent:getX pointerIndex) (self.displayInfo:getLeft)) (scalableListener:getRatio (self.displayInfo:getRatio)))))
                (var y (java_int (/ (- (motionEvent:getY pointerIndex) (self.displayInfo:getTop)) (scalableListener:getRatio (self.displayInfo:getRatio)))))
                (: (. self.motionRecognizerArray (+ pointerId 1)) "processStartMotionEvent" x y (motionEvent:getDeviceId) 0))))) (or (rawequal action MotionEvent.ACTION_UP) (rawequal action MotionEvent.ACTION_CANCEL))
        (do
          (for [pointerIndex totalMinusOne 0 (- 1)]
            (var pointerId (motionEvent:getPointerId pointerIndex))
            (if (self:isValid pointerId)
              (do
                (var scalableListener (self.displayInfo:getScalableListener))
                (var x (java_int (/ (- (motionEvent:getX pointerIndex) (self.displayInfo:getLeft)) (scalableListener:getRatio (self.displayInfo:getRatio)))))
                (var y (java_int (/ (- (motionEvent:getY pointerIndex) (self.displayInfo:getTop)) (scalableListener:getRatio (self.displayInfo:getRatio)))))
                (: (. self.motionRecognizerArray (+ pointerId 1)) "processEndMotionEvent" x y (motionEvent:getDeviceId) 0))))) (rawequal action MotionEvent.ACTION_MOVE)
        (do
          (for [pointerIndex totalMinusOne 0 (- 1)]
            (var pointerId (motionEvent:getPointerId pointerIndex))
            (if (self:isValid pointerId)
              (do
                (var scalableListener (self.displayInfo:getScalableListener))
                (var x (java_int (/ (- (motionEvent:getX pointerIndex) (self.displayInfo:getLeft)) (scalableListener:getRatio (self.displayInfo:getRatio)))))
                (var y (java_int (/ (- (motionEvent:getY pointerIndex) (self.displayInfo:getTop)) (scalableListener:getRatio (self.displayInfo:getRatio)))))
                (: (. self.motionRecognizerArray (+ pointerId 1)) "processDraggedMotionEvent" x y (motionEvent:getDeviceId) 0)))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e))))
(do
  (java_overload GameInputMotionEventProcessorAPI5 "process" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MotionEvent"))))))
(set GameInputMotionEventProcessorAPI5.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
GameInputMotionEventProcessorAPI5

