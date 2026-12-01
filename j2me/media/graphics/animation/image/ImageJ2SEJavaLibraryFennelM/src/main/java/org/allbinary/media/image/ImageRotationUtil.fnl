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
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var J2SEImmutableImage (java_lazy "org.microemu.device.j2se.J2SEImmutableImage"))
(var J2SEMutableImage (java_lazy "org.microemu.device.j2se.J2SEMutableImage"))
(var ImageCreationUtil (java_lazy "org.allbinary.media.image.ImageCreationUtil"))
(var ImageJ2SERotationUtil (java_lazy "org.allbinary.media.image.ImageJ2SERotationUtil"))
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
  (set self.imageJ2SERotationUtil (ImageJ2SERotationUtil.getInstance)))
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
      (var j2seImage image)
      (var newBufferedImage (j2seImage:getImage))
      (var originalAwtImage nil)
      (if (originalImage:isMutable)
        (do
          (var originalJ2SEImage originalImage)
          (set originalAwtImage (originalJ2SEImage:getImage)))
        (do
          (var originalJ2SEImage originalImage)
          (set originalAwtImage (originalJ2SEImage:getImage))))
      (self.imageJ2SERotationUtil:rotateImage originalAwtImage newBufferedImage totalAngle))
    (do
      (PreLogUtil.putOE "Not Mutable" self "getRotatedImage" ((. (require "java.lang.Exception") "new"))))))
(fn ImageRotationUtil.createRotatedImage [self originalImage rotationInDegrees]
  (var image (: (ImageCreationUtil.getInstance) "createImageWH" (originalImage:getWidth) (originalImage:getHeight)))
  (if (image:isMutable)
    (do
      (var originalAwtImage nil)
      (if (originalImage:isMutable)
        (do
          (var originalJ2SEImage originalImage)
          (set originalAwtImage (originalJ2SEImage:getImage)))
        (do
          (var originalJ2SEImage originalImage)
          (set originalAwtImage (originalJ2SEImage:getImage))))
      (var j2seImage image)
      (var newBufferedImage (j2seImage:getImage))
      (var bufferedImage (self.imageJ2SERotationUtil:createRotatedImage originalAwtImage newBufferedImage rotationInDegrees))
      image)
    (do
      (error ((. (require "java.lang.Exception") "new") "Not Mutable") 0)
      (values))))
(set ImageRotationUtil.instance_f (ImageRotationUtil.new))
ImageRotationUtil

