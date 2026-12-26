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
;; package org.allbinary.graphics.color
(var BasicColorUtil {})
(tset package.loaded "org.allbinary.graphics.color.BasicColorUtil" BasicColorUtil)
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
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set BasicColorUtil.__index BasicColorUtil)
(set BasicColorUtil.className "BasicColorUtil")
(set BasicColorUtil.javaClassName "org.allbinary.graphics.color.BasicColorUtil")
(fn BasicColorUtil._init_fields [self]
  (set self.ZERO_ARRAY (java_new_array nil 0))
  (set self.ALPHA (- 0xFF000000 0x100000000))
  (set self.isAlpha true)
  (set self.ffOpaque true))
(fn BasicColorUtil._jinit [self]
  (BasicColorUtil._init_fields self)
  self)
(fn BasicColorUtil.new []
  (BasicColorUtil._jinit (setmetatable {} BasicColorUtil)))
(fn BasicColorUtil.getInstance []
  BasicColorUtil.instance_f)
(fn BasicColorUtil.getRGB [self red green blue]
  (var value 0)
  (if self.isAlpha
    (do
      (if self.ffOpaque
        (do
          (set value self.ALPHA)))))
  (set value (bor (- (band (+ (lshift red (band 16 31)) 0x80000000) 0xffffffff) 0x80000000) value))
  (set value (bor (- (band (+ (lshift green (band 8 31)) 0x80000000) 0xffffffff) 0x80000000) value))
  (set value (bor blue value))
  value)
(fn BasicColorUtil.getARGB [self alphaValue r g b]
  (- (band (+ (+ (+ (+ (band (- (band (+ (lshift alphaValue (band 24 31)) 0x80000000) 0xffffffff) 0x80000000) self.ALPHA) (band (- (band (+ (lshift r (band 16 31)) 0x80000000) 0xffffffff) 0x80000000) 0x00FF0000)) (band (- (band (+ (lshift g (band 8 31)) 0x80000000) 0xffffffff) 0x80000000) 0x0000FF00)) (band b 0x000000FF)) 0x80000000) 0xFFFFFFFF) 0x80000000))
(fn BasicColorUtil.get [self alphaValue color]
  (- (band (+ (+ (band (- (band (+ (lshift alphaValue (band 24 31)) 0x80000000) 0xffffffff) 0x80000000) self.ALPHA) color) 0x80000000) 0xFFFFFFFF) 0x80000000))
(fn BasicColorUtil.invert [self color]
  (- (band (+ (bor (- 0xFFFFFF color) self.ALPHA) 0x80000000) 0xFFFFFFFF) 0x80000000))
(set BasicColorUtil.instance_f (BasicColorUtil.new))
BasicColorUtil

