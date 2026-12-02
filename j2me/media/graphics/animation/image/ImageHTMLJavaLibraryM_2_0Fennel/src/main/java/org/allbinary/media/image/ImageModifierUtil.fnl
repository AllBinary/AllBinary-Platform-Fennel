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
(var ImageModifierUtil {})
(tset package.loaded "org.allbinary.media.image.ImageModifierUtil" ImageModifierUtil)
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
(var Anchor (java_lazy "org.allbinary.graphics.Anchor"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var PlaynImage (java_lazy "org.microemu.device.playn.PlaynImage"))
(var ResourceCallbackStrings (java_lazy "org.microemu.device.ResourceCallbackStrings"))
(var Callback (java_lazy "playn.core.Callback"))
(var Canvas (java_lazy "playn.core.Canvas"))
(var CoreImage (java_lazy "playn.core.CoreImage"))
(var ImageImpl (java_lazy "playn.core.ImageImpl"))
(var HTMLPlaynUtil (java_lazy "playn.html.HTMLPlaynUtil"))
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
(set ImageModifierUtil.__index ImageModifierUtil)
(set ImageModifierUtil.className "ImageModifierUtil")
(set ImageModifierUtil.javaClassName "org.allbinary.media.image.ImageModifierUtil")
(var ImageCopyCallback {})
(set ImageCopyCallback.__index ImageCopyCallback)
(set ImageCopyCallback.className "ImageCopyCallback")
(set ImageCopyCallback.javaClassName "org.allbinary.media.image.ImageModifierUtil$ImageCopyCallback")
(set ImageCopyCallback.java_implements " Callback ")
(do
  (set ImageCopyCallback.java_interfaces (fn []
      [Callback])))
(set ImageModifierUtil.ImageCopyCallback ImageCopyCallback)
(fn ImageCopyCallback._init_fields [self]
  (if (= self.imageModifierUtil nil)
    (do
      (set self.imageModifierUtil nil)))
  (if (= self.imageArray nil)
    (do
      (set self.imageArray nil)))
  (if (= self.index nil)
    (do
      (set self.index 0)))
  (if (= self.image nil)
    (do
      (set self.image nil)))
  (if (= self.image3 nil)
    (do
      (set self.image3 nil))))
(fn ImageCopyCallback._jinit [self imageModifierUtil imageArray index image image3]
  (ImageCopyCallback._init_fields self)
  (set self.imageModifierUtil imageModifierUtil)
  (set self.imageArray imageArray)
  (set self.index index)
  (set self.image image)
  (set self.image3 image3)
  self)
(fn ImageCopyCallback.new [...]
  (var self (setmetatable {} ImageCopyCallback))
  (ImageCopyCallback._jinit self ...)
  self)
(fn ImageCopyCallback.newEnclosed [outer ...]
  (var self (setmetatable {"__javaOuter" outer} ImageCopyCallback))
  (ImageCopyCallback._jinit self ...)
  self)
(fn ImageCopyCallback.onSuccess [self resource]
  (var logUtil (LogUtil.getInstance))
  (var resourceCallbackStrings self.imageModifierUtil.resourceCallbackStrings)
  (logUtil:putF (.. ((. (require "allbinary_java") "to_string") resourceCallbackStrings.DONE) ((. (require "allbinary_java") "to_string") (self.image:getName))) self resourceCallbackStrings.HANDLE_IMAGE)
  (self.imageModifierUtil:copy self.imageArray self.index self.image self.image3)
  (values))
(fn ImageCopyCallback.onFailure [self e]
  (var logUtil (LogUtil.getInstance))
  (var resourceCallbackStrings self.imageModifierUtil.resourceCallbackStrings)
  (logUtil:put (tostring (: (: (: (StringMaker.new) "append" self.imageModifierUtil.commonStrings.EXCEPTION_LABEL) "append" resourceCallbackStrings.ERROR) "append" (self.image:getName))) self resourceCallbackStrings.HANDLE_IMAGE e)
  (values))
(fn ImageModifierUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.resourceCallbackStrings (ResourceCallbackStrings.getInstance))
  (set self.playnUtil (HTMLPlaynUtil.getInstance))
  (if (= self.alphaArray nil)
    (do
      (set self.alphaArray nil))))
