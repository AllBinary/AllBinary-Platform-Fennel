;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2023 AllBinary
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
(var ImageJ2MEScaleUtil {})
(tset package.loaded "org.allbinary.media.image.ImageJ2MEScaleUtil" ImageJ2MEScaleUtil)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PlaynImmutableImage (java_lazy "org.microemu.device.playn.PlaynImmutableImage"))
(var PlaynMutableImage (java_lazy "org.microemu.device.playn.PlaynMutableImage"))
(var Canvas (java_lazy "playn.core.Canvas"))
(var CoreImage (java_lazy "playn.core.CoreImage"))
(var ImageImpl (java_lazy "playn.core.ImageImpl"))
(var PlayN (java_lazy "playn.core.PlayN"))
(var HtmlGraphics (java_lazy "playn.html.HtmlGraphics"))
(var HtmlImage (java_lazy "playn.html.HtmlImage"))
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
(set ImageJ2MEScaleUtil.__index ImageJ2MEScaleUtil)
(set ImageJ2MEScaleUtil.className "ImageJ2MEScaleUtil")
(set ImageJ2MEScaleUtil.javaClassName "org.allbinary.media.image.ImageJ2MEScaleUtil")
(fn ImageJ2MEScaleUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn ImageJ2MEScaleUtil.getInstance []
  ImageJ2MEScaleUtil.instance_f)
(fn ImageJ2MEScaleUtil._jinit [self]
  (ImageJ2MEScaleUtil._init_fields self)
  self)
(fn ImageJ2MEScaleUtil.new [...]
  (var self (setmetatable {} ImageJ2MEScaleUtil))
  (ImageJ2MEScaleUtil._jinit self ...)
  self)
(fn ImageJ2MEScaleUtil.scaleArray [self images width height]
  (var scaledImages (java_new_array nil (or images.n (length images))))
  (do
    (var index (or images.n (length images)))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (tset scaledImages (+ index 1) (self:scale (. images (+ index 1)) width height))))
  scaledImages)
(fn ImageJ2MEScaleUtil.scale [self image width height]
  (var originalPlayNImage nil)
  (if (image:isMutable)
    (do
      (var originalHTMLImage image)
      (set originalPlayNImage (originalHTMLImage:getImage)))
    (do
      (var originalHTMLImage image)
      (set originalPlayNImage (originalHTMLImage:getImage))))
  (var scaledImage (Image.createImageWH width height))
  (var htmlImage scaledImage)
  (var scaledPlayNImage (htmlImage:getImage))
  (var canvas (: (pick-values 1 (: (PlayN.getInstance) "graphics")) "get" scaledPlayNImage))
  (canvas:drawScale originalPlayNImage 0 0 (scaledImage:getWidth) (scaledImage:getHeight) 0 0 (image:getWidth) (image:getHeight))
  scaledImage)
(set ImageJ2MEScaleUtil.instance_f (ImageJ2MEScaleUtil.new))
ImageJ2MEScaleUtil

