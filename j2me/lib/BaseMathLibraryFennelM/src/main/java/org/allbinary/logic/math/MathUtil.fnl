;; Generated Code Do Not Modify
;; package org.allbinary.logic.math
(var MathUtil {})
(tset package.loaded "org.allbinary.logic.math.MathUtil" MathUtil)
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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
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
(set MathUtil.__index MathUtil)
(set MathUtil.className "MathUtil")
(set MathUtil.javaClassName "org.allbinary.logic.math.MathUtil")
(fn MathUtil._init_fields [self]
  (set self.ACCURACY_pMathUtil 100))
(fn MathUtil._jinit [self]
  (MathUtil._init_fields self)
  self)
(fn MathUtil.new []
  (MathUtil._jinit (setmetatable {} MathUtil)))
(fn MathUtil.getInstance []
  MathUtil.instance_f)
(fn MathUtil.getTotalDigits [self digits]
  (var digits digits)
  (var total 0)
  (while (> digits 0)
    (set digits (java_idiv digits 10))
    (set total (- (band (+ (+ total 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  total)
(fn MathUtil.sqrt [self value]
  (if (<= value 1)
    (do
      value)
    (do
      (var accumulated (// value (lshift 1 (band 1 31))))
      (var result (// (- (band (+ (+ accumulated (pick-values 1 (java_idiv value accumulated))) 0x80000000) 0xFFFFFFFF) 0x80000000) (lshift 1 (band 1 31))))
      (var jf_brk_22 false)
      (while (not jf_brk_22)
        (set accumulated result)
        (set result (// (- (band (+ (+ accumulated (pick-values 1 (java_idiv value accumulated))) 0x80000000) 0xFFFFFFFF) 0x80000000) (lshift 1 (band 1 31))))
        (when (not (> accumulated result)) (set jf_brk_22 true)))
      accumulated)))
(fn MathUtil.sqrtd [self x]
  (if (rawequal x 0)
    (do
      0.0)
    (do
      (if (< x 0)
        (do
          (- 1.0))
        (do
          (var result (+ x 0.0))
          (for [index 0 (- self.ACCURACY_pMathUtil 1)]
            (set result (/ (+ result (/ (+ x 0.0) result)) 2.0)))
          result)))))
(fn MathUtil.abs [self value]
  ((fn []
      (if (< value 0)
        (do
          (- (band (+ (- value) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (do
          value)))))
(fn MathUtil.abslong [self value]
  ((fn []
      (if (< value 0)
        (do
          (- value))
        (do
          value)))))
(fn MathUtil.min [self value value2]
  ((fn []
      (if (<= value value2)
        (do
          value)
        (do
          value2)))))
(fn MathUtil.max [self value value2]
  ((fn []
      (if (>= value value2)
        (do
          value)
        (do
          value2)))))
(set MathUtil.instance_f (MathUtil.new))
MathUtil

