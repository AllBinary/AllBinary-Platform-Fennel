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
(var ImageCopyUtil {})
(tset package.loaded "org.allbinary.media.image.ImageCopyUtil" ImageCopyUtil)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var Anchor (java_lazy "org.allbinary.graphics.Anchor"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set ImageCopyUtil.__index ImageCopyUtil)
(set ImageCopyUtil.className "ImageCopyUtil")
(set ImageCopyUtil.javaClassName "org.allbinary.media.image.ImageCopyUtil")
(fn ImageCopyUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.imageCreationUtil (ImageCreationUtil.getInstance))
  (set self.anchor Anchor.TOP_LEFT)
  (set self.gameFeatureFactory (GameFeatureFactory.getInstance))
  (set self.features (Features.getInstance))
  (set self.NO_COPY "J2ME does not need to copy images after initial loading"))
(fn ImageCopyUtil.getInstance []
  ImageCopyUtil.instance_f)
(fn ImageCopyUtil._jinit [self]
  (ImageCopyUtil._init_fields self)
  self)
(fn ImageCopyUtil.new [...]
  (var self (setmetatable {} ImageCopyUtil))
  (ImageCopyUtil._jinit self ...)
  self)
(fn ImageCopyUtil.createImageForRotation [self originalImage]
  (self:createImage originalImage))
(fn ImageCopyUtil.createImage [self originalImage]
  (if (not (pick-values 1 (self.features:isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:put self.NO_COPY self self.commonStrings.CONSTRUCTOR ((. (require "java.lang.Exception") "new")))
      originalImage)
    (do
      (var image (self.imageCreationUtil:createImageWH (originalImage:getWidth) (originalImage:getHeight)))
      (if (image:isMutable)
        (do
          (: (image:getGraphics) "drawImage" originalImage 0 0 self.anchor)
          image)
        (do
          (error ((. (require "java.lang.Exception") "new") "Not Mutable") 0)
          (values))))))
(fn ImageCopyUtil.createImageScale [self originalImage canvasScale resize]
  (if (not (pick-values 1 (self.features:isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:put self.NO_COPY self self.commonStrings.CONSTRUCTOR ((. (require "java.lang.Exception") "new")))
      originalImage)
    (do
      (var newWidth (java_int (* (originalImage:getWidth) canvasScale)))
      (var newHeight (java_int (* (originalImage:getHeight) canvasScale)))
      (if resize
        (do
          (if (< newWidth newHeight)
            (do
              (set newWidth newHeight)))
          (if (< newHeight newWidth)
            (do
              (set newHeight newWidth)))))
      (var image (self.imageCreationUtil:createImageWH newWidth newHeight))
      (if (image:isMutable)
        (do
          (var halfWidthDelta (/ (- newWidth (originalImage:getWidth)) 2))
          (var halfHeightDelta (/ (- newHeight (originalImage:getHeight)) 2))
          (var graphics (image:getGraphics))
          (graphics:drawImage originalImage halfWidthDelta halfHeightDelta self.anchor)
          image)
        (do
          (error ((. (require "java.lang.Exception") "new") "Not Mutable") 0)
          (values))))))
(set ImageCopyUtil.instance_f (ImageCopyUtil.new))
ImageCopyUtil

