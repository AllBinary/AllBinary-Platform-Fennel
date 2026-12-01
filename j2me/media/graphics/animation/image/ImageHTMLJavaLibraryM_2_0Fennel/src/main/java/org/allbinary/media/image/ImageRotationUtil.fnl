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
;; package org.allbinary.media.image
(var ImageRotationUtil {})
(tset package.loaded "org.allbinary.media.image.ImageRotationUtil" ImageRotationUtil)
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
(var PlaynImmutableImage (java_lazy "org.microemu.device.playn.PlaynImmutableImage"))
(var PlaynMutableImage (java_lazy "org.microemu.device.playn.PlaynMutableImage"))
(var Canvas (java_lazy "playn.core.Canvas"))
(var CoreImage (java_lazy "playn.core.CoreImage"))
(var ImageImpl (java_lazy "playn.core.ImageImpl"))
(var HTMLPlaynUtil (java_lazy "playn.html.HTMLPlaynUtil"))
(var ImageCreationUtil (java_lazy "org.allbinary.media.image.ImageCreationUtil"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set ImageRotationUtil.__index ImageRotationUtil)
(set ImageRotationUtil.className "ImageRotationUtil")
(set ImageRotationUtil.javaClassName "org.allbinary.media.image.ImageRotationUtil")
(fn ImageRotationUtil._init_fields [self]
  (set self.playnUtil (HTMLPlaynUtil.getInstance)))
(fn ImageRotationUtil.getInstance []
  ImageRotationUtil.instance_f)
(fn ImageRotationUtil._jinit [self]
  (ImageRotationUtil._init_fields self)
  self)
(fn ImageRotationUtil.new [...]
  (var self (setmetatable {} ImageRotationUtil))
  (ImageRotationUtil._jinit self ...)
  self)
(fn ImageRotationUtil.rotateImage [self originalImage image totalAngle]
  (if (image:isMutable)
    (do
      (var htmlImage image)
      (var canvasImage (htmlImage:getImage))
      (var canvas (self.playnUtil:getCanvas canvasImage))
      (canvas:save)
      (canvas:clear)
      (canvas:translate (/ (originalImage:getWidth) 2) (/ (originalImage:getHeight) 2))
      (var image2 (self:rotateImageCanvasSurface originalImage image canvas totalAngle))
      (self:drawImage originalImage image canvas)
      (canvas:restore)
      image2)
    (do
      nil)))
(fn ImageRotationUtil.rotateImageCanvasSurfaceClear [self originalImage image canvasSurface totalAngle]
  (if (image:isMutable)
    (do
      (canvasSurface:translate (/ (- (originalImage:getWidth)) 2) (/ (- (originalImage:getHeight)) 2))
      (canvasSurface:clear)
      (canvasSurface:translate (/ (originalImage:getWidth) 2) (/ (originalImage:getHeight) 2))
      (self:rotateImageCanvasSurface originalImage image canvasSurface totalAngle))
    (do
      nil)))
(fn ImageRotationUtil.rotateImageCanvasSurface [self originalImage image canvasSurface totalAngle]
  (if (image:isMutable)
    (do
      (canvasSurface:rotate (+ (math.rad totalAngle) 0.0))
      image)
    (do
      nil)))
(fn ImageRotationUtil.drawImage [self originalImage image canvasSurface]
  (var originalPlayNImage nil)
  (if (originalImage:isMutable)
    (do
      (var originalHTMLImage originalImage)
      (set originalPlayNImage (originalHTMLImage:getImage)))
    (do
      (var originalHTMLImage originalImage)
      (set originalPlayNImage (originalHTMLImage:getImage))))
  (canvasSurface:draw originalPlayNImage (/ (- (originalImage:getWidth)) 2) (/ (- (originalImage:getHeight)) 2))
  (values))
(fn ImageRotationUtil.createRotatedImage [self originalImage rotationInDegrees]
  (var image (: (ImageCreationUtil.getInstance) "createImageWH" (originalImage:getWidth) (originalImage:getHeight)))
  (var rotatedImage (self:rotateImage originalImage image rotationInDegrees))
  (if (rawequal rotatedImage nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "Not Mutable") 0)))
  rotatedImage)
(set ImageRotationUtil.instance_f (ImageRotationUtil.new))
ImageRotationUtil

