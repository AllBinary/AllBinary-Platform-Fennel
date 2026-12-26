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
;; package org.allbinary.game.ai.path
(var BasicDirectionAIHelper {})
(tset package.loaded "org.allbinary.game.ai.path.BasicDirectionAIHelper" BasicDirectionAIHelper)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var Direction (java_lazy "org.allbinary.direction.Direction"))
(var DirectionFactory (java_lazy "org.allbinary.direction.DirectionFactory"))
(var AngleIncrementInfo (java_lazy "org.allbinary.math.AngleIncrementInfo"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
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
(set BasicDirectionAIHelper.__index BasicDirectionAIHelper)
(set BasicDirectionAIHelper.className "BasicDirectionAIHelper")
(set BasicDirectionAIHelper.javaClassName "org.allbinary.game.ai.path.BasicDirectionAIHelper")
(fn BasicDirectionAIHelper._init_fields [self]
  (if (= self.name_f_pBasicDirectionAIHelper nil)
    (do
      (set self.name_f_pBasicDirectionAIHelper nil)))
  (if (= self.angleInfo_pBasicDirectionAIHelper nil)
    (do
      (set self.angleInfo_pBasicDirectionAIHelper nil))))
(fn BasicDirectionAIHelper._jinit [self name angleInfo]
  (BasicDirectionAIHelper._init_fields self)
  (set self.name_f_pBasicDirectionAIHelper name)
  (set self.angleInfo_pBasicDirectionAIHelper angleInfo)
  self)
(fn BasicDirectionAIHelper.new [...]
  (var self (setmetatable {} BasicDirectionAIHelper))
  (BasicDirectionAIHelper._jinit self ...)
  self)
(fn BasicDirectionAIHelper.turnAI [self frame]
  (var keyDirection (- 1))
  (var directionAngle (: (self.angleInfo_pBasicDirectionAIHelper:getAngleIncrementInfo) "getFrameAngle" frame))
  (var angle (self.angleInfo_pBasicDirectionAIHelper:getAngle))
  (var degrees (- (band (+ (pick-values 1 (math.abs (- (band (+ (- directionAngle angle) 0x80000000) 0xFFFFFFFF) 0x80000000))) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (< degrees 180)
    (do
      (if (> angle directionAngle)
        (do
          (set keyDirection Canvas.LEFT)) (< angle directionAngle)
        (do
          (set keyDirection Canvas.RIGHT))))
    (do
      (if (> angle directionAngle)
        (do
          (set keyDirection Canvas.RIGHT)) (< angle directionAngle)
        (do
          (set keyDirection Canvas.LEFT)))))
  keyDirection)
(fn BasicDirectionAIHelper.getAIKeyPressed [self frame]
  (var angle (- (band (+ (pick-values 1 (: (self.angleInfo_pBasicDirectionAIHelper:getAngleIncrementInfo) "getFrameAngle" ((. (require "allbinary_java") "number_value") frame "intValue"))) 0x8000) 0xFFFF) 0x8000))
  (if (not (rawequal (self.angleInfo_pBasicDirectionAIHelper:getAngle) angle))
    (do
      (self:turnAI ((. (require "allbinary_java") "number_value") frame "intValue")))
    (do
      Canvas.UP)))
(fn BasicDirectionAIHelper.getAIKeyPressedFromDirection [self geographicMapDirectionData]
  (var keyDirection (- 1))
  (var angleIncrementInfo (self.angleInfo_pBasicDirectionAIHelper:getAngleIncrementInfo))
  (var directionFactory (DirectionFactory.getInstance))
  (if (rawequal geographicMapDirectionData directionFactory.DOWN)
    (do
      (set keyDirection (self:getAIKeyPressed angleIncrementInfo.DOWN_FRAME))) (rawequal geographicMapDirectionData directionFactory.UP)
    (do
      (set keyDirection (self:getAIKeyPressed angleIncrementInfo.UP_FRAME))) (rawequal geographicMapDirectionData directionFactory.LEFT)
    (do
      (set keyDirection (self:getAIKeyPressed angleIncrementInfo.LEFT_FRAME))) (rawequal geographicMapDirectionData directionFactory.RIGHT)
    (do
      (set keyDirection (self:getAIKeyPressed angleIncrementInfo.RIGHT_FRAME))))
  keyDirection)
(fn BasicDirectionAIHelper.getAngleInfoP [self]
  self.angleInfo_pBasicDirectionAIHelper)
(fn BasicDirectionAIHelper.getName [self]
  self.name_f_pBasicDirectionAIHelper)
BasicDirectionAIHelper

