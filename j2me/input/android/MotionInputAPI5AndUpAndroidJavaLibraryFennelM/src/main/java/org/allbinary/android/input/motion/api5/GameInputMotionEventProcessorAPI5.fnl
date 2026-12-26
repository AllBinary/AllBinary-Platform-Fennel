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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_19 false)
        (var jf_val_19 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(set GameInputMotionEventProcessorAPI5.__index GameInputMotionEventProcessorAPI5)
(set GameInputMotionEventProcessorAPI5.className "GameInputMotionEventProcessorAPI5")
(set GameInputMotionEventProcessorAPI5.javaClassName "org.allbinary.android.input.motion.api5.GameInputMotionEventProcessorAPI5")
(setmetatable GameInputMotionEventProcessorAPI5 {"__index" BaseGameInputMotionEventProcessor})
(fn GameInputMotionEventProcessorAPI5._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.displayInfo_pGameInputMotionEventProcessorAPI5 (DisplayInfoSingleton.getInstance))
  (if (= self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5 nil)
    (do
      (set self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5 nil)))
  (if (= self.TOTAL_MINUS_ONE_pGameInputMotionEventProcessorAPI5 nil)
    (do
      (set self.TOTAL_MINUS_ONE_pGameInputMotionEventProcessorAPI5 0))))
(fn GameInputMotionEventProcessorAPI5.getInstance []
  (if (rawequal GameInputMotionEventProcessorAPI5.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set GameInputMotionEventProcessorAPI5.instance_f (GameInputMotionEventProcessorAPI5.new))))
  GameInputMotionEventProcessorAPI5.instance_f)
