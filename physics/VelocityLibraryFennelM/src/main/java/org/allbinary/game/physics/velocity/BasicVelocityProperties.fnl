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
;; package org.allbinary.game.physics.velocity
(var BasicVelocityProperties {})
(tset package.loaded "org.allbinary.game.physics.velocity.BasicVelocityProperties" BasicVelocityProperties)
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
(var Direction (java_lazy "org.allbinary.direction.Direction"))
(var DirectionUtil (java_lazy "org.allbinary.direction.DirectionUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BasicDecimal (java_lazy "org.allbinary.logic.math.BasicDecimal"))
(var AxisMathVectorUtil (java_lazy "org.allbinary.logic.math.vector.AxisMathVectorUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Angle (java_lazy "org.allbinary.math.Angle"))
(var PositionStrings (java_lazy "org.allbinary.math.PositionStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicVelocityInterface (require "org.allbinary.game.physics.velocity.BasicVelocityInterface"))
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
(set BasicVelocityProperties.__index BasicVelocityProperties)
(set BasicVelocityProperties.className "BasicVelocityProperties")
(set BasicVelocityProperties.javaClassName "org.allbinary.game.physics.velocity.BasicVelocityProperties")
(set BasicVelocityProperties.java_implements " BasicVelocityInterface ")
(do
  (set BasicVelocityProperties.java_interfaces (fn []
      [BasicVelocityInterface])))
(fn BasicVelocityProperties._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.velocityXBasicDecimal nil)
    (do
      (set self.velocityXBasicDecimal nil)))
  (if (= self.velocityYBasicDecimal nil)
    (do
      (set self.velocityYBasicDecimal nil)))
  (if (= self.velocityZBasicDecimal nil)
    (do
      (set self.velocityZBasicDecimal nil)))
  (set self.axisMathVectorUtil_pBasicVelocityProperties (AxisMathVectorUtil.getInstance))
  (set self.directionUtil (DirectionUtil.getInstance)))
(fn BasicVelocityProperties._jinit [self]
  (BasicVelocityProperties._init_fields self)
  (set self.velocityXBasicDecimal (BasicDecimal.new 0))
  (set self.velocityYBasicDecimal (BasicDecimal.new 0))
  (set self.velocityZBasicDecimal (BasicDecimal.new 0))
  self)
(fn BasicVelocityProperties.new [...]
  (var self (setmetatable {} BasicVelocityProperties))
  (BasicVelocityProperties._jinit self ...)
  self)
(fn BasicVelocityProperties.zero [self]
  (self.velocityXBasicDecimal:setint 0)
  (self.velocityYBasicDecimal:setint 0)
  (self.velocityZBasicDecimal:setint 0)
  (values))
(fn BasicVelocityProperties.getVelocityXBasicDecimalP [self]
  self.velocityXBasicDecimal)
(fn BasicVelocityProperties.getVelocityYBasicDecimalP [self]
  self.velocityYBasicDecimal)
(fn BasicVelocityProperties.getVelocityZBasicDecimalP [self]
  self.velocityZBasicDecimal)
(fn BasicVelocityProperties.setVelocityWithBigDecimalAndDirection [self magnitudeBasicDecimal direction otherDirection]
  (var angle (self.directionUtil:getAngle direction))
  (var otherAngle (self.directionUtil:getAngle otherDirection))
  (self:setVelocityWithBigDecimal magnitudeBasicDecimal angle otherAngle)
  (values))
(fn BasicVelocityProperties.setVelocityWithDirection [self magnitude direction otherDirection]
  (var angle (self.directionUtil:getAngle direction))
  (var otherAngle (self.directionUtil:getAngle otherDirection))
  (self:setVelocity magnitude angle otherAngle)
  (values))
(fn BasicVelocityProperties.addVelocityWithBigDecimalAndDirection [self magnitudeBasicDecimal direction otherDirection]
  (var angle (self.directionUtil:getAngle direction))
  (var otherAngle (self.directionUtil:getAngle otherDirection))
  (self:addVelocityWithBigDecimal magnitudeBasicDecimal angle otherAngle)
  (values))
(fn BasicVelocityProperties.addVelocityWithDirection [self magnitude direction otherDirection]
  (var angle (self.directionUtil:getAngle direction))
  (var otherAngle (self.directionUtil:getAngle otherDirection))
  (self:addVelocity magnitude angle otherAngle)
  (values))
(fn BasicVelocityProperties.setVelocityWithBigDecimal [self magnitudeBasicDecimal angle otherAngle]
  (var magnitude (magnitudeBasicDecimal:getUnscaled))
  (self:setVelocity magnitude angle otherAngle)
  (values))
(fn BasicVelocityProperties.addVelocityWithBigDecimal [self magnitudeBasicDecimal angle otherAngle]
  (var magnitude (magnitudeBasicDecimal:getUnscaled))
  (self:addVelocity magnitude angle otherAngle)
  (values))
(fn BasicVelocityProperties.setVelocity [self magnitude angle otherAngle]
  (self:setVelocityi magnitude (angle:getValue) (otherAngle:getValue))
  (values))
(fn BasicVelocityProperties.addVelocity [self magnitude angle otherAngle]
  (self:addVelocityi magnitude (angle:getValue) (otherAngle:getValue))
  (values))
(fn BasicVelocityProperties.setVelocityi [self magnitude angle otherAngle]
  (var xVector (pick-values 1 (java_ldiv (self.axisMathVectorUtil_pBasicVelocityProperties:calculateX magnitude angle) (self.velocityXBasicDecimal:getScaledFactorValue))))
  (var yVector (pick-values 1 (java_ldiv (self.axisMathVectorUtil_pBasicVelocityProperties:calculateY magnitude angle) (self.velocityYBasicDecimal:getScaledFactorValue))))
  (var zVector (pick-values 1 (java_ldiv (self.axisMathVectorUtil_pBasicVelocityProperties:calculateZ magnitude otherAngle) (self.velocityZBasicDecimal:getScaledFactorValue))))
  (self.velocityXBasicDecimal:setlong xVector)
  (self.velocityYBasicDecimal:setlong yVector)
  (self.velocityZBasicDecimal:setlong zVector)
  (values))
(fn BasicVelocityProperties.addVelocityi [self magnitude angle otherAngle]
  (var xVector (pick-values 1 (java_ldiv (self.axisMathVectorUtil_pBasicVelocityProperties:calculateX magnitude angle) (self.velocityXBasicDecimal:getScaledFactorValue))))
  (var yVector (pick-values 1 (java_ldiv (self.axisMathVectorUtil_pBasicVelocityProperties:calculateY magnitude angle) (self.velocityYBasicDecimal:getScaledFactorValue))))
  (var zVector (pick-values 1 (java_ldiv (self.axisMathVectorUtil_pBasicVelocityProperties:calculateZ magnitude otherAngle) (self.velocityZBasicDecimal:getScaledFactorValue))))
  (self.velocityXBasicDecimal:addlong xVector)
  (self.velocityYBasicDecimal:addlong yVector)
  (self.velocityZBasicDecimal:addlong zVector)
  (values))
(fn BasicVelocityProperties.toString [self]
  (var commonSeps (CommonSeps.getInstance))
  (var positionStrings (PositionStrings.getInstance))
  (var stringBuffer (StringMaker.new))
  (var stringUtil (StringUtil.getInstance))
  (stringBuffer:append "Velocity ")
  (stringBuffer:append positionStrings.X_LABEL)
  (stringBuffer:append (stringUtil:toString self.velocityXBasicDecimal))
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append positionStrings.Y_LABEL)
  (stringBuffer:append (stringUtil:toString self.velocityYBasicDecimal))
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append positionStrings.Z_LABEL)
  (stringBuffer:append (stringUtil:toString self.velocityZBasicDecimal))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set BasicVelocityProperties.__tostring (fn [self]
      (self:toString))))
BasicVelocityProperties

