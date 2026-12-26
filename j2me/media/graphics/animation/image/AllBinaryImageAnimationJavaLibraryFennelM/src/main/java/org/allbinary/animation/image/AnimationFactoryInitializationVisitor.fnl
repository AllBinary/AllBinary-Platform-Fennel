;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.animation.image
(var AnimationFactoryInitializationVisitor {})
(tset package.loaded "org.allbinary.animation.image.AnimationFactoryInitializationVisitor" AnimationFactoryInitializationVisitor)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var PositionStrings (java_lazy "org.allbinary.math.PositionStrings"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set AnimationFactoryInitializationVisitor.__index AnimationFactoryInitializationVisitor)
(set AnimationFactoryInitializationVisitor.className "AnimationFactoryInitializationVisitor")
(set AnimationFactoryInitializationVisitor.javaClassName "org.allbinary.animation.image.AnimationFactoryInitializationVisitor")
(fn AnimationFactoryInitializationVisitor._init_fields [self]
  (if (= self.width nil)
    (do
      (set self.width 0)))
  (if (= self.height nil)
    (do
      (set self.height 0)))
  (if (= self.dx nil)
    (do
      (set self.dx 0)))
  (if (= self.dy nil)
    (do
      (set self.dy 0)))
  (if (= self.originalDx nil)
    (do
      (set self.originalDx 0)))
  (if (= self.originalDy nil)
    (do
      (set self.originalDy 0))))
(fn AnimationFactoryInitializationVisitor._jinit [self]
  (AnimationFactoryInitializationVisitor._init_fields self)
  self)
(fn AnimationFactoryInitializationVisitor.new []
  (AnimationFactoryInitializationVisitor._jinit (setmetatable {} AnimationFactoryInitializationVisitor)))
(fn AnimationFactoryInitializationVisitor.visit [self] nil)
(fn AnimationFactoryInitializationVisitor.toString [self]
  (var commonSeps (CommonSeps.getInstance))
  (var commonLabels (CommonLabels.getInstance))
  (var stringBuffer (StringMaker.new))
  (: (stringBuffer:append (. (PositionStrings.getInstance) "DX_LABEL")) "appendfloat" (+ self.dx 0.0))
  (: (stringBuffer:append (. (PositionStrings.getInstance) "DY_LABEL")) "appendfloat" (+ self.dy 0.0))
  (stringBuffer:append commonLabels.WIDTH_LABEL)
  (stringBuffer:appendint self.width)
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append commonLabels.HEIGHT_LABEL)
  (stringBuffer:appendint self.height)
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set AnimationFactoryInitializationVisitor.__tostring (fn [self]
      (self:toString))))
AnimationFactoryInitializationVisitor