(fn GameInputMotionEventProcessorAPI5._jinit [self]
  (java_super_init BaseGameInputMotionEventProcessor self)
  (GameInputMotionEventProcessorAPI5._init_fields self)
  (var size (. (GameInputMotionInfoAPI5.getInstance) "MAX_POINTERS"))
  (set self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5 (java_new_array nil size))
  (set self.TOTAL_MINUS_ONE_pGameInputMotionEventProcessorAPI5 (- (band (+ (- size 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (for [index 0 (- size 1)]
    (tset self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5 (+ index 1) (AllMotionRecognizer.new)))
  self)
(fn GameInputMotionEventProcessorAPI5.new [...]
  (var self (setmetatable {} GameInputMotionEventProcessorAPI5))
  (GameInputMotionEventProcessorAPI5._jinit self ...)
  self)
(fn GameInputMotionEventProcessorAPI5.isValid [self pointerId]
  (if (> pointerId self.TOTAL_MINUS_ONE_pGameInputMotionEventProcessorAPI5)
    (do
      (var message "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: ")
      (ForcedLogUtil.log (.. ((. (require "allbinary_java") "to_string") message) ((. (require "allbinary_java") "to_string") pointerId)) self)
      false)
    (do
      true)))
(do
  (java_overload GameInputMotionEventProcessorAPI5 "isValid" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn GameInputMotionEventProcessorAPI5.process [self motionEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (var action (band (motionEvent:getAction) MotionEvent.ACTION_MASK))
      (var total (or self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5.n (length self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5)))
      (if (> total (motionEvent:getPointerCount))
        (do
          (set total (motionEvent:getPointerCount)))
        (do
          (var message "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): ")
          (ForcedLogUtil.log (.. ((. (require "allbinary_java") "to_string") message) ((. (require "allbinary_java") "to_string") (motionEvent:getPointerCount))) self)))
      (var totalMinusOne (- (band (+ (- total 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (if (or (rawequal action MotionEvent.ACTION_POINTER_DOWN) (rawequal action MotionEvent.ACTION_POINTER_UP))
        (do
          (var pointerIndex (// (band (motionEvent:getAction) MotionEvent.ACTION_POINTER_ID_MASK) (lshift 1 (band MotionEvent.ACTION_POINTER_ID_SHIFT 31))))
          (var pointerId (motionEvent:getPointerId pointerIndex))
          (if (self:isValid pointerId)
            (do
              (var scalableListener (self.displayInfo_pGameInputMotionEventProcessorAPI5:getScalableListener))
              (var x (java_int (/ (- (motionEvent:getX pointerIndex) (self.displayInfo_pGameInputMotionEventProcessorAPI5:getLeft)) (scalableListener:getRatio (self.displayInfo_pGameInputMotionEventProcessorAPI5:getRatio)))))
              (var y (java_int (/ (- (motionEvent:getY pointerIndex) (self.displayInfo_pGameInputMotionEventProcessorAPI5:getTop)) (scalableListener:getRatio (self.displayInfo_pGameInputMotionEventProcessorAPI5:getRatio)))))
              (if (rawequal action MotionEvent.ACTION_POINTER_DOWN)
                (do
                  (: (. self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5 (+ pointerId 1)) "processStartMotionEvent" x y (motionEvent:getDeviceId) 0))
                (do
                  (: (. self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5 (+ pointerId 1)) "processEndMotionEvent" x y (motionEvent:getDeviceId) 0)))))
          (do
            "__jreturn"))
        (do
          (if (rawequal action MotionEvent.ACTION_DOWN)
            (do
              (for [pointerIndex totalMinusOne 0 (- 1)]
                (var pointerId (motionEvent:getPointerId pointerIndex))
                (if (self:isValid pointerId)
                  (do
                    (var scalableListener (self.displayInfo_pGameInputMotionEventProcessorAPI5:getScalableListener))
                    (var x (java_int (/ (- (motionEvent:getX pointerIndex) (self.displayInfo_pGameInputMotionEventProcessorAPI5:getLeft)) (scalableListener:getRatio (self.displayInfo_pGameInputMotionEventProcessorAPI5:getRatio)))))
                    (var y (java_int (/ (- (motionEvent:getY pointerIndex) (self.displayInfo_pGameInputMotionEventProcessorAPI5:getTop)) (scalableListener:getRatio (self.displayInfo_pGameInputMotionEventProcessorAPI5:getRatio)))))
                    (: (. self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5 (+ pointerId 1)) "processStartMotionEvent" x y (motionEvent:getDeviceId) 0))))) (or (rawequal action MotionEvent.ACTION_UP) (rawequal action MotionEvent.ACTION_CANCEL))
            (do
              (for [pointerIndex totalMinusOne 0 (- 1)]
                (var pointerId (motionEvent:getPointerId pointerIndex))
                (if (self:isValid pointerId)
                  (do
                    (var scalableListener (self.displayInfo_pGameInputMotionEventProcessorAPI5:getScalableListener))
                    (var x (java_int (/ (- (motionEvent:getX pointerIndex) (self.displayInfo_pGameInputMotionEventProcessorAPI5:getLeft)) (scalableListener:getRatio (self.displayInfo_pGameInputMotionEventProcessorAPI5:getRatio)))))
                    (var y (java_int (/ (- (motionEvent:getY pointerIndex) (self.displayInfo_pGameInputMotionEventProcessorAPI5:getTop)) (scalableListener:getRatio (self.displayInfo_pGameInputMotionEventProcessorAPI5:getRatio)))))
                    (: (. self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5 (+ pointerId 1)) "processEndMotionEvent" x y (motionEvent:getDeviceId) 0))))) (rawequal action MotionEvent.ACTION_MOVE)
            (do
              (for [pointerIndex totalMinusOne 0 (- 1)]
                (var pointerId (motionEvent:getPointerId pointerIndex))
                (if (self:isValid pointerId)
                  (do
                    (var scalableListener (self.displayInfo_pGameInputMotionEventProcessorAPI5:getScalableListener))
                    (var x (java_int (/ (- (motionEvent:getX pointerIndex) (self.displayInfo_pGameInputMotionEventProcessorAPI5:getLeft)) (scalableListener:getRatio (self.displayInfo_pGameInputMotionEventProcessorAPI5:getRatio)))))
                    (var y (java_int (/ (- (motionEvent:getY pointerIndex) (self.displayInfo_pGameInputMotionEventProcessorAPI5:getTop)) (scalableListener:getRatio (self.displayInfo_pGameInputMotionEventProcessorAPI5:getRatio)))))
                    (: (. self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5 (+ pointerId 1)) "processDraggedMotionEvent" x y (motionEvent:getDeviceId) 0)))))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(do
  (java_overload GameInputMotionEventProcessorAPI5 "process" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MotionEvent")))) "ClassOrInterfaceType:MotionEvent"))
(set GameInputMotionEventProcessorAPI5.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
GameInputMotionEventProcessorAPI5

