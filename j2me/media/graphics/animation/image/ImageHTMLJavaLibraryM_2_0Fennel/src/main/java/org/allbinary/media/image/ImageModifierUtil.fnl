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
(var CoreCanvas (java_lazy "playn.core.CoreCanvas"))
(var CoreImage (java_lazy "playn.core.CoreImage"))
(var ImageImpl (java_lazy "playn.core.ImageImpl"))
(var HTMLPlaynUtil (java_lazy "playn.html.HTMLPlaynUtil"))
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
  (if (= self.imageModifierUtil_pImageCopyCallback nil)
    (do
      (set self.imageModifierUtil_pImageCopyCallback nil)))
  (if (= self.imageArray_pImageCopyCallback nil)
    (do
      (set self.imageArray_pImageCopyCallback nil)))
  (if (= self.index_pImageCopyCallback nil)
    (do
      (set self.index_pImageCopyCallback 0)))
  (if (= self.image_pImageCopyCallback nil)
    (do
      (set self.image_pImageCopyCallback nil)))
  (if (= self.image3_pImageCopyCallback nil)
    (do
      (set self.image3_pImageCopyCallback nil))))
(fn ImageCopyCallback._jinit [self imageModifierUtil imageArray index image image3]
  (ImageCopyCallback._init_fields self)
  (set self.imageModifierUtil_pImageCopyCallback imageModifierUtil)
  (set self.imageArray_pImageCopyCallback imageArray)
  (set self.index_pImageCopyCallback index)
  (set self.image_pImageCopyCallback image)
  (set self.image3_pImageCopyCallback image3)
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
  (var resourceCallbackStrings self.imageModifierUtil_pImageCopyCallback.resourceCallbackStrings_pImageModifierUtil)
  (logUtil:putF (.. ((. (require "allbinary_java") "to_string") resourceCallbackStrings.DONE) ((. (require "allbinary_java") "to_string") (self.image_pImageCopyCallback:getName))) self resourceCallbackStrings.HANDLE_IMAGE)
  (self.imageModifierUtil_pImageCopyCallback:copy self.imageArray_pImageCopyCallback self.index_pImageCopyCallback self.image_pImageCopyCallback self.image3_pImageCopyCallback)
  (values))
(fn ImageCopyCallback.onFailure [self e]
  (var logUtil (LogUtil.getInstance))
  (var resourceCallbackStrings self.imageModifierUtil_pImageCopyCallback.resourceCallbackStrings_pImageModifierUtil)
  (logUtil:put ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" self.imageModifierUtil_pImageCopyCallback.commonStrings_pImageModifierUtil.EXCEPTION_LABEL) "append" resourceCallbackStrings.ERROR) "append" (self.image_pImageCopyCallback:getName))) self resourceCallbackStrings.HANDLE_IMAGE e)
  (values))
(fn ImageModifierUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pImageModifierUtil (CommonStrings.getInstance))
  (set self.resourceCallbackStrings_pImageModifierUtil (ResourceCallbackStrings.getInstance))
  (set self.playnUtil_pImageModifierUtil (HTMLPlaynUtil.getInstance))
  (if (= self.alphaArray_pImageModifierUtil nil)
    (do
      (set self.alphaArray_pImageModifierUtil nil))))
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
  (var alpha alpha)
  (set alpha (+ alpha 0.0))
  (if (. self.alphaArray_pImageModifierUtil (+ imageIndex 1))
    (do
      (tset self.alphaArray_pImageModifierUtil (+ imageIndex 1) false)
      (self:setAlpha2 originalImage image imageIndex alpha))))
(fn ImageModifierUtil.setAlpha2 [self originalImage image imageIndex alpha]
  (var alpha alpha)
  (set alpha (+ alpha 0.0))
  (var htmlImage image)
  (var canvasImage (htmlImage:getImage))
  (var originalPlaynImage (: originalImage "getImage"))
  (var canvas (self.playnUtil_pImageModifierUtil:getCanvas canvasImage))
  (canvas:clear)
  (canvas:setAlpha alpha)
  (canvas:draw originalPlaynImage 0 0)
  (values))
(fn ImageModifierUtil.setAlpha3 [self image alpha]
  (var alpha alpha)
  (set alpha (+ alpha 0.0))
  (var alphaF alpha)
  (var alphaFloat (/ alphaF 255.0))
  (var htmlImage image)
  (var canvasImage (htmlImage:getImage))
  (var canvas (self.playnUtil_pImageModifierUtil:getCanvas canvasImage))
  (canvas:setAlpha alphaFloat)
  (values))
(fn ImageModifierUtil.getImageArray [self originalImageArray]
  (var size (or originalImageArray.n (length originalImageArray)))
  (set self.alphaArray_pImageModifierUtil (java_new_array false size))
  (var imageArray (java_new_array nil size))
  (for [index 0 (- size 1)]
    (tset imageArray (+ index 1) (. originalImageArray (+ index 1)))
    (self:handleImage imageArray index (. originalImageArray (+ index 1))))
  imageArray)
(fn ImageModifierUtil.handleImage [self imageArray index image]
  (var image3 (: image "getImage"))
  (if (not (rawequal image3 nil))
    (do
      (if (or (or (image3:isReady) (<= (+ (image3:width) (image3:height)) 0.0)) (rawequal (image:getName) self.resourceCallbackStrings_pImageModifierUtil.FROM_DATA))
        (do
          (self:copy imageArray index image image3))
        (do
          (var callback (ImageCopyCallback.newEnclosed self self imageArray index image image3))
          (image3:addCallback callback))))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.resourceCallbackStrings_pImageModifierUtil.NULL) ((. (require "allbinary_java") "to_string") (image:isMutable))) self self.resourceCallbackStrings_pImageModifierUtil.HANDLE_IMAGE))))
(fn ImageModifierUtil.copy [self imageArray index image image3]
  (var (try_ok try_error try_value) (pcall (fn []
      (var image2 (Image.createImageWH (java_int (image3:width)) (java_int (image3:height))))
      (var graphics (image2:getGraphics))
      (graphics:drawImage image 0 0 Anchor.TOP_LEFT)
      (tset imageArray (+ index 1) image2))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.commonStrings_pImageModifierUtil.EXCEPTION_LABEL) ((. (require "allbinary_java") "to_string") self.resourceCallbackStrings_pImageModifierUtil.DONE)) self self.resourceCallbackStrings_pImageModifierUtil.HANDLE_IMAGE)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn ImageModifierUtil.reset [self]
  (var size (or self.alphaArray_pImageModifierUtil.n (length self.alphaArray_pImageModifierUtil)))
  (for [index 0 (- size 1)]
    (tset self.alphaArray_pImageModifierUtil (+ index 1) true)))
ImageModifierUtil

