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
;; package org.allbinary.animation
(var IndependentVectorExplosionRotationAnimationFactory {})
(tset package.loaded "org.allbinary.animation.IndependentVectorExplosionRotationAnimationFactory" IndependentVectorExplosionRotationAnimationFactory)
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
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var VectorInfo (java_lazy "org.allbinary.vector.VectorInfo"))
(var ProceduralAnimationInterfaceFactoryInterface (require "org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var IndexedAnimation (java_lazy "org.allbinary.animation.IndexedAnimation"))
(var VectorAnimationFactoryInterface (java_lazy "org.allbinary.animation.VectorAnimationFactoryInterface"))
(var VectorExplosionGenerator (java_lazy "org.allbinary.animation.VectorExplosionGenerator"))
(var VectorRotationGenerator (java_lazy "org.allbinary.animation.VectorRotationGenerator"))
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
(set IndependentVectorExplosionRotationAnimationFactory.__index IndependentVectorExplosionRotationAnimationFactory)
(set IndependentVectorExplosionRotationAnimationFactory.className "IndependentVectorExplosionRotationAnimationFactory")
(set IndependentVectorExplosionRotationAnimationFactory.javaClassName "org.allbinary.animation.IndependentVectorExplosionRotationAnimationFactory")
(set IndependentVectorExplosionRotationAnimationFactory.java_implements " ProceduralAnimationInterfaceFactoryInterface ")
(do
  (set IndependentVectorExplosionRotationAnimationFactory.java_interfaces (fn []
      [ProceduralAnimationInterfaceFactoryInterface])))
(fn IndependentVectorExplosionRotationAnimationFactory._init_fields [self]
  (set self.framePoints_pIndependentVectorExplosionRotationAnimationFactory (. (NullUtil.getInstance) "NULL_INT_ARRAY_ARRAY_ARRAY"))
  (if (= self.vectorInfo_pIndependentVectorExplosionRotationAnimationFactory nil)
    (do
      (set self.vectorInfo_pIndependentVectorExplosionRotationAnimationFactory nil)))
  (if (= self.basicColor_pIndependentVectorExplosionRotationAnimationFactory nil)
    (do
      (set self.basicColor_pIndependentVectorExplosionRotationAnimationFactory nil)))
  (if (= self.vectorAnimationFactoryInterface_pIndependentVectorExplosionRotationAnimationFactory nil)
    (do
      (set self.vectorAnimationFactoryInterface_pIndependentVectorExplosionRotationAnimationFactory nil)))
  (set self.vectorExplosionGenerator_pIndependentVectorExplosionRotationAnimationFactory (VectorExplosionGenerator.getInstance)))
(fn IndependentVectorExplosionRotationAnimationFactory._jinit [self vectorInfo basicColor vectorAnimationFactoryInterface]
  (IndependentVectorExplosionRotationAnimationFactory._init_fields self)
  (set self.vectorInfo_pIndependentVectorExplosionRotationAnimationFactory vectorInfo)
  (set self.basicColor_pIndependentVectorExplosionRotationAnimationFactory basicColor)
  (set self.vectorAnimationFactoryInterface_pIndependentVectorExplosionRotationAnimationFactory vectorAnimationFactoryInterface)
  (self:init)
  self)
(fn IndependentVectorExplosionRotationAnimationFactory.new [...]
  (var self (setmetatable {} IndependentVectorExplosionRotationAnimationFactory))
  (IndependentVectorExplosionRotationAnimationFactory._jinit self ...)
  self)
(fn IndependentVectorExplosionRotationAnimationFactory.init [self]
  (set self.framePoints_pIndependentVectorExplosionRotationAnimationFactory (: (VectorRotationGenerator.getInstance) "getInstance" self.vectorInfo_pIndependentVectorExplosionRotationAnimationFactory)))
(fn IndependentVectorExplosionRotationAnimationFactory.getInstanceAnimation [self animationInterface]
  (var frame 0)
  (if (not (rawequal animationInterface nil))
    (do
      (var rotationAnimationInterface animationInterface)
      (set frame (rotationAnimationInterface:getFrame))))
  (var points (self.vectorExplosionGenerator_pIndependentVectorExplosionRotationAnimationFactory:getInstance (. self.framePoints_pIndependentVectorExplosionRotationAnimationFactory (+ frame 1)) 6 self.vectorExplosionGenerator_pIndependentVectorExplosionRotationAnimationFactory.ROTATION))
  (self.vectorAnimationFactoryInterface_pIndependentVectorExplosionRotationAnimationFactory:getInstance points self.basicColor_pIndependentVectorExplosionRotationAnimationFactory))
IndependentVectorExplosionRotationAnimationFactory

