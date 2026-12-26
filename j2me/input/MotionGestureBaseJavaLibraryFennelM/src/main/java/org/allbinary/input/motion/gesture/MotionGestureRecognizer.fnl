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
(var MotionGestureRecognizer {})
(tset package.loaded "org.allbinary.input.motion.gesture.MotionGestureRecognizer" MotionGestureRecognizer)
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
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var Line (java_lazy "org.allbinary.graphics.Line"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var MotionGestureConfiguration (java_lazy "org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration"))
(var MotionGestureConfigurationFactory (java_lazy "org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory"))
(var BasicMotionGesturesHandler (java_lazy "org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler"))
(var MotionEventCircularPool (java_lazy "org.allbinary.input.motion.gesture.observer.MotionEventCircularPool"))
(var MotionGestureEvent (java_lazy "org.allbinary.input.motion.gesture.observer.MotionGestureEvent"))
(var MovedMotionGesturesHandler (java_lazy "org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler"))
(var ScrolledMotionGesturesHandler (java_lazy "org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var J2SEMath (java_lazy "org.allbinary.logic.math.J2SEMath"))
(var BasicEventHandler (java_lazy "org.allbinary.logic.util.event.handler.BasicEventHandler"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var MotionGestureInput (java_lazy "org.allbinary.input.motion.gesture.MotionGestureInput"))
(var TouchMotionGestureFactory (java_lazy "org.allbinary.input.motion.gesture.TouchMotionGestureFactory"))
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
(set MotionGestureRecognizer.__index MotionGestureRecognizer)
(set MotionGestureRecognizer.className "MotionGestureRecognizer")
(set MotionGestureRecognizer.javaClassName "org.allbinary.input.motion.gesture.MotionGestureRecognizer")
(fn MotionGestureRecognizer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.j2seMath_pMotionGestureRecognizer (J2SEMath.getInstance))
  (set self.origin_pMotionGestureRecognizer (. (PointFactory.getInstance) "ZERO_ZERO"))
  (set self.previous_pMotionGestureRecognizer self.origin_pMotionGestureRecognizer)
  (set self.intermediate_pMotionGestureRecognizer self.origin_pMotionGestureRecognizer)
  (set self.line_pMotionGestureRecognizer (Line.new self.origin_pMotionGestureRecognizer self.origin_pMotionGestureRecognizer))
  (if (= self.motionGesturesHandler_pMotionGestureRecognizer nil)
    (do
      (set self.motionGesturesHandler_pMotionGestureRecognizer nil)))
  (if (= self.movedMotionGesturesHandler_pMotionGestureRecognizer nil)
    (do
      (set self.movedMotionGesturesHandler_pMotionGestureRecognizer nil)))
  (if (= self.scrolledMotionGesturesHandler_pMotionGestureRecognizer nil)
    (do
      (set self.scrolledMotionGesturesHandler_pMotionGestureRecognizer nil)))
  (if (= self.motionEventCircularPool_pMotionGestureRecognizer nil)
    (do
      (set self.motionEventCircularPool_pMotionGestureRecognizer nil))))
(fn MotionGestureRecognizer._jinit [self id]
  (MotionGestureRecognizer._init_fields self)
  (set self.motionEventCircularPool_pMotionGestureRecognizer (MotionEventCircularPool.createPool id))
  (var motionGesturesHandler (BasicEventHandler.new))
  (var movedMotionGesturesHandler motionGesturesHandler)
  (var scrolledMotionGesturesHandler motionGesturesHandler)
  (var (try_ok try_error try_value) (pcall (fn []
      (set motionGesturesHandler (BasicMotionGesturesHandler.getInstance))
      (set movedMotionGesturesHandler (MovedMotionGesturesHandler.getInstance))
      (set scrolledMotionGesturesHandler (ScrolledMotionGesturesHandler.getInstance)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (set self.motionGesturesHandler_pMotionGestureRecognizer motionGesturesHandler)
  (set self.movedMotionGesturesHandler_pMotionGestureRecognizer movedMotionGesturesHandler)
  (set self.scrolledMotionGesturesHandler_pMotionGestureRecognizer scrolledMotionGesturesHandler)
  self)
(fn MotionGestureRecognizer.new [...]
  (var self (setmetatable {} MotionGestureRecognizer))
  (MotionGestureRecognizer._jinit self ...)
  self)
(fn MotionGestureRecognizer.processPressedMotionEvent [self current deviceId button]
  (set self.intermediate_pMotionGestureRecognizer self.origin_pMotionGestureRecognizer)
  (set self.previous_pMotionGestureRecognizer self.origin_pMotionGestureRecognizer)
  (var event (self.motionEventCircularPool_pMotionGestureRecognizer:getInstance (. (TouchMotionGestureFactory.getInstance) "PRESSED")))
  (event:setPreviousPoint self.previous_pMotionGestureRecognizer)
  (event:setCurrentPoint current)
  (self.motionGesturesHandler_pMotionGestureRecognizer:fireEvent event)
  true)
(fn MotionGestureRecognizer.processReleasedMotionEvent [self current deviceId button]
  (var event (self.motionEventCircularPool_pMotionGestureRecognizer:getInstance (. (TouchMotionGestureFactory.getInstance) "RELEASED")))
  (event:setPreviousPoint self.previous_pMotionGestureRecognizer)
  (event:setCurrentPoint current)
  (self.motionGesturesHandler_pMotionGestureRecognizer:fireEvent event)
  true)
(fn MotionGestureRecognizer.processDraggedMotionEvent [self current deviceId buttonMask]
  (if (or (rawequal self.previous_pMotionGestureRecognizer self.origin_pMotionGestureRecognizer) (rawequal self.intermediate_pMotionGestureRecognizer self.origin_pMotionGestureRecognizer))
    (do
      (set self.previous_pMotionGestureRecognizer current)
      (set self.intermediate_pMotionGestureRecognizer current)
      (values))
    (do
      (self.line_pMotionGestureRecognizer:setP1 self.previous_pMotionGestureRecognizer)
      (self.line_pMotionGestureRecognizer:setP2 current)
      (var minimumMotionGesture (: (MotionGestureConfigurationFactory.getInstance) "getMinimumMotionGesture"))
      (if (and (< (self.j2seMath_pMotionGestureRecognizer:abs (self.line_pMotionGestureRecognizer:getDeltaX)) (+ minimumMotionGesture 0.0)) (< (self.j2seMath_pMotionGestureRecognizer:abs (self.line_pMotionGestureRecognizer:getDeltaY)) (+ minimumMotionGesture 0.0)))
        (do
          (set self.intermediate_pMotionGestureRecognizer current)
          (values))
        (do
          (var gradient (self.line_pMotionGestureRecognizer:getGradient))
          (var absGradient (self.j2seMath_pMotionGestureRecognizer:abs gradient))
          (var conf (MotionGestureConfigurationFactory.getInstance))
          (var touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
          (var newMotionGesture touchMotionGestureFactory.NO_MOTION)
          (var diagonalToleranceHigher 12.0)
          (var diagonalToleranceLower 12.0)
          (if (conf:isDiagonalMotionGestureAllowed)
            (do
              (set diagonalToleranceHigher (+ (- (band (+ (- 90 (conf:getDiagonalTolerance)) 0x80000000) 0xFFFFFFFF) 0x80000000) 0.0))
              (set diagonalToleranceLower (+ (conf:getDiagonalTolerance) 0.0))))
          (if (> absGradient (math.tan (math.rad diagonalToleranceHigher)))
            (do
              (if (> (self.line_pMotionGestureRecognizer:getDeltaY) 0.0)
                (do
                  (set newMotionGesture touchMotionGestureFactory.UP))
                (do
                  (set newMotionGesture touchMotionGestureFactory.DOWN))))
            (do
              (if (< absGradient (math.tan (math.rad diagonalToleranceLower)))
                (do
                  (if (> (self.line_pMotionGestureRecognizer:getDeltaX) 0.0)
                    (do
                      (set newMotionGesture touchMotionGestureFactory.LEFT))
                    (do
                      (set newMotionGesture touchMotionGestureFactory.RIGHT))))
                (do
                  (if (> gradient 0.0)
                    (do
                      (if (> (self.line_pMotionGestureRecognizer:getDeltaX) 0.0)
                        (do
                          (set newMotionGesture touchMotionGestureFactory.DIAGONAL_UP_LEFT))
                        (do
                          (set newMotionGesture touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT))))
                    (do
                      (if (> (self.line_pMotionGestureRecognizer:getDeltaX) 0.0)
                        (do
                          (set newMotionGesture touchMotionGestureFactory.DIAGONAL_DOWN_LEFT))
                        (do
                          (set newMotionGesture touchMotionGestureFactory.DIAGONAL_UP_RIGHT)))))))))
          (set self.previous_pMotionGestureRecognizer current)
          (set self.intermediate_pMotionGestureRecognizer current)
          (var event (self.motionEventCircularPool_pMotionGestureRecognizer:getInstance newMotionGesture))
          (event:setPreviousPoint self.previous_pMotionGestureRecognizer)
          (event:setCurrentPoint current)
          (self.motionGesturesHandler_pMotionGestureRecognizer:fireEvent event)
          (values))))))
(fn MotionGestureRecognizer.processMovedMotionEvent [self current deviceId button]
  (var event (self.motionEventCircularPool_pMotionGestureRecognizer:getInstance (. (TouchMotionGestureFactory.getInstance) "NO_MOTION")))
  (event:setPreviousPoint self.previous_pMotionGestureRecognizer)
  (event:setCurrentPoint current)
  (self.movedMotionGesturesHandler_pMotionGestureRecognizer:fireEvent event)
  true)
(fn MotionGestureRecognizer.processScrolledMotionEvent [self current deviceId button]
  (var touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
  (var newMotionGesture touchMotionGestureFactory.NO_MOTION)
  (if (> button 0)
    (do
      (set newMotionGesture touchMotionGestureFactory.SCROLL_UP)) (< button 0)
    (do
      (set newMotionGesture touchMotionGestureFactory.SCROLL_DOWN)))
  (var event (self.motionEventCircularPool_pMotionGestureRecognizer:getInstance newMotionGesture))
  (event:setPreviousPoint self.previous_pMotionGestureRecognizer)
  (event:setCurrentPoint current)
  (self.scrolledMotionGesturesHandler_pMotionGestureRecognizer:fireEvent event)
  true)
(fn MotionGestureRecognizer.getMotionGesturesHandler [self]
  self.motionGesturesHandler_pMotionGestureRecognizer)
MotionGestureRecognizer

