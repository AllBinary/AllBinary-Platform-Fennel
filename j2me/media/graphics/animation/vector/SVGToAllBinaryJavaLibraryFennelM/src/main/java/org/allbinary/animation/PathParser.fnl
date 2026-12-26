;; Generated Code Do Not Modify
;; package org.allbinary.animation
(var PathParser {})
(tset package.loaded "org.allbinary.animation.PathParser" PathParser)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var FixedPoint (java_lazy "org.allbinary.animation.FixedPoint"))
(var PGUtil (java_lazy "org.allbinary.animation.PGUtil"))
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
(set PathParser.__index PathParser)
(set PathParser.className "PathParser")
(set PathParser.javaClassName "org.allbinary.animation.PathParser")
(fn PathParser._jinit [self]
  self)
(fn PathParser.new []
  (PathParser._jinit (setmetatable {} PathParser)))
(fn PathParser.tokenize [d]
  (var tokens (BasicArrayListD.new))
  (var sb ((. (require "java.lang.StringBuffer") "new")))
  (do
    (var i 0)
    (while (< i (length d))
      (var c (string.sub d (+ i 1) (+ i 1)))
      (if (or (or (or (or (rawequal c " ") (rawequal c ",")) (rawequal c "\t")) (rawequal c "\n")) (rawequal c "\r"))
        (do
          (if (> (: sb "length") 0)
            (do
              (tokens:add ((. (require "allbinary_java") "to_string") sb))
              (sb:setLength 0)))) (or (or (or (or (or (or (or (or (or (rawequal c "M") (rawequal c "m")) (rawequal c "L")) (rawequal c "l")) (rawequal c "V")) (rawequal c "v")) (rawequal c "C")) (rawequal c "c")) (rawequal c "Z")) (rawequal c "z"))
        (do
          (if (> (: sb "length") 0)
            (do
              (tokens:add ((. (require "allbinary_java") "to_string") sb))
              (sb:setLength 0)))
          (tokens:add ((. (require "allbinary_java") "to_string") c)))
        (do
          (sb:append c)))
      (set i (- (band (+ (+ i 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (if (> (: sb "length") 0)
    (do
      (tokens:add ((. (require "allbinary_java") "to_string") sb))))
  (var res (java_new_array nil (tokens:size)))
  (tokens:toArrayType res)
  res)
(fn PathParser.parsePath [d outX outY maxPoints]
  (var tokens (PathParser.tokenize d))
  (var count {"jt" "I" 1 0})
  (var fixedPoint (FixedPoint.getInstance))
  (var curX 0)
  (var curY 0)
  (var startX 0)
  (var startY 0)
  (var idx 0)
  (while (< idx (or tokens.n (length tokens)))
    (var tok (. tokens (+ ((fn []
      (var java_v idx)
      (set idx (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)) 1)))
    (var cmd (string.sub tok (+ 0 1) (+ 0 1)))
    (if (or (rawequal cmd "M") (rawequal cmd "m"))
      (do
        (var x (fixedPoint:toFixed ((. (require "java.lang.Double") "parseDouble") (. tokens (+ ((fn []
      (var java_v idx)
      (set idx (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)) 1)))))
        (var y (fixedPoint:toFixed ((. (require "java.lang.Double") "parseDouble") (. tokens (+ ((fn []
      (var java_v idx)
      (set idx (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)) 1)))))
        (if (rawequal cmd "m")
          (do
            (set x (- (band (+ (+ x curX) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (set y (- (band (+ (+ y curY) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (set curX x)
        (set curY y)
        (set startX x)
        (set startY y)
        (tset outX (+ (. count 1) 1) curX)
        (tset outY (+ (. count 1) 1) curY)
        (tset count 1 (- (band (+ (+ (. count 1) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))) (or (rawequal cmd "L") (rawequal cmd "l"))
      (do
        (var x (fixedPoint:toFixed ((. (require "java.lang.Double") "parseDouble") (. tokens (+ ((fn []
      (var java_v idx)
      (set idx (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)) 1)))))
        (var y (fixedPoint:toFixed ((. (require "java.lang.Double") "parseDouble") (. tokens (+ ((fn []
      (var java_v idx)
      (set idx (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)) 1)))))
        (if (rawequal cmd "l")
          (do
            (set x (- (band (+ (+ x curX) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (set y (- (band (+ (+ y curY) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (set curX x)
        (set curY y)
        (tset outX (+ (. count 1) 1) curX)
        (tset outY (+ (. count 1) 1) curY)
        (tset count 1 (- (band (+ (+ (. count 1) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))) (or (rawequal cmd "V") (rawequal cmd "v"))
      (do
        (var y (fixedPoint:toFixed ((. (require "java.lang.Double") "parseDouble") (. tokens (+ ((fn []
      (var java_v idx)
      (set idx (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)) 1)))))
        (if (rawequal cmd "v")
          (do
            (set y (- (band (+ (+ y curY) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (set curY y)
        (tset outX (+ (. count 1) 1) curX)
        (tset outY (+ (. count 1) 1) curY)
        (tset count 1 (- (band (+ (+ (. count 1) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))) (or (rawequal cmd "C") (rawequal cmd "c"))
      (do
        (var x1 (fixedPoint:toFixed ((. (require "java.lang.Double") "parseDouble") (. tokens (+ ((fn []
      (var java_v idx)
      (set idx (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)) 1)))))
        (var y1 (fixedPoint:toFixed ((. (require "java.lang.Double") "parseDouble") (. tokens (+ ((fn []
      (var java_v idx)
      (set idx (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)) 1)))))
        (var x2 (fixedPoint:toFixed ((. (require "java.lang.Double") "parseDouble") (. tokens (+ ((fn []
      (var java_v idx)
      (set idx (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)) 1)))))
        (var y2 (fixedPoint:toFixed ((. (require "java.lang.Double") "parseDouble") (. tokens (+ ((fn []
      (var java_v idx)
      (set idx (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)) 1)))))
        (var x3 (fixedPoint:toFixed ((. (require "java.lang.Double") "parseDouble") (. tokens (+ ((fn []
      (var java_v idx)
      (set idx (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)) 1)))))
        (var y3 (fixedPoint:toFixed ((. (require "java.lang.Double") "parseDouble") (. tokens (+ ((fn []
      (var java_v idx)
      (set idx (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)) 1)))))
        (if (rawequal cmd "c")
          (do
            (set x1 (- (band (+ (+ x1 curX) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (set y1 (- (band (+ (+ y1 curY) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (set x2 (- (band (+ (+ x2 curX) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (set y2 (- (band (+ (+ y2 curY) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (set x3 (- (band (+ (+ x3 curX) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (set y3 (- (band (+ (+ y3 curY) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (: (PGUtil.getInstance) "flattenCubicBezier" curX curY x1 y1 x2 y2 x3 y3 outX outY count maxPoints)
        (set curX x3)
        (set curY y3)) (or (rawequal cmd "Z") (rawequal cmd "z"))
      (do
        (set curX startX)
        (set curY startY)
        (tset outX (+ (. count 1) 1) curX)
        (tset outY (+ (. count 1) 1) curY)
        (tset count 1 (- (band (+ (+ (. count 1) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
    (while (and (< idx (or tokens.n (length tokens))) (not (pick-values 1 (PathParser.isCommand (. tokens (+ idx 1))))))
      (if (or (or (or (rawequal cmd "M") (rawequal cmd "m")) (rawequal cmd "L")) (rawequal cmd "l"))
        (do
          (var x (fixedPoint:toFixed ((. (require "java.lang.Double") "parseDouble") (. tokens (+ ((fn []
      (var java_v idx)
      (set idx (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)) 1)))))
          (var y (fixedPoint:toFixed ((. (require "java.lang.Double") "parseDouble") (. tokens (+ ((fn []
      (var java_v idx)
      (set idx (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)) 1)))))
          (if (or (rawequal cmd "m") (rawequal cmd "l"))
            (do
              (set x (- (band (+ (+ x curX) 0x80000000) 0xFFFFFFFF) 0x80000000))
              (set y (- (band (+ (+ y curY) 0x80000000) 0xFFFFFFFF) 0x80000000))))
          (set curX x)
          (set curY y)
          (tset outX (+ (. count 1) 1) curX)
          (tset outY (+ (. count 1) 1) curY)
          (tset count 1 (- (band (+ (+ (. count 1) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))) (or (rawequal cmd "V") (rawequal cmd "v"))
        (do
          (var y (fixedPoint:toFixed ((. (require "java.lang.Double") "parseDouble") (. tokens (+ ((fn []
      (var java_v idx)
      (set idx (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)) 1)))))
          (if (rawequal cmd "v")
            (do
              (set y (- (band (+ (+ y curY) 0x80000000) 0xFFFFFFFF) 0x80000000))))
          (set curY y)
          (tset outX (+ (. count 1) 1) curX)
          (tset outY (+ (. count 1) 1) curY)
          (tset count 1 (- (band (+ (+ (. count 1) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))))
  (. count 1))
(fn PathParser.isCommand [tok]
  (var c (string.sub tok (+ 0 1) (+ 0 1)))
  (>= (- (or (string.find "MmLlVvCcZz" c 1 true) 0) 1) 0))
PathParser

