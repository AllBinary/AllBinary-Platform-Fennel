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
(var DrawStringUtil {})
(tset package.loaded "org.allbinary.graphics.draw.DrawStringUtil" DrawStringUtil)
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
(set DrawStringUtil.__index DrawStringUtil)
(set DrawStringUtil.className "DrawStringUtil")
(set DrawStringUtil.javaClassName "org.allbinary.graphics.draw.DrawStringUtil")
(fn DrawStringUtil._init_fields [self]
  (set self.EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.anchor Anchor.TOP_LEFT))
(fn DrawStringUtil._jinit [self]
  (DrawStringUtil._init_fields self)
  self)
(fn DrawStringUtil.new []
  (DrawStringUtil._jinit (setmetatable {} DrawStringUtil)))
(fn DrawStringUtil.getInstance []
  DrawStringUtil.instance_f)
(fn DrawStringUtil.drawCenterString [self graphics string_ offset length_jf x y]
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
(fn DrawStringUtil.drawCenterStrings [self graphics stringArray maxWidth charHeight x y]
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
      value))) charHeight)))
          (set offset (+ offset currentLength))
          (set currentLength linePortion))
        (set extraLines (- extraLines 1))))))
(set DrawStringUtil.instance_f (DrawStringUtil.new))
DrawStringUtil

