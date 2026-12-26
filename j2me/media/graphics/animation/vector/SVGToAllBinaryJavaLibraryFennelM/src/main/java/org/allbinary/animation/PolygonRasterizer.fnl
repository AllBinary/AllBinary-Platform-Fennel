;; Generated Code Do Not Modify
;; package org.allbinary.animation
(var PolygonRasterizer {})
(tset package.loaded "org.allbinary.animation.PolygonRasterizer" PolygonRasterizer)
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
(var PathParser (java_lazy "org.allbinary.animation.PathParser"))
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
(set PolygonRasterizer.__index PolygonRasterizer)
(set PolygonRasterizer.className "PolygonRasterizer")
(set PolygonRasterizer.javaClassName "org.allbinary.animation.PolygonRasterizer")
(fn PolygonRasterizer._jinit [self]
  self)
(fn PolygonRasterizer.new []
  (PolygonRasterizer._jinit (setmetatable {} PolygonRasterizer)))
(fn PolygonRasterizer.getInstance []
  PolygonRasterizer.instance_f)
(fn PolygonRasterizer.getPixelBuffer [self svgPath pathX pathY pixelBuffer width height]
  (var pointCount (PathParser.parsePath svgPath pathX pathY (or pathX.n (length pathX))))
  (for [i 0 (- (or pixelBuffer.n (length pixelBuffer)) 1)]
    (tset pixelBuffer (+ i 1) (- 0xFFFFFFFF 0x100000000)))
  (: (PolygonRasterizer.getInstance) "fillPolygon" pathX pathY pointCount pixelBuffer width height (- 0xFFFF00FF 0x100000000))
  pixelBuffer)
(fn PolygonRasterizer.fillPolygon [self polyX polyY numPoints buffer width height colorRGB]
  (if (< numPoints 3)
    (do
      (values))
    (do
      (var fixedPoint (FixedPoint.getInstance))
      (var x (java_typed_array "I" (java_new_array 0 numPoints)))
      (var y (java_typed_array "I" (java_new_array 0 numPoints)))
      (var minY height)
      (var maxY 0)
      (for [i 0 (- numPoints 1)]
        (tset x (+ i 1) (fixedPoint:toInt (. polyX (+ i 1))))
        (tset y (+ i 1) (fixedPoint:toInt (. polyY (+ i 1))))
        (if (< (. y (+ i 1)) minY)
          (do
            (set minY (. y (+ i 1)))))
        (if (> (. y (+ i 1)) maxY)
          (do
            (set maxY (. y (+ i 1))))))
      (if (< minY 0)
        (do
          (set minY 0)))
      (if (>= maxY height)
        (do
          (set maxY (- (band (+ (- height 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (var scanlineX (java_typed_array "I" (java_new_array 0 numPoints)))
      (for [scanY minY maxY]
        (var intersectCount 0)
        (for [i 0 (- numPoints 1)]
          (var next (java_irem (+ i 1) numPoints))
          (var x1 (. x (+ i 1)))
          (var y1 (. y (+ i 1)))
          (var x2 (. x (+ next 1)))
          (var y2 (. y (+ next 1)))
          (if (or (and (< y1 scanY) (>= y2 scanY)) (and (< y2 scanY) (>= y1 scanY)))
            (do
              (if (not (rawequal y2 y1))
                (do
                  (var interX (- (band (+ (+ x1 (java_idiv (- (band (+ (* (- scanY y1) (- x2 x1)) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- y2 y1) 0x80000000) 0xFFFFFFFF) 0x80000000))) 0x80000000) 0xFFFFFFFF) 0x80000000))
                  (do
                    (var (java_a java_i) (values scanlineX ((fn []
      (var java_v intersectCount)
      (set intersectCount (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
                    (tset java_a (+ java_i 1) interX)))))))
        (for [i 0 (- (- (band (+ (- intersectCount 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1)]
          (for [j (+ i 1) (- intersectCount 1)]
            (if (> (. scanlineX (+ i 1)) (. scanlineX (+ j 1)))
              (do
                (var temp (. scanlineX (+ i 1)))
                (tset scanlineX (+ i 1) (. scanlineX (+ j 1)))
                (tset scanlineX (+ j 1) temp)))))
        (var jf_brk_31 false)
        (for [i 0 (- intersectCount 1) 2 &until jf_brk_31]
          (if (>= (- (band (+ (+ i 1) 0x80000000) 0xFFFFFFFF) 0x80000000) intersectCount)
            (do
              (set jf_brk_31 true)))
          (when (not jf_brk_31)
            (var startX (. scanlineX (+ i 1)))
            (var endX (. scanlineX (+ (+ i 1) 1)))
            (if (< startX 0)
              (do
                (set startX 0)))
            (if (>= endX width)
              (do
                (set endX (- (band (+ (- width 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
            (var rowOffset (- (band (+ (* scanY width) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (for [pixelX startX endX]
              (tset buffer (+ (+ rowOffset pixelX) 1) colorRGB))))))))
(fn PolygonRasterizer.main [self args]
  (var width 100)
  (var height 100)
  (var pathX (java_typed_array "I" (java_new_array 0 200)))
  (var pathY (java_typed_array "I" (java_new_array 0 200)))
  (var pixelBuffer (java_typed_array "I" (java_new_array 0 (* width height))))
  (var svgPath "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z")
  (: (PolygonRasterizer.getInstance) "getPixelBuffer" svgPath pathX pathY pixelBuffer width height)
  (values))
(set PolygonRasterizer.instance_f (PolygonRasterizer.new))
PolygonRasterizer