(fn ImageModifierUtil._jinit [self]
  (ImageModifierUtil._init_fields self)
  self)
(fn ImageModifierUtil.new []
  (ImageModifierUtil._jinit (setmetatable {} ImageModifierUtil)))
(fn ImageModifierUtil.getInstanceOrCreate []
  (ImageModifierUtil.new))
(fn ImageModifierUtil.setColor [self unusedOriginalImage image imageIndex basicColor] nil)
(fn ImageModifierUtil.changeColor [self unusedOriginalImage image imageIndex basicColor] nil)
(fn ImageModifierUtil.setAlpha [self originalImage image imageIndex alpha]
  (var alphaF (+ alpha 0.0))
  (var alphaFloat (/ alphaF 255.0))
  (self:setAlphaF originalImage image imageIndex alphaFloat)
  (values))
(fn ImageModifierUtil.setAlphaF [self originalImage image imageIndex alpha]
  (if (. self.alphaArray (+ imageIndex 1))
    (do
      (tset self.alphaArray (+ imageIndex 1) false)
      (self:setAlpha2 originalImage image imageIndex alpha))))
(fn ImageModifierUtil.setAlpha2 [self originalImage image imageIndex alpha]
  (var htmlImage image)
  (var canvasImage (htmlImage:getImage))
  (var originalPlaynImage (: originalImage "getImage"))
  (var canvas (self.playnUtil:getCanvas canvasImage))
  (canvas:clear)
  (canvas:setAlpha alpha)
  (canvas:draw originalPlaynImage 0 0)
  (values))
(fn ImageModifierUtil.setAlpha3 [self image alpha]
  (var alphaF alpha)
  (var alphaFloat (/ alphaF 255.0))
  (var htmlImage image)
  (var canvasImage (htmlImage:getImage))
  (var canvas (self.playnUtil:getCanvas canvasImage))
  (canvas:setAlpha alphaFloat)
  (values))
(fn ImageModifierUtil.getImageArray [self originalImageArray]
  (var size (or originalImageArray.n (length originalImageArray)))
  (set self.alphaArray (java_new_array false size))
  (var imageArray (java_new_array nil size))
  (for [index 0 (- size 1)]
    (tset imageArray (+ index 1) (. originalImageArray (+ index 1)))
    (self:handleImage imageArray index (. originalImageArray (+ index 1))))
  imageArray)
(fn ImageModifierUtil.handleImage [self imageArray index image]
  (var image3 (: image "getImage"))
  (if (not (rawequal image3 nil))
    (do
      (if (or (or (image3:isReady) (<= (+ (image3:width) (image3:height)) 0)) (rawequal (image:getName) self.resourceCallbackStrings.FROM_DATA))
        (do
          (self:copy imageArray index image image3))
        (do
          (var callback (ImageCopyCallback.newEnclosed self self imageArray index image image3))
          (image3:addCallback callback))))
    (do
      (self.logUtil:putF (+ self.resourceCallbackStrings.NULL (image:isMutable)) self self.resourceCallbackStrings.HANDLE_IMAGE))))
(fn ImageModifierUtil.copy [self imageArray index image image3]
  (var (try_ok try_error try_value) (pcall (fn []
      (var image2 (Image.createImageWH (java_int (image3:width)) (java_int (image3:height))))
      (var graphics (image2:getGraphics))
      (graphics:drawImage image 0 0 Anchor.TOP_LEFT)
      (tset imageArray (+ index 1) image2))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:putF (+ self.commonStrings.EXCEPTION_LABEL self.resourceCallbackStrings.DONE) self self.resourceCallbackStrings.HANDLE_IMAGE))))
(fn ImageModifierUtil.reset [self]
  (var size (or self.alphaArray.n (length self.alphaArray)))
  (for [index 0 (- size 1)]
    (tset self.alphaArray (+ index 1) true)))
ImageModifierUtil

