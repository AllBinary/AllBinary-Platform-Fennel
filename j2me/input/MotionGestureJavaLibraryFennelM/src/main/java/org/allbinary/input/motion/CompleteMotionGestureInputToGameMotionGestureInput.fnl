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
(var CompleteMotionGestureInputToGameMotionGestureInput {})
(tset package.loaded "org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput" CompleteMotionGestureInputToGameMotionGestureInput)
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
(var TouchMotionGestureFactory (java_lazy "org.allbinary.input.motion.gesture.TouchMotionGestureFactory"))
(var MotionGestureConfiguration (java_lazy "org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration"))
(var MotionGestureConfigurationFactory (java_lazy "org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory"))
(var DiagonalDownLeftTouchInputToGameKeyEventAction (java_lazy "org.allbinary.input.motion.touch.action.DiagonalDownLeftTouchInputToGameKeyEventAction"))
(var DiagonalDownRightTouchInputToGameKeyEventAction (java_lazy "org.allbinary.input.motion.touch.action.DiagonalDownRightTouchInputToGameKeyEventAction"))
(var DiagonalUpLeftTouchInputToGameKeyEventAction (java_lazy "org.allbinary.input.motion.touch.action.DiagonalUpLeftTouchInputToGameKeyEventAction"))
(var DiagonalUpRightTouchInputToGameKeyEventAction (java_lazy "org.allbinary.input.motion.touch.action.DiagonalUpRightTouchInputToGameKeyEventAction"))
(var DownTouchInputToGameKeyEventAction (java_lazy "org.allbinary.input.motion.touch.action.DownTouchInputToGameKeyEventAction"))
(var LeftTouchInputToGameKeyEventAction (java_lazy "org.allbinary.input.motion.touch.action.LeftTouchInputToGameKeyEventAction"))
(var ReleaseTouchInputToGameKeyEventAction (java_lazy "org.allbinary.input.motion.touch.action.ReleaseTouchInputToGameKeyEventAction"))
(var RightTouchInputToGameKeyEventAction (java_lazy "org.allbinary.input.motion.touch.action.RightTouchInputToGameKeyEventAction"))
(var UpTouchInputToGameKeyEventAction (java_lazy "org.allbinary.input.motion.touch.action.UpTouchInputToGameKeyEventAction"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set CompleteMotionGestureInputToGameMotionGestureInput.__index CompleteMotionGestureInputToGameMotionGestureInput)
(set CompleteMotionGestureInputToGameMotionGestureInput.className "CompleteMotionGestureInputToGameMotionGestureInput")
(set CompleteMotionGestureInputToGameMotionGestureInput.javaClassName "org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput")
(fn CompleteMotionGestureInputToGameMotionGestureInput._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn CompleteMotionGestureInputToGameMotionGestureInput._jinit [self]
  (CompleteMotionGestureInputToGameMotionGestureInput._init_fields self)
  self)
(fn CompleteMotionGestureInputToGameMotionGestureInput.new []
  (CompleteMotionGestureInputToGameMotionGestureInput._jinit (setmetatable {} CompleteMotionGestureInputToGameMotionGestureInput)))
(fn CompleteMotionGestureInputToGameMotionGestureInput.getInstance []
  CompleteMotionGestureInputToGameMotionGestureInput.instance_f)
(fn CompleteMotionGestureInputToGameMotionGestureInput.init [self]
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (PreLogUtil.put "Compound Motion Gestures" self commonStrings.INIT)
      (var motionGestureConfiguration (MotionGestureConfigurationFactory.getInstance))
      (var touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
      (var list_jf (BasicArrayListD.new))
      (list_jf:add touchMotionGestureFactory.DIAGONAL_DOWN_LEFT)
      (motionGestureConfiguration:addMotionGestureAction list_jf (DiagonalDownLeftTouchInputToGameKeyEventAction.getInstance))
      (set list_jf (BasicArrayListD.new))
      (list_jf:add touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT)
      (motionGestureConfiguration:addMotionGestureAction list_jf (DiagonalDownRightTouchInputToGameKeyEventAction.getInstance))
      (set list_jf (BasicArrayListD.new))
      (list_jf:add touchMotionGestureFactory.DIAGONAL_UP_LEFT)
      (motionGestureConfiguration:addMotionGestureAction list_jf (DiagonalUpLeftTouchInputToGameKeyEventAction.getInstance))
      (set list_jf (BasicArrayListD.new))
      (list_jf:add touchMotionGestureFactory.DIAGONAL_UP_RIGHT)
      (motionGestureConfiguration:addMotionGestureAction list_jf (DiagonalUpRightTouchInputToGameKeyEventAction.getInstance))
      (set list_jf (BasicArrayListD.new))
      (list_jf:add touchMotionGestureFactory.LEFT)
      (motionGestureConfiguration:addMotionGestureAction list_jf (LeftTouchInputToGameKeyEventAction.getInstance))
      (set list_jf (BasicArrayListD.new))
      (list_jf:add touchMotionGestureFactory.RIGHT)
      (motionGestureConfiguration:addMotionGestureAction list_jf (RightTouchInputToGameKeyEventAction.getInstance))
      (set list_jf (BasicArrayListD.new))
      (list_jf:add touchMotionGestureFactory.DOWN)
      (motionGestureConfiguration:addMotionGestureAction list_jf (DownTouchInputToGameKeyEventAction.getInstance))
      (set list_jf (BasicArrayListD.new))
      (list_jf:add touchMotionGestureFactory.UP)
      (motionGestureConfiguration:addMotionGestureAction list_jf (UpTouchInputToGameKeyEventAction.getInstance))
      (set list_jf (BasicArrayListD.new))
      (list_jf:add touchMotionGestureFactory.RELEASED)
      (motionGestureConfiguration:addMotionGestureAction list_jf (ReleaseTouchInputToGameKeyEventAction.getInstance))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.INIT e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(set CompleteMotionGestureInputToGameMotionGestureInput.instance_f (CompleteMotionGestureInputToGameMotionGestureInput.new))
CompleteMotionGestureInputToGameMotionGestureInput

