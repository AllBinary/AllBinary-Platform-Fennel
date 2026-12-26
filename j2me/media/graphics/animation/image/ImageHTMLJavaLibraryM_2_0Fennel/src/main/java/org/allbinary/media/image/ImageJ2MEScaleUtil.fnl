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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PlaynImmutableImage (java_lazy "org.microemu.device.playn.PlaynImmutableImage"))
(var PlaynMutableImage (java_lazy "org.microemu.device.playn.PlaynMutableImage"))
(var CoreCanvas (java_lazy "playn.core.CoreCanvas"))
(var CoreImage (java_lazy "playn.core.CoreImage"))
(var ImageImpl (java_lazy "playn.core.ImageImpl"))
(var PlayN (java_lazy "playn.core.PlayN"))
(var HtmlGraphics (java_lazy "playn.html.HtmlGraphics"))
(var HtmlImage (java_lazy "playn.html.HtmlImage"))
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
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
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

