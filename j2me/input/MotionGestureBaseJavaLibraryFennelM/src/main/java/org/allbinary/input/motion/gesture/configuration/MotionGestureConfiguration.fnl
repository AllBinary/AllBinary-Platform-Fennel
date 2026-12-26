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
;; package org.allbinary.input.motion.gesture.configuration
(var MotionGestureConfiguration {})
(tset package.loaded "org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration" MotionGestureConfiguration)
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
(var CompleteMotionGestureInputEvent (java_lazy "org.allbinary.game.input.CompleteMotionGestureInputEvent"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var MotionGestureToMotionGestureActionAssociation (java_lazy "org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set MotionGestureConfiguration.__index MotionGestureConfiguration)
(set MotionGestureConfiguration.className "MotionGestureConfiguration")
(set MotionGestureConfiguration.javaClassName "org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration")
(fn MotionGestureConfiguration._init_fields [self]
  (set self.diagonalMotionGestureAllowed_pMotionGestureConfiguration true)
  (set self.diagonalTolerance_pMotionGestureConfiguration 7)
  (set self.minimumMotionGesture_pMotionGestureConfiguration 9)
  (set self.button_pMotionGestureConfiguration (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.color_pMotionGestureConfiguration (. (BasicColorFactory.getInstance) "BLUE"))
  (set self.executingActions_pMotionGestureConfiguration true)
  (set self.mouseButtonMask_pMotionGestureConfiguration 0)
  (set self.activeCommands_pMotionGestureConfiguration (BasicArrayListD.new)))
(fn MotionGestureConfiguration._jinit [self]
  (MotionGestureConfiguration._init_fields self)
  self)
(fn MotionGestureConfiguration.new [...]
  (var self (setmetatable {} MotionGestureConfiguration))
  (MotionGestureConfiguration._jinit self ...)
  self)
(fn MotionGestureConfiguration.addMotionGestureAction [self list_jf commandAction]
  (self.activeCommands_pMotionGestureConfiguration:add (MotionGestureToMotionGestureActionAssociation.new list_jf commandAction))
  (values))
(fn MotionGestureConfiguration.clearMotionGestureAction [self]
  (self.activeCommands_pMotionGestureConfiguration:clear)
  (values))
(fn MotionGestureConfiguration.getAssociateCommandActionsList [self]
  self.activeCommands_pMotionGestureConfiguration)
(fn MotionGestureConfiguration.isDiagonalMotionGestureAllowed [self]
  self.diagonalMotionGestureAllowed_pMotionGestureConfiguration)
(fn MotionGestureConfiguration.isExecutingActionsAllowed [self]
  self.executingActions_pMotionGestureConfiguration)
(fn MotionGestureConfiguration.setExecutingActionsAllowed [self executingActionAllowed]
  (set self.executingActions_pMotionGestureConfiguration executingActionAllowed))
(fn MotionGestureConfiguration.setDiagonalMotionGestureAllowed [self diagonalMotionGestureAllowed]
  (set self.diagonalMotionGestureAllowed_pMotionGestureConfiguration diagonalMotionGestureAllowed))
(fn MotionGestureConfiguration.getDiagonalTolerance [self]
  self.diagonalTolerance_pMotionGestureConfiguration)
(fn MotionGestureConfiguration.setDiagonalTolerance [self diagonalTolerance]
  (set self.diagonalTolerance_pMotionGestureConfiguration diagonalTolerance))
(fn MotionGestureConfiguration.getMinimumMotionGesture [self]
  self.minimumMotionGesture_pMotionGestureConfiguration)
(fn MotionGestureConfiguration.setMinimumMotionGesture [self minimumMotionGesture]
  (set self.minimumMotionGesture_pMotionGestureConfiguration minimumMotionGesture))
(fn MotionGestureConfiguration.getButton [self]
  self.button_pMotionGestureConfiguration)
(fn MotionGestureConfiguration.setButton [self button]
  (set self.button_pMotionGestureConfiguration button))
(fn MotionGestureConfiguration.getColor [self]
  self.color_pMotionGestureConfiguration)
(fn MotionGestureConfiguration.setColor [self color]
  (set self.color_pMotionGestureConfiguration color))
(fn MotionGestureConfiguration.getMouseButtonMask [self]
  self.mouseButtonMask_pMotionGestureConfiguration)
(fn MotionGestureConfiguration.setMouseButtonMask [self mouseButtonMask]
  (set self.mouseButtonMask_pMotionGestureConfiguration mouseButtonMask))
MotionGestureConfiguration

