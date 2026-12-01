;; Generated Code Do Not Modify
;; package org.allbinary.logic.math
(var MathUtil {})
(tset package.loaded "org.allbinary.logic.math.MathUtil" MathUtil)
(require "java.lang.String")
(fn java_lazy [name]
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set MathUtil.__index MathUtil)
(set MathUtil.className "MathUtil")
(set MathUtil.javaClassName "org.allbinary.logic.math.MathUtil")
(fn MathUtil._init_fields [self]
  (set self.ACCURACY 100))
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
    (set total (+ total 1)))
  total)
(fn MathUtil.sqrt [self value]
  (if (<= value 1)
    (do
      value)
    (do
      (var accumulated (// value (lshift 1 1)))
      (var result (// (+ accumulated (pick-values 1 (java_idiv value accumulated))) (lshift 1 1)))
      (var jf_brk_15 false)
      (while (not jf_brk_15)
        (set accumulated result)
        (set result (// (+ accumulated (pick-values 1 (java_idiv value accumulated))) (lshift 1 1)))
        (when (not (> accumulated result)) (set jf_brk_15 true)))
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
          (for [index 0 (- self.ACCURACY 1)]
            (set result (/ (+ result (/ (+ x 0.0) result)) 2.0)))
          result)))))
(fn MathUtil.abs [self value]
  ((fn []
      (if (< value 0)
        (do
          (- value))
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

