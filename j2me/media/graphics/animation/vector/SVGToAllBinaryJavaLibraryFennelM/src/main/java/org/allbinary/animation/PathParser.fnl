;; Generated Code Do Not Modify
;; package org.allbinary.animation
(var PathParser {})
(tset package.loaded "org.allbinary.animation.PathParser" PathParser)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var FixedPoint (java_lazy "org.allbinary.animation.FixedPoint"))
(var PGUtil (java_lazy "org.allbinary.animation.PGUtil"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
  (for [i 0 (- (length d) 1)]
    (var c (string.sub d (+ i 1) (+ i 1)))
    (if (or (or (or (or (rawequal c " ") (rawequal c ",")) (rawequal c "\t")) (rawequal c "\n")) (rawequal c "\r"))
      (do
        (if (> (: sb "length") 0)
          (do
            (tokens:add (tostring sb))
            (sb:setLength 0)))) (or (or (or (or (or (or (or (or (or (rawequal c "M") (rawequal c "m")) (rawequal c "L")) (rawequal c "l")) (rawequal c "V")) (rawequal c "v")) (rawequal c "C")) (rawequal c "c")) (rawequal c "Z")) (rawequal c "z"))
      (do
        (if (> (: sb "length") 0)
          (do
            (tokens:add (tostring sb))
            (sb:setLength 0)))
        (tokens:add (tostring c)))
      (do
        (sb:append c))))
  (if (> (: sb "length") 0)
    (do
      (tokens:add (tostring sb))))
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
      (var value idx)
      (set idx (+ value 1))
      value)) 1)))
    (var cmd (string.sub tok (+ 0 1) (+ 0 1)))
    (if (or (rawequal cmd "M") (rawequal cmd "m"))
      (do
        (var x (fixedPoint:toFixed (tonumber (. tokens (+ ((fn []
      (var value idx)
      (set idx (+ value 1))
      value)) 1)))))
        (var y (fixedPoint:toFixed (tonumber (. tokens (+ ((fn []
      (var value idx)
      (set idx (+ value 1))
      value)) 1)))))
        (if (rawequal cmd "m")
          (do
            (set x (+ x curX))
            (set y (+ y curY))))
        (set curX x)
        (set curY y)
        (set startX x)
        (set startY y)
        (tset outX (+ (. count 1) 1) curX)
        (tset outY (+ (. count 1) 1) curY)
        (tset count 1 (+ (. count 1) 1))) (or (rawequal cmd "L") (rawequal cmd "l"))
      (do
        (var x (fixedPoint:toFixed (tonumber (. tokens (+ ((fn []
      (var value idx)
      (set idx (+ value 1))
      value)) 1)))))
        (var y (fixedPoint:toFixed (tonumber (. tokens (+ ((fn []
      (var value idx)
      (set idx (+ value 1))
      value)) 1)))))
        (if (rawequal cmd "l")
          (do
            (set x (+ x curX))
            (set y (+ y curY))))
        (set curX x)
        (set curY y)
        (tset outX (+ (. count 1) 1) curX)
        (tset outY (+ (. count 1) 1) curY)
        (tset count 1 (+ (. count 1) 1))) (or (rawequal cmd "V") (rawequal cmd "v"))
      (do
        (var y (fixedPoint:toFixed (tonumber (. tokens (+ ((fn []
      (var value idx)
      (set idx (+ value 1))
      value)) 1)))))
        (if (rawequal cmd "v")
          (do
            (set y (+ y curY))))
        (set curY y)
        (tset outX (+ (. count 1) 1) curX)
        (tset outY (+ (. count 1) 1) curY)
        (tset count 1 (+ (. count 1) 1))) (or (rawequal cmd "C") (rawequal cmd "c"))
      (do
        (var x1 (fixedPoint:toFixed (tonumber (. tokens (+ ((fn []
      (var value idx)
      (set idx (+ value 1))
      value)) 1)))))
        (var y1 (fixedPoint:toFixed (tonumber (. tokens (+ ((fn []
      (var value idx)
      (set idx (+ value 1))
      value)) 1)))))
        (var x2 (fixedPoint:toFixed (tonumber (. tokens (+ ((fn []
      (var value idx)
      (set idx (+ value 1))
      value)) 1)))))
        (var y2 (fixedPoint:toFixed (tonumber (. tokens (+ ((fn []
      (var value idx)
      (set idx (+ value 1))
      value)) 1)))))
        (var x3 (fixedPoint:toFixed (tonumber (. tokens (+ ((fn []
      (var value idx)
      (set idx (+ value 1))
      value)) 1)))))
        (var y3 (fixedPoint:toFixed (tonumber (. tokens (+ ((fn []
      (var value idx)
      (set idx (+ value 1))
      value)) 1)))))
        (if (rawequal cmd "c")
          (do
            (set x1 (+ x1 curX))
            (set y1 (+ y1 curY))
            (set x2 (+ x2 curX))
            (set y2 (+ y2 curY))
            (set x3 (+ x3 curX))
            (set y3 (+ y3 curY))))
        (: (PGUtil.getInstance) "flattenCubicBezier" curX curY x1 y1 x2 y2 x3 y3 outX outY count maxPoints)
        (set curX x3)
        (set curY y3)) (or (rawequal cmd "Z") (rawequal cmd "z"))
      (do
        (set curX startX)
        (set curY startY)
        (tset outX (+ (. count 1) 1) curX)
        (tset outY (+ (. count 1) 1) curY)
        (tset count 1 (+ (. count 1) 1))))
    (while (and (< idx (or tokens.n (length tokens))) (not (pick-values 1 (PathParser.isCommand (. tokens (+ idx 1))))))
      (if (or (or (or (rawequal cmd "M") (rawequal cmd "m")) (rawequal cmd "L")) (rawequal cmd "l"))
        (do
          (var x (fixedPoint:toFixed (tonumber (. tokens (+ ((fn []
      (var value idx)
      (set idx (+ value 1))
      value)) 1)))))
          (var y (fixedPoint:toFixed (tonumber (. tokens (+ ((fn []
      (var value idx)
      (set idx (+ value 1))
      value)) 1)))))
          (if (or (rawequal cmd "m") (rawequal cmd "l"))
            (do
              (set x (+ x curX))
              (set y (+ y curY))))
          (set curX x)
          (set curY y)
          (tset outX (+ (. count 1) 1) curX)
          (tset outY (+ (. count 1) 1) curY)
          (tset count 1 (+ (. count 1) 1))) (or (rawequal cmd "V") (rawequal cmd "v"))
        (do
          (var y (fixedPoint:toFixed (tonumber (. tokens (+ ((fn []
      (var value idx)
      (set idx (+ value 1))
      value)) 1)))))
          (if (rawequal cmd "v")
            (do
              (set y (+ y curY))))
          (set curY y)
          (tset outX (+ (. count 1) 1) curX)
          (tset outY (+ (. count 1) 1) curY)
          (tset count 1 (+ (. count 1) 1))))))
  (. count 1))
(fn PathParser.isCommand [tok]
  (var c (string.sub tok (+ 0 1) (+ 0 1)))
  (>= (- (or (string.find "MmLlVvCcZz" c 1 true) 0) 1) 0))
PathParser

