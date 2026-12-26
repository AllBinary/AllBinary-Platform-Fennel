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
;; package org.allbinary.animation.compound
(var CompoundAnimationInterfaceFactory {})
(tset package.loaded "org.allbinary.animation.compound.CompoundAnimationInterfaceFactory" CompoundAnimationInterfaceFactory)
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
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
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
(set CompoundAnimationInterfaceFactory.__index CompoundAnimationInterfaceFactory)
(set CompoundAnimationInterfaceFactory.className "CompoundAnimationInterfaceFactory")
(set CompoundAnimationInterfaceFactory.javaClassName "org.allbinary.animation.compound.CompoundAnimationInterfaceFactory")
(set CompoundAnimationInterfaceFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set CompoundAnimationInterfaceFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn CompoundAnimationInterfaceFactory._init_fields [self]
  (if (= self.basicAnimationInterfaceFactoryInterfaceArrayP nil)
    (do
      (set self.basicAnimationInterfaceFactoryInterfaceArrayP nil)))
  (if (= self.animationBehaviorFactory nil)
    (do
      (set self.animationBehaviorFactory nil))))
(fn CompoundAnimationInterfaceFactory._jinit [self basicAnimationInterfaceFactoryInterfaceArray animationBehaviorFactory]
  (CompoundAnimationInterfaceFactory._init_fields self)
  (set self.basicAnimationInterfaceFactoryInterfaceArrayP basicAnimationInterfaceFactoryInterfaceArray)
  (set self.animationBehaviorFactory animationBehaviorFactory)
  self)
(fn CompoundAnimationInterfaceFactory.new [...]
  (var self (setmetatable {} CompoundAnimationInterfaceFactory))
  (CompoundAnimationInterfaceFactory._jinit self ...)
  self)
(fn CompoundAnimationInterfaceFactory.getInstance [self instanceId]
  (var size (or self.basicAnimationInterfaceFactoryInterfaceArrayP.n (length self.basicAnimationInterfaceFactoryInterfaceArrayP)))
  (var animationInterfaceArray (self:createArray size))
  (for [index 0 (- size 1)]
    (tset animationInterfaceArray (+ index 1) (: (. self.basicAnimationInterfaceFactoryInterfaceArrayP (+ index 1)) "getInstance" instanceId)))
  (self:createAnimation animationInterfaceArray))
(fn CompoundAnimationInterfaceFactory.createArray [self size]
  (. (NullAnimationFactory.getFactoryInstance) "EMPTY_ARRAY"))
(fn CompoundAnimationInterfaceFactory.createAnimation [self animationInterfaceArray]
  (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))
(fn CompoundAnimationInterfaceFactory.getBasicAnimationInterfaceFactoryInterfaceArray [self]
  self.basicAnimationInterfaceFactoryInterfaceArrayP)
(fn CompoundAnimationInterfaceFactory.setInitialScale [self scaleProperties]
  (var size (or self.basicAnimationInterfaceFactoryInterfaceArrayP.n (length self.basicAnimationInterfaceFactoryInterfaceArrayP)))
  (for [index 0 (- size 1)]
    (: (. self.basicAnimationInterfaceFactoryInterfaceArrayP (+ index 1)) "setInitialScale" scaleProperties)))
CompoundAnimationInterfaceFactory

