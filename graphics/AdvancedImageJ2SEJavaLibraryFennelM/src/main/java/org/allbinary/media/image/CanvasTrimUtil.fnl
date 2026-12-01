;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.media.image
(var CanvasTrimUtil {})
(tset package.loaded "org.allbinary.media.image.CanvasTrimUtil" CanvasTrimUtil)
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
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var IOException (java_lazy "java.io.IOException"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var ImageProcessedVisitor (java_lazy "org.allbinary.media.image.ImageProcessedVisitor"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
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
(set CanvasTrimUtil.__index CanvasTrimUtil)
(set CanvasTrimUtil.className "CanvasTrimUtil")
(set CanvasTrimUtil.javaClassName "org.allbinary.media.image.CanvasTrimUtil")
(fn CanvasTrimUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.stringUtil (StringUtil.getInstance)))
(fn CanvasTrimUtil._jinit [self]
  (CanvasTrimUtil._init_fields self)
  self)
(fn CanvasTrimUtil.new []
  (CanvasTrimUtil._jinit (setmetatable {} CanvasTrimUtil)))
(fn CanvasTrimUtil.getInstance []
  CanvasTrimUtil.instance_f)
(fn CanvasTrimUtil.process [self imageProcessorInput cutCanvasFromLeftReduction cutCanvasFromTopReduction cutCanvasFromRightReduction cutCanvasFromBottomReduction visitor]
  (var bufferedImageArray (imageProcessorInput:getBufferedImageArray))
  (var subBufferedImageArray (java_new_array nil (or bufferedImageArray.n (length bufferedImageArray))))
  (var size (or bufferedImageArray.n (length bufferedImageArray)))
  (var bufferedImage nil)
  (for [index 0 (- size 1)]
    (set bufferedImage (. bufferedImageArray (+ index 1)))
    (tset subBufferedImageArray (+ index 1) (bufferedImage:getSubimage cutCanvasFromLeftReduction cutCanvasFromTopReduction (- (- (bufferedImage:getWidth) cutCanvasFromLeftReduction) cutCanvasFromRightReduction) (- (- (bufferedImage:getHeight) cutCanvasFromTopReduction) cutCanvasFromBottomReduction)))
    (visitor:visit (. subBufferedImageArray (+ index 1)) self.stringUtil.EMPTY_STRING index)))
(set CanvasTrimUtil.instance_f (CanvasTrimUtil.new))
CanvasTrimUtil

