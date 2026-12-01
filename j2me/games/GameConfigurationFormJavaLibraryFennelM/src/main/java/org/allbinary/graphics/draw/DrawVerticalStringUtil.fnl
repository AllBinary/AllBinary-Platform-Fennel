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
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var AndroidUtil (java_lazy "org.allbinary.AndroidUtil"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var Anchor (java_lazy "org.allbinary.graphics.Anchor"))
(var OpenGLFeatureUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureUtil"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set DrawVerticalStringUtil.__index DrawVerticalStringUtil)
(set DrawVerticalStringUtil.className "DrawVerticalStringUtil")
(set DrawVerticalStringUtil.javaClassName "org.allbinary.graphics.draw.DrawVerticalStringUtil")
(fn DrawVerticalStringUtil._init_fields [self]
  (set self.EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.anchor Anchor.TOP_LEFT)
  (if (= self.charHeight nil)
    (do
      (set self.charHeight 0)))
  (if (= self.offsetY nil)
    (do
      (set self.offsetY 0)))
  (set self.offsetXArray (. (NullUtil.getInstance) "NULL_INT_ARRAY")))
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
  (set self.charHeight (font:getHeight))
  (set self.offsetY 0)
  (if (J2MEUtil.isHTML)
    (do
      (set self.charHeight (+ self.charHeight 1))) (openGLFeatureUtil:isAnyThreed)
    (do
      (set self.charHeight (+ self.charHeight 2))
      (if (AndroidUtil.isAndroid)
        nil
        (do
          (set self.offsetY (+ 2 (pick-values 1 (java_idiv (* self.charHeight 2) 3))))))))
  (var size (length string_))
  (var aChar "\0")
  (var offsetXArray (java_typed_array "I" (java_new_array 0 size)))
  (for [index (- size 1) 0 (- 1)]
    (set aChar (string.sub string_ (+ index 1) (+ index 1)))
    (if (openGLFeatureUtil:isAnyThreed)
      (do
        (tset offsetXArray (+ index 1) (/ (font:charWidth aChar) 2)))))
  (set self.offsetXArray offsetXArray))
(fn DrawVerticalStringUtil.paintVerticle [self graphics string_ x y anchor]
  (var size (length string_))
  (var aChar "\0")
  (for [index (- size 1) 0 (- 1)]
    (set aChar (string.sub string_ (+ index 1) (+ index 1)))
    (graphics:drawChar aChar (+ x (. self.offsetXArray (+ index 1))) (+ (+ y (* self.charHeight index)) self.offsetY) anchor)))
(fn DrawVerticalStringUtil.drawCenterString [self graphics string_ offset length_jf x y]
  (var width (// (pick-values 1 (: (graphics:getFont) "substringWidth" string_ offset length_jf)) (lshift 1 1)))
  (var (try_ok try_error try_value) (pcall (fn []
      (graphics:drawSubstring string_ offset length_jf (- x width) y self.anchor)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.put (tostring (: (: (: (: (: (: (StringMaker.new) "append" "Exception: stringLength: ") "appendint" (length string_)) "append" " offset: ") "appendint" offset) "append" " currentLength: ") "appendint" length_jf)) self "drawCenterString"))))
(fn DrawVerticalStringUtil.drawCenterStrings [self graphics stringArray maxWidth x y]
  (var extraLines 0)
  (for [index 0 (- (or stringArray.n (length stringArray)) 1)]
    (var string_ (. stringArray (+ index 1)))
    (if (not (rawequal string_ self.EMPTY_STRING))
      (do
        (var width (: (graphics:getFont) "stringWidth" string_))
        (var minTotalLines 1)
        (if (> width maxWidth)
          (do
            (set minTotalLines (+ (pick-values 1 (java_idiv width maxWidth)) 1))))
        (var linePortion (java_idiv (length string_) minTotalLines))
        (var offset 0)
        (var currentLength linePortion)
        (var size (length string_))
        (while (< offset size)
          (if (> (+ offset currentLength) size)
            (do
              (set currentLength (- size offset))))
          (if (not (rawequal (+ offset currentLength) size))
            (do
              (while (and (> currentLength 0) (not (rawequal (: (. stringArray (+ index 1)) "charAt" (+ offset currentLength)) " ")))
                (set currentLength (- currentLength 1)))
              (if (<= currentLength 4)
                (do
                  (set currentLength linePortion)))))
          (self:drawCenterString graphics string_ offset currentLength x (+ y (* (+ index ((fn []
      (var value extraLines)
      (set extraLines (+ value 1))
      value))) self.charHeight)))
          (set offset (+ offset currentLength))
          (set currentLength linePortion))
        (set extraLines (- extraLines 1))))))
(set DrawVerticalStringUtil.instance_f (DrawVerticalStringUtil.new))
DrawVerticalStringUtil

