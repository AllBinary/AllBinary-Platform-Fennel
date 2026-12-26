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
;; package org.allbinary.logic.math
(var BasicDecimal {})
(tset package.loaded "org.allbinary.logic.math.BasicDecimal" BasicDecimal)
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
(var ScaleFactorFactory (java_lazy "org.allbinary.logic.math.ScaleFactorFactory"))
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
(set BasicDecimal.__index BasicDecimal)
(set BasicDecimal.className "BasicDecimal")
(set BasicDecimal.javaClassName "org.allbinary.logic.math.BasicDecimal")
(fn BasicDecimal._init_fields [self]
  (if (= self.units_pBasicDecimal nil)
    (do
      (set self.units_pBasicDecimal 0)))
  (if (= self.scaled_pBasicDecimal nil)
    (do
      (set self.scaled_pBasicDecimal 0)))
  (set self.factor_pBasicDecimal (. (ScaleFactorFactory.getInstance) "DEFAULT_SCALE_FACTOR"))
  (set self.factorValue_pBasicDecimal (. (ScaleFactorFactory.getInstance) "DEFAULT_SCALE_VALUE")))
(fn BasicDecimal.createBigDecimal [bigDecimal]
  (BasicDecimal.new (bigDecimal:getUnscaled)))
(fn BasicDecimal._jinit [self units]
  (BasicDecimal._init_fields self)
  (set self.units_pBasicDecimal units)
  (self:updateScaled)
  self)
(fn BasicDecimal.new [...]
  (var self (setmetatable {} BasicDecimal))
  (BasicDecimal._jinit self ...)
  self)
(fn BasicDecimal.setint [self value]
  (set self.units_pBasicDecimal value)
  (self:updateScaled)
  (values))
(fn BasicDecimal.setlong [self value]
  (set self.units_pBasicDecimal value)
  (self:updateScaled)
  (values))
(tset BasicDecimal "set" (fn [self bigDecimal]
  (set self.units_pBasicDecimal (bigDecimal:getUnscaled))
  (self:updateScaled)
  (values)))
(fn BasicDecimal.addint [self value]
  (set self.units_pBasicDecimal (+ self.units_pBasicDecimal value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.addlong [self value]
  (set self.units_pBasicDecimal (+ self.units_pBasicDecimal value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.add [self bigDecimal]
  (set self.units_pBasicDecimal (+ self.units_pBasicDecimal (bigDecimal:getUnscaled)))
  (self:updateScaled)
  (values))
(fn BasicDecimal.subtractint [self value]
  (set self.units_pBasicDecimal (- self.units_pBasicDecimal value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.subtractlong [self value]
  (set self.units_pBasicDecimal (- self.units_pBasicDecimal value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.subtract [self bigDecimal]
  (set self.units_pBasicDecimal (- self.units_pBasicDecimal (bigDecimal:getUnscaled)))
  (self:updateScaled)
  (values))
(fn BasicDecimal.multiplyint [self value]
  (set self.units_pBasicDecimal (* self.units_pBasicDecimal value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.multiplylong [self value]
  (set self.units_pBasicDecimal (* self.units_pBasicDecimal value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.multiply [self bigDecimal]
  (set self.units_pBasicDecimal (* self.units_pBasicDecimal (bigDecimal:getUnscaled)))
  (self:updateScaled)
  (values))
(fn BasicDecimal.divideint [self value]
  (set self.units_pBasicDecimal (java_ldiv self.units_pBasicDecimal value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.dividelong [self value]
  (set self.units_pBasicDecimal (java_ldiv self.units_pBasicDecimal value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.divide [self bigDecimal]
  (set self.units_pBasicDecimal (java_ldiv self.units_pBasicDecimal (bigDecimal:getUnscaled)))
  (self:updateScaled)
  (values))
(fn BasicDecimal.getUnscaled [self]
  self.units_pBasicDecimal)
(fn BasicDecimal.updateScaled [self]
  (set self.scaled_pBasicDecimal (- (band (+ (pick-values 1 (java_ldiv self.units_pBasicDecimal self.factorValue_pBasicDecimal)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
(fn BasicDecimal.getScaled [self]
  self.scaled_pBasicDecimal)
(fn BasicDecimal.toString [self]
  ((. (require "java.lang.Long") "toString") self.units_pBasicDecimal))
(do
  (set BasicDecimal.__tostring (fn [self]
      (self:toString))))
(fn BasicDecimal.getScaledFactor [self]
  self.factor_pBasicDecimal)
(fn BasicDecimal.getScaledFactorValue [self]
  self.factorValue_pBasicDecimal)
(set BasicDecimal.ZERO_BIGDECIMAL (BasicDecimal.new 0))
BasicDecimal

