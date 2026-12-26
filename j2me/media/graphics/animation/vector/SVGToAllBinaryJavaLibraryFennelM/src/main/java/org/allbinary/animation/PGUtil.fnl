;; Generated Code Do Not Modify
;; package org.allbinary.animation
(var PGUtil {})
(tset package.loaded "org.allbinary.animation.PGUtil" PGUtil)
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
(var FixedPoint (java_lazy "org.allbinary.animation.FixedPoint"))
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
(set PGUtil.__index PGUtil)
(set PGUtil.className "PGUtil")
(set PGUtil.javaClassName "org.allbinary.animation.PGUtil")
(fn PGUtil._jinit [self]
  self)
(fn PGUtil.new []
  (PGUtil._jinit (setmetatable {} PGUtil)))
(fn PGUtil.getInstance []
  PGUtil.instance_f)
(fn PGUtil.flattenCubicBezier [self x0 y0 x1 y1 x2 y2 x3 y3 outX outY count maxPoints]
  (var fixedPoint (FixedPoint.getInstance))
  (var steps 10)
  (for [i 1 steps]
    (var t (fixedPoint:div (fixedPoint:toFixed (+ i 0.0)) (fixedPoint:toFixed steps)))
    (var mt (- (band (+ (- fixedPoint.ONE t) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (var mt3 (fixedPoint:mul (fixedPoint:mul mt mt) mt))
    (var mt2t3 (- (band (+ (* 3 (fixedPoint:mul (fixedPoint:mul mt mt) t)) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (var mtt23 (- (band (+ (* 3 (fixedPoint:mul (fixedPoint:mul mt t) t)) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (var t3 (fixedPoint:mul (fixedPoint:mul t t) t))
    (var x (- (band (+ (+ (+ (+ (fixedPoint:mul mt3 x0) (fixedPoint:mul mt2t3 x1)) (fixedPoint:mul mtt23 x2)) (fixedPoint:mul t3 x3)) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (var y (- (band (+ (+ (+ (+ (fixedPoint:mul mt3 y0) (fixedPoint:mul mt2t3 y1)) (fixedPoint:mul mtt23 y2)) (fixedPoint:mul t3 y3)) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (if (< (. count 1) maxPoints)
      (do
        (tset outX (+ (. count 1) 1) x)
        (tset outY (+ (. count 1) 1) y)
        (tset count 1 (- (band (+ (+ (. count 1) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))))
(set PGUtil.instance_f (PGUtil.new))
PGUtil

