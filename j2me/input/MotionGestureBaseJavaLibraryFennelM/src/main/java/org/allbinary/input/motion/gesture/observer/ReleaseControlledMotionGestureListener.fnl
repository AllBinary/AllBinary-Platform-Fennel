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
(var ReleaseControlledMotionGestureListener {})
(tset package.loaded "org.allbinary.input.motion.gesture.observer.ReleaseControlledMotionGestureListener" ReleaseControlledMotionGestureListener)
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
(var MotionGestureInput (java_lazy "org.allbinary.input.motion.gesture.MotionGestureInput"))
(var TouchMotionGestureFactory (java_lazy "org.allbinary.input.motion.gesture.TouchMotionGestureFactory"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var MotionGestureEventListener (require "org.allbinary.input.motion.gesture.observer.MotionGestureEventListener"))
(var CompleteMotionGestureListenerInterface (java_lazy "org.allbinary.input.motion.gesture.observer.CompleteMotionGestureListenerInterface"))
(var MotionGestureEvent (java_lazy "org.allbinary.input.motion.gesture.observer.MotionGestureEvent"))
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
(set ReleaseControlledMotionGestureListener.__index ReleaseControlledMotionGestureListener)
(set ReleaseControlledMotionGestureListener.className "ReleaseControlledMotionGestureListener")
(set ReleaseControlledMotionGestureListener.javaClassName "org.allbinary.input.motion.gesture.observer.ReleaseControlledMotionGestureListener")
(set ReleaseControlledMotionGestureListener.java_implements " MotionGestureEventListener ")
(do
  (set ReleaseControlledMotionGestureListener.java_interfaces (fn []
      [MotionGestureEventListener])))
(fn ReleaseControlledMotionGestureListener._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pReleaseControlledMotionGestureListener (CommonStrings.getInstance))
  (set self.currentMotionGesture_pReleaseControlledMotionGestureListener (. (TouchMotionGestureFactory.getInstance) "NO_MOTION"))
  (set self.isMouseGestureOccurring_pReleaseControlledMotionGestureListener false)
  (set self.motionGestureCollection_pReleaseControlledMotionGestureListener (BasicArrayListD.new))
  (if (= self.signed_pReleaseControlledMotionGestureListener nil)
    (do
      (set self.signed_pReleaseControlledMotionGestureListener nil))))
(fn ReleaseControlledMotionGestureListener._jinit [self signed]
  (ReleaseControlledMotionGestureListener._init_fields self)
  (self.logUtil:putF self.commonStrings_pReleaseControlledMotionGestureListener.START self self.commonStrings_pReleaseControlledMotionGestureListener.CONSTRUCTOR)
  (set self.signed_pReleaseControlledMotionGestureListener signed)
  self)
(fn ReleaseControlledMotionGestureListener.new [...]
  (var self (setmetatable {} ReleaseControlledMotionGestureListener))
  (ReleaseControlledMotionGestureListener._jinit self ...)
  self)
(fn ReleaseControlledMotionGestureListener.onEvent [self eventObject]
  (ForcedLogUtil.log self.commonStrings_pReleaseControlledMotionGestureListener.NOT_IMPLEMENTED self)
  (values))
(fn ReleaseControlledMotionGestureListener.onUpMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onDownMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onLeftMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onRightMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onDiagonalDownRightMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onDiagonalDownLeftMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onDiagonalUpRightMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onDiagonalUpLeftMotionGestureEvent [self ev]
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onPressedMotionGestureEvent [self ev]
  (set self.isMouseGestureOccurring_pReleaseControlledMotionGestureListener true)
  (set self.currentMotionGesture_pReleaseControlledMotionGestureListener (. (TouchMotionGestureFactory.getInstance) "NO_MOTION"))
  (self:onMotionGestureEvent ev)
  (values))
(fn ReleaseControlledMotionGestureListener.onScrolledMotionGestureEvent [self motionGestureEvent] nil)
(fn ReleaseControlledMotionGestureListener.released [self ev]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal self.isMouseGestureOccurring_pReleaseControlledMotionGestureListener false)
        (do
          (do
            "__jreturn"))
        (do
          (set self.isMouseGestureOccurring_pReleaseControlledMotionGestureListener false)
          (self.signed_pReleaseControlledMotionGestureListener:onMotionGestureCompleted self.motionGestureCollection_pReleaseControlledMotionGestureListener)
          (self.motionGestureCollection_pReleaseControlledMotionGestureListener:clear)
          (values))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.commonStrings_pReleaseControlledMotionGestureListener.EXCEPTION_LABEL) "append" (: (StringUtil.getInstance) "toString" (ev:getMotionGesture)))) self "release" e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn ReleaseControlledMotionGestureListener.onMotionGestureEvent [self ev]
  (if (rawequal self.isMouseGestureOccurring_pReleaseControlledMotionGestureListener false)
    (do
      (values))
    (do
      (var motionGestureInput (ev:getMotionGesture))
      (if (rawequal motionGestureInput (. (TouchMotionGestureFactory.getInstance) "PRESSED"))
        (do
          (self:onPressedMotionGestureEvent ev)) (rawequal motionGestureInput (. (TouchMotionGestureFactory.getInstance) "RELEASED"))
        (do
          (self:released ev))
        (do
          (if (not (rawequal self.currentMotionGesture_pReleaseControlledMotionGestureListener motionGestureInput))
            (do
              (set self.currentMotionGesture_pReleaseControlledMotionGestureListener motionGestureInput)
              (self.motionGestureCollection_pReleaseControlledMotionGestureListener:add (ev:getMotionGesture)))))))))
ReleaseControlledMotionGestureListener

