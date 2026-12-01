;; Generated Code Do Not Modify
;; package org.allbinary.animation
(var PGUtil {})
(tset package.loaded "org.allbinary.animation.PGUtil" PGUtil)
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
(var FixedPoint (java_lazy "org.allbinary.animation.FixedPoint"))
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
    (var mt (- fixedPoint.ONE t))
    (var mt3 (fixedPoint:mul (fixedPoint:mul mt mt) mt))
    (var mt2t3 (* 3 (fixedPoint:mul (fixedPoint:mul mt mt) t)))
    (var mtt23 (* 3 (fixedPoint:mul (fixedPoint:mul mt t) t)))
    (var t3 (fixedPoint:mul (fixedPoint:mul t t) t))
    (var x (+ (+ (+ (fixedPoint:mul mt3 x0) (fixedPoint:mul mt2t3 x1)) (fixedPoint:mul mtt23 x2)) (fixedPoint:mul t3 x3)))
    (var y (+ (+ (+ (fixedPoint:mul mt3 y0) (fixedPoint:mul mt2t3 y1)) (fixedPoint:mul mtt23 y2)) (fixedPoint:mul t3 y3)))
    (if (< (. count 1) maxPoints)
      (do
        (tset outX (+ (. count 1) 1) x)
        (tset outY (+ (. count 1) 1) y)
        (tset count 1 (+ (. count 1) 1))))))
(set PGUtil.instance_f (PGUtil.new))
PGUtil

