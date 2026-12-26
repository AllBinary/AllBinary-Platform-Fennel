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
;; package org.allbinary.graphics.draw
(var DrawVerticalStringUtil {})
(tset package.loaded "org.allbinary.graphics.draw.DrawVerticalStringUtil" DrawVerticalStringUtil)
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
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var AndroidUtil (java_lazy "org.allbinary.AndroidUtil"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var TextAnimation (java_lazy "org.allbinary.animation.text.TextAnimation"))
(var Anchor (java_lazy "org.allbinary.graphics.Anchor"))
(var OpenGLFeatureUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureUtil"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set DrawVerticalStringUtil.__index DrawVerticalStringUtil)
(set DrawVerticalStringUtil.className "DrawVerticalStringUtil")
(set DrawVerticalStringUtil.javaClassName "org.allbinary.graphics.draw.DrawVerticalStringUtil")
(fn DrawVerticalStringUtil._init_fields [self]
  (set self.EMPTY_STRING_pDrawVerticalStringUtil (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.anchor_pDrawVerticalStringUtil Anchor.TOP_LEFT)
  (if (= self.charHeight_pDrawVerticalStringUtil nil)
    (do
      (set self.charHeight_pDrawVerticalStringUtil 0)))
  (if (= self.offsetY_pDrawVerticalStringUtil nil)
    (do
      (set self.offsetY_pDrawVerticalStringUtil 0)))
  (set self.offsetXArray_pDrawVerticalStringUtil (. (NullUtil.getInstance) "NULL_INT_ARRAY")))
(fn DrawVerticalStringUtil._jinit [self]
  (DrawVerticalStringUtil._init_fields self)
  self)
(fn DrawVerticalStringUtil.new []
  (DrawVerticalStringUtil._jinit (setmetatable {} DrawVerticalStringUtil)))
(fn DrawVerticalStringUtil.getInstance []
  DrawVerticalStringUtil.instance_f)
(fn DrawVerticalStringUtil.updateMeasurement [self graphics string_]
  (var openGLFeatureUtil (OpenGLFeatureUtil.getInstance))
  (var font (graphics:getFont))
  (set self.charHeight_pDrawVerticalStringUtil (font:getHeight))
  (set self.offsetY_pDrawVerticalStringUtil 0)
  (var isExact (not (pick-values 1 (TextAnimation.isFontTextureOffset))))
  (if isExact
    nil (J2MEUtil.isHTML)
    (do
      (set self.charHeight_pDrawVerticalStringUtil (- (band (+ (+ self.charHeight_pDrawVerticalStringUtil 1) 0x80000000) 0xFFFFFFFF) 0x80000000))) (openGLFeatureUtil:isAnyThreed)
    (do
      (set self.charHeight_pDrawVerticalStringUtil (- (band (+ (+ self.charHeight_pDrawVerticalStringUtil 2) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (if (AndroidUtil.isAndroid)
        nil
        (do
          (set self.offsetY_pDrawVerticalStringUtil (+ 2 (pick-values 1 (java_idiv (- (band (+ (* self.charHeight_pDrawVerticalStringUtil 2) 0x80000000) 0xFFFFFFFF) 0x80000000) 3))))))))
  (var size (length string_))
  (var aChar "\0")
  (var offsetXArray (java_typed_array "I" (java_new_array 0 size)))
  (for [index (- size 1) 0 (- 1)]
    (set aChar (string.sub string_ (+ index 1) (+ index 1)))
    (if isExact
      (do
        (tset offsetXArray (+ index 1) (- (// (pick-values 1 (font:charWidth aChar)) (lshift 1 (band 1 31)))))) (openGLFeatureUtil:isAnyThreed)
      (do
        (tset offsetXArray (+ index 1) (java_idiv (font:charWidth aChar) 2)))))
  (set self.offsetXArray_pDrawVerticalStringUtil offsetXArray))
(fn DrawVerticalStringUtil.paintVerticle [self graphics string_ x y anchor]
  (var size (length string_))
  (var aChar "\0")
  (for [index (- size 1) 0 (- 1)]
    (set aChar (string.sub string_ (+ index 1) (+ index 1)))
    (graphics:drawChar aChar (- (band (+ (+ x (. self.offsetXArray_pDrawVerticalStringUtil (+ index 1))) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (+ y (* self.charHeight_pDrawVerticalStringUtil index)) self.offsetY_pDrawVerticalStringUtil) 0x80000000) 0xFFFFFFFF) 0x80000000) anchor)))
(fn DrawVerticalStringUtil.drawCenterString [self graphics string_ offset length_jf x y]
  (var width (// (pick-values 1 (: (graphics:getFont) "substringWidth" string_ offset length_jf)) (lshift 1 (band 1 31))))
  (var (try_ok try_error try_value) (pcall (fn []
      (graphics:drawSubstring string_ offset length_jf (- (band (+ (- x width) 0x80000000) 0xFFFFFFFF) 0x80000000) y self.anchor_pDrawVerticalStringUtil)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (StringMaker.new) "append" "Exception: stringLength: ") "appendint" (length string_)) "append" " offset: ") "appendint" offset) "append" " currentLength: ") "appendint" length_jf)) self "drawCenterString")))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn DrawVerticalStringUtil.drawCenterStrings [self graphics stringArray maxWidth x y]
  (var extraLines 0)
  (for [index 0 (- (or stringArray.n (length stringArray)) 1)]
    (var string_ (. stringArray (+ index 1)))
    (if (not (rawequal string_ self.EMPTY_STRING_pDrawVerticalStringUtil))
      (do
        (var width (: (graphics:getFont) "stringWidth" string_))
        (var minTotalLines 1)
        (if (> width maxWidth)
          (do
            (set minTotalLines (- (band (+ (+ (pick-values 1 (java_idiv width maxWidth)) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (var linePortion (java_idiv (length string_) minTotalLines))
        (var offset 0)
        (var currentLength linePortion)
        (var size (length string_))
        (while (< offset size)
          (if (> (- (band (+ (+ offset currentLength) 0x80000000) 0xFFFFFFFF) 0x80000000) size)
            (do
              (set currentLength (- (band (+ (- size offset) 0x80000000) 0xFFFFFFFF) 0x80000000))))
          (if (not (rawequal (- (band (+ (+ offset currentLength) 0x80000000) 0xFFFFFFFF) 0x80000000) size))
            (do
              (while (and (> currentLength 0) (not (rawequal (string.sub (. stringArray (+ index 1)) (+ (- (band (+ (+ offset currentLength) 0x80000000) 0xFFFFFFFF) 0x80000000) 1) (+ (- (band (+ (+ offset currentLength) 0x80000000) 0xFFFFFFFF) 0x80000000) 1)) " ")))
                (set currentLength (- (band (+ (- currentLength 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
              (if (<= currentLength 4)
                (do
                  (set currentLength linePortion)))))
          (self:drawCenterString graphics string_ offset currentLength x (- (band (+ (+ (* y 1) (* (+ (* index 1) ((fn []
      (var java_v extraLines)
      (set extraLines (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))) self.charHeight_pDrawVerticalStringUtil)) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (set offset (- (band (+ (+ offset currentLength) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (set currentLength linePortion))
        (set extraLines (- (band (+ (- extraLines 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))))
(set DrawVerticalStringUtil.instance_f (DrawVerticalStringUtil.new))
DrawVerticalStringUtil

