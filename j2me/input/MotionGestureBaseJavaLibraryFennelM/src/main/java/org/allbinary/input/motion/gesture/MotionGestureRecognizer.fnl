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
(set MotionGestureRecognizer.__index MotionGestureRecognizer)
(set MotionGestureRecognizer.className "MotionGestureRecognizer")
(set MotionGestureRecognizer.javaClassName "org.allbinary.input.motion.gesture.MotionGestureRecognizer")
(fn MotionGestureRecognizer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.j2seMath (J2SEMath.getInstance))
  (set self.origin (. (PointFactory.getInstance) "ZERO_ZERO"))
  (set self.previous self.origin)
  (set self.intermediate self.origin)
  (set self.line (Line.new self.origin self.origin))
  (if (= self.motionGesturesHandler nil)
    (do
      (set self.motionGesturesHandler nil)))
  (if (= self.movedMotionGesturesHandler nil)
    (do
      (set self.movedMotionGesturesHandler nil)))
  (if (= self.scrolledMotionGesturesHandler nil)
    (do
      (set self.scrolledMotionGesturesHandler nil)))
  (if (= self.motionEventCircularPool nil)
    (do
      (set self.motionEventCircularPool nil))))
(fn MotionGestureRecognizer._jinit [self id]
  (MotionGestureRecognizer._init_fields self)
  (set self.motionEventCircularPool (MotionEventCircularPool.createPool id))
  (var motionGesturesHandler (BasicEventHandler.new))
  (var movedMotionGesturesHandler motionGesturesHandler)
  (var scrolledMotionGesturesHandler motionGesturesHandler)
  (var (try_ok try_error try_value) (pcall (fn []
      (set motionGesturesHandler (BasicMotionGesturesHandler.getInstance))
      (set movedMotionGesturesHandler (MovedMotionGesturesHandler.getInstance))
      (set scrolledMotionGesturesHandler (ScrolledMotionGesturesHandler.getInstance)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
  (set self.motionGesturesHandler motionGesturesHandler)
  (set self.movedMotionGesturesHandler movedMotionGesturesHandler)
  (set self.scrolledMotionGesturesHandler scrolledMotionGesturesHandler)
  self)
(fn MotionGestureRecognizer.new [...]
  (var self (setmetatable {} MotionGestureRecognizer))
  (MotionGestureRecognizer._jinit self ...)
  self)
(fn MotionGestureRecognizer.processPressedMotionEvent [self current deviceId button]
  (set self.intermediate self.origin)
  (set self.previous self.origin)
  (var event (self.motionEventCircularPool:getInstance (. (TouchMotionGestureFactory.getInstance) "PRESSED")))
  (event:setPreviousPoint self.previous)
  (event:setCurrentPoint current)
  (self.motionGesturesHandler:fireEvent event)
  true)
(fn MotionGestureRecognizer.processReleasedMotionEvent [self current deviceId button]
  (var event (self.motionEventCircularPool:getInstance (. (TouchMotionGestureFactory.getInstance) "RELEASED")))
  (event:setPreviousPoint self.previous)
  (event:setCurrentPoint current)
  (self.motionGesturesHandler:fireEvent event)
  true)
(fn MotionGestureRecognizer.processDraggedMotionEvent [self current deviceId buttonMask]
  (if (or (rawequal self.previous self.origin) (rawequal self.intermediate self.origin))
    (do
      (set self.previous current)
      (set self.intermediate current)
      (values))
    (do
      (self.line:setP1 self.previous)
      (self.line:setP2 current)
      (var minimumMotionGesture (: (MotionGestureConfigurationFactory.getInstance) "getMinimumMotionGesture"))
      (if (and (< (self.j2seMath:abs (+ (self.line:getDeltaX) 0.0)) minimumMotionGesture) (< (self.j2seMath:abs (+ (self.line:getDeltaY) 0.0)) minimumMotionGesture))
        (do
          (set self.intermediate current)
          (values))
        (do
          (var gradient (self.line:getGradient))
          (var absGradient (+ (self.j2seMath:abs gradient) 0.0))
          (var conf (MotionGestureConfigurationFactory.getInstance))
          (var touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
          (var newMotionGesture touchMotionGestureFactory.NO_MOTION)
          (var diagonalToleranceHigher 12.0)
          (var diagonalToleranceLower 12.0)
          (if (conf:isDiagonalMotionGestureAllowed)
            (do
              (set diagonalToleranceHigher (+ (- 90 (conf:getDiagonalTolerance)) 0.0))
              (set diagonalToleranceLower (+ (conf:getDiagonalTolerance) 0.0))))
          (if (> absGradient (math.tan (math.rad diagonalToleranceHigher)))
            (do
              (if (> (self.line:getDeltaY) 0)
                (do
                  (set newMotionGesture touchMotionGestureFactory.UP))
                (do
                  (set newMotionGesture touchMotionGestureFactory.DOWN))))
            (do
              (if (< absGradient (math.tan (math.rad diagonalToleranceLower)))
                (do
                  (if (> (self.line:getDeltaX) 0)
                    (do
                      (set newMotionGesture touchMotionGestureFactory.LEFT))
                    (do
                      (set newMotionGesture touchMotionGestureFactory.RIGHT))))
                (do
                  (if (> gradient 0.0)
                    (do
                      (if (> (self.line:getDeltaX) 0)
                        (do
                          (set newMotionGesture touchMotionGestureFactory.DIAGONAL_UP_LEFT))
                        (do
                          (set newMotionGesture touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT))))
                    (do
                      (if (> (self.line:getDeltaX) 0)
                        (do
                          (set newMotionGesture touchMotionGestureFactory.DIAGONAL_DOWN_LEFT))
                        (do
                          (set newMotionGesture touchMotionGestureFactory.DIAGONAL_UP_RIGHT)))))))))
          (set self.previous current)
          (set self.intermediate current)
          (var event (self.motionEventCircularPool:getInstance newMotionGesture))
          (event:setPreviousPoint self.previous)
          (event:setCurrentPoint current)
          (self.motionGesturesHandler:fireEvent event)
          (values))))))
(fn MotionGestureRecognizer.processMovedMotionEvent [self current deviceId button]
  (var event (self.motionEventCircularPool:getInstance (. (TouchMotionGestureFactory.getInstance) "NO_MOTION")))
  (event:setPreviousPoint self.previous)
  (event:setCurrentPoint current)
  (self.movedMotionGesturesHandler:fireEvent event)
  true)
(fn MotionGestureRecognizer.processScrolledMotionEvent [self current deviceId button]
  (var touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
  (var newMotionGesture touchMotionGestureFactory.NO_MOTION)
  (if (> button 0)
    (do
      (set newMotionGesture touchMotionGestureFactory.SCROLL_UP)) (< button 0)
    (do
      (set newMotionGesture touchMotionGestureFactory.SCROLL_DOWN)))
  (var event (self.motionEventCircularPool:getInstance newMotionGesture))
  (event:setPreviousPoint self.previous)
  (event:setCurrentPoint current)
  (self.scrolledMotionGesturesHandler:fireEvent event)
  true)
(fn MotionGestureRecognizer.getMotionGesturesHandler [self]
  self.motionGesturesHandler)
MotionGestureRecognizer

