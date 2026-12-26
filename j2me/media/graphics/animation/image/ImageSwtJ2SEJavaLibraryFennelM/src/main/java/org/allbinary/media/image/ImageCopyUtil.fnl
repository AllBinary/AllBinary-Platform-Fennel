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
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var OpenGLUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLUtil"))
(var OpenGLESDeviceImageTranslate (java_lazy "org.allbinary.image.opengles.OpenGLESDeviceImageTranslate"))
(var OpenGLESImage (java_lazy "org.allbinary.image.opengles.OpenGLESImage"))
(var OpenGLESImageExclusionUtil (java_lazy "org.allbinary.image.opengles.OpenGLESImageExclusionUtil"))
(var OpenGLESImageProperties (java_lazy "org.allbinary.image.opengles.OpenGLESImageProperties"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ImageData (java_lazy "org.eclipse.swt.graphics.ImageData"))
(var SwtDeviceComponent (java_lazy "org.microemu.app.ui.swt.SwtDeviceComponent"))
(var PostLoadSwtImmutableImageProcessor (java_lazy "org.microemu.device.swt.PostLoadSwtImmutableImageProcessor"))
(var PostLoadSwtMutableImageProcessor (java_lazy "org.microemu.device.swt.PostLoadSwtMutableImageProcessor"))
(var SwtImmutableImage (java_lazy "org.microemu.device.swt.SwtImmutableImage"))
(var SwtMutableImage (java_lazy "org.microemu.device.swt.SwtMutableImage"))
(var SwtOpenGLESImageBridge (java_lazy "org.allbinary.media.image.SwtOpenGLESImageBridge"))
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
(set ImageCopyUtil.__index ImageCopyUtil)
(set ImageCopyUtil.className "ImageCopyUtil")
(set ImageCopyUtil.javaClassName "org.allbinary.media.image.ImageCopyUtil")
(fn ImageCopyUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pImageCopyUtil (CommonStrings.getInstance))
  (set self.gameFeatureFactory_pImageCopyUtil (GameFeatureFactory.getInstance))
  (set self.features_pImageCopyUtil (Features.getInstance))
  (set self.openGLFeatureFactory_pImageCopyUtil (OpenGLFeatureFactory.getInstance))
  (set self.openGLUtil_pImageCopyUtil (OpenGLUtil.getInstance))
  (set self.openGLESImageExclusionUtil_pImageCopyUtil (OpenGLESImageExclusionUtil.getInstance))
  (set self.NO_COPY_pImageCopyUtil "SWT should not copy images after initial loading as the alpha is not honored")
  (set self.UNABLE_pImageCopyUtil "Unable to scale image without dimensions")
  (set self.INFORMATION_pImageCopyUtil "about_")
  (set self.LEADERBOARD_pImageCopyUtil "leaderboard"))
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
  (if (self.features_pImageCopyUtil:isFeature self.openGLFeatureFactory_pImageCopyUtil.OPENGL)
    (do
      (var image originalImage)
      (set image (SwtOpenGLESImageBridge.addImage self.openGLUtil_pImageCopyUtil image))
      image)
    (do
      (self:createImage originalImage))))
(fn ImageCopyUtil.createImage [self originalImage]
  (if (not (pick-values 1 (self.features_pImageCopyUtil:isFeature self.gameFeatureFactory_pImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:putF self.NO_COPY_pImageCopyUtil self self.commonStrings_pImageCopyUtil.CONSTRUCTOR)
      originalImage)
    (do
      (var originalImage2 originalImage)
      (if (self.features_pImageCopyUtil:isFeature self.openGLFeatureFactory_pImageCopyUtil.OPENGL)
        (do
          (if (>= (originalImage:getType) OpenGLESImage.TYPE)
            (do
              (var openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage originalImage))
              (set originalImage2 (SwtOpenGLESImageBridge.getBitmapImage openGLESImage))))))
      (var image nil)
      (if (originalImage2:isMutable)
        (do
          (var originalMutableImage originalImage2)
          (set image (SwtMutableImage.new (SwtDeviceComponent.createImage (originalMutableImage.image:getImageData)))))
        (do
          (var originalImmutableImage originalImage2)
          (set image (SwtMutableImage.new (SwtDeviceComponent.createImage (originalImmutableImage.image:getImageData))))))
      (set image (SwtOpenGLESImageBridge.addImage self.openGLUtil_pImageCopyUtil image))
      image)))
(fn ImageCopyUtil.createImageWH [self originalImage width height mutable]
  (var jf_ret_25 false)
  (var jf_pack_25 nil)
  (var originalImage2 originalImage)
  (if (not (pick-values 1 (self.features_pImageCopyUtil:isFeature self.gameFeatureFactory_pImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:putF self.NO_COPY_pImageCopyUtil self self.commonStrings_pImageCopyUtil.CONSTRUCTOR)
      originalImage)
    (do
      (if (self.features_pImageCopyUtil:isFeature self.openGLFeatureFactory_pImageCopyUtil.OPENGL)
        (do
          (if (SwtOpenGLESImageBridge.isCustomScaling self.openGLESImageExclusionUtil_pImageCopyUtil originalImage)
            (do
              (set jf_ret_25 true) (set jf_pack_25 (table.pack (self:createImage2 originalImage width height mutable)))))
          (when (not jf_ret_25)
            (if (>= (originalImage:getType) OpenGLESImage.TYPE)
              (do
                (var openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage originalImage))
                (set originalImage2 (SwtOpenGLESImageBridge.getBitmapImage openGLESImage)))))))
      (if jf_ret_25 (if jf_pack_25 (table.unpack jf_pack_25 1 jf_pack_25.n))
        (do
        (var image nil)
        (if (and (originalImage2:isMutable) mutable)
          (do
            (var originalMutableImage originalImage2)
            (if (not (rawequal (originalMutableImage:getImage) nil))
              (do
                (var imageData2 (originalMutableImage.image:getImageData))
                (var imageData (imageData2:scaledTo width height))
                (set image (SwtMutableImage.new (SwtDeviceComponent.createImage imageData))))
              (do
                (set image (SwtMutableImage.new (originalMutableImage:getName) (PostLoadSwtMutableImageProcessor.new originalMutableImage))))))
          (do
            (var originalImmutableImage originalImage2)
            (if (not (rawequal (originalImmutableImage:getImage) nil))
              (do
                (var imageData2 (originalImmutableImage.image:getImageData))
                (if (and (> width 0) (> height 0))
                  (do
                    (var imageData (imageData2:scaledTo width height))
                    (set image (SwtImmutableImage.new (originalImage:getName) (SwtDeviceComponent.createImage imageData))))
                  (do
                    (self.logUtil:putF self.UNABLE_pImageCopyUtil self self.commonStrings_pImageCopyUtil.CONSTRUCTOR)
                    (set image (SwtImmutableImage.new (originalImmutableImage:getName) (PostLoadSwtImmutableImageProcessor.new originalImmutableImage))))))
              (do
                (set image (SwtImmutableImage.new (originalImmutableImage:getName) (PostLoadSwtImmutableImageProcessor.new originalImmutableImage)))))))
        (set image (SwtOpenGLESImageBridge.addImage self.openGLUtil_pImageCopyUtil image))
        image)))))
(fn ImageCopyUtil.createImage2 [self originalImage width height mutable]
  (var originalImage2 originalImage)
  (if (not (pick-values 1 (self.features_pImageCopyUtil:isFeature self.gameFeatureFactory_pImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:putF self.NO_COPY_pImageCopyUtil self self.commonStrings_pImageCopyUtil.CONSTRUCTOR)
      originalImage)
    (do
      (var image nil)
      (if (self.features_pImageCopyUtil:isFeature self.openGLFeatureFactory_pImageCopyUtil.OPENGL)
        (do
          (var displayInfoSingleton (DisplayInfoSingleton.getInstance))
          (if (>= (originalImage:getType) OpenGLESImage.TYPE)
            (do
              (var openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage originalImage))
              (var openGLESImageProperties openGLESImage.openGLESImageProperties)
              (var openGLWidth (openGLESImage.openGLBitmap:getWidth))
              (var openGLHeight (openGLESImage.openGLBitmap:getHeight))
              (do
                (var java_o openGLESImageProperties)
                (set java_o.scaleX (+ ((fn []
      (var java_v (/ (+ width 0.0) (+ openGLWidth 0.0)))
      (set openGLESImageProperties.scaleX2 java_v)
      java_v)) 0.0)))
              (do
                (var java_o openGLESImageProperties)
                (set java_o.scaleY (+ ((fn []
      (var java_v (/ (+ height 0.0) (+ openGLHeight 0.0)))
      (set openGLESImageProperties.scaleY2 java_v)
      java_v)) 0.0)))
              (set openGLESImageProperties.scaleX (* openGLESImageProperties.scaleX 0.75))
              (set openGLESImageProperties.scaleY (* openGLESImageProperties.scaleY 0.75))
              (if (not (rawequal (java_fmod (originalImage:getHeight) 2) 0))
                (do
                  (set openGLESImageProperties.scaleX2 (+ openGLESImageProperties.scaleX2 (/ 1.0 (+ openGLWidth 0.0))))
                  (set openGLESImageProperties.scaleY2 (+ openGLESImageProperties.scaleY2 (/ 1.0 (+ openGLHeight 0.0))))))
              (set image (SwtOpenGLESImageBridge.asImage openGLESImage)))
            (do
              (set image originalImage)
              (var openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage (SwtOpenGLESImageBridge.addImage self.openGLUtil_pImageCopyUtil image)))
              (var openGLESImageProperties openGLESImage.openGLESImageProperties)
              (do
                (var java_o openGLESImageProperties)
                (set java_o.scaleX (+ ((fn []
      (var java_v (/ (+ width 0.0) (+ (openGLESImage:getWidth) 0.0)))
      (set openGLESImageProperties.scaleX2 java_v)
      java_v)) 0.0)))
              (do
                (var java_o openGLESImageProperties)
                (set java_o.scaleY (+ ((fn []
      (var java_v (/ (+ height 0.0) (+ (openGLESImage:getHeight) 0.0)))
      (set openGLESImageProperties.scaleY2 java_v)
      java_v)) 0.0)))
              (if (= (string.sub (image:getName) 1 (length self.INFORMATION_pImageCopyUtil)) self.INFORMATION_pImageCopyUtil)
                (do
                  (set openGLESImage.openGLESImageTranslate (OpenGLESDeviceImageTranslate.new))
                  (var openGLESDeviceImageTranslate openGLESImage.openGLESImageTranslate)
                  (set openGLESDeviceImageTranslate.translateX (/ (/ (+ (displayInfoSingleton:getLastWidth) 0.0) 1.4) openGLESImageProperties.scaleX))
                  (set openGLESDeviceImageTranslate.translateY (/ (+ (java_idiv (displayInfoSingleton:getLastHeight) 4) 0.0) openGLESImageProperties.scaleY))
                  (set openGLESImageProperties.scaleX (* openGLESImageProperties.scaleX 0.25))
                  (set openGLESImageProperties.scaleY (* openGLESImageProperties.scaleY 0.25)))
                (do
                  (set openGLESImageProperties.scaleX (* openGLESImageProperties.scaleX 0.75))
                  (set openGLESImageProperties.scaleY (* openGLESImageProperties.scaleY 0.75))
                  (if (= (string.sub (image:getName) 1 (length self.LEADERBOARD_pImageCopyUtil)) self.LEADERBOARD_pImageCopyUtil)
                    (do
                      (set openGLESImage.openGLESImageTranslate (OpenGLESDeviceImageTranslate.new))
                      (var openGLESDeviceImageTranslate openGLESImage.openGLESImageTranslate)
                      (set openGLESDeviceImageTranslate.translateX (/ (+ (java_idiv (- (band (+ (- (pick-values 1 (displayInfoSingleton:getLastWidth))) 0x80000000) 0xFFFFFFFF) 0x80000000) 40) 0.0) openGLESImageProperties.scaleX))))
                  (if (= (string.sub (image:getName) 1 (length self.LEADERBOARD_pImageCopyUtil)) self.LEADERBOARD_pImageCopyUtil)
                    nil
                    (do
                      (set openGLESImageProperties.scaleX 1.0)
                      (set openGLESImageProperties.scaleY 1.0)))))
              (set image (SwtOpenGLESImageBridge.asImage openGLESImage)))))
        (do
          (if (and (originalImage2:isMutable) mutable)
            (do
              (var originalMutableImage originalImage2)
              (if (not (rawequal (originalMutableImage:getImage) nil))
                (do
                  (var imageData2 (originalMutableImage.image:getImageData))
                  (var imageData (imageData2:scaledTo width height))
                  (set image (SwtMutableImage.new (SwtDeviceComponent.createImage imageData))))
                (do
                  (set image (SwtMutableImage.new (originalMutableImage:getName) (PostLoadSwtMutableImageProcessor.new originalMutableImage))))))
            (do
              (var originalImmutableImage originalImage2)
              (if (not (rawequal (originalImmutableImage:getImage) nil))
                (do
                  (var imageData2 (originalImmutableImage.image:getImageData))
                  (var imageData (imageData2:scaledTo width height))
                  (set image (SwtImmutableImage.new (originalImage:getName) (SwtDeviceComponent.createImage imageData))))
                (do
                  (set image (SwtImmutableImage.new (originalImmutableImage:getName) (PostLoadSwtImmutableImageProcessor.new originalImmutableImage)))))))
          (set image (SwtOpenGLESImageBridge.addImage self.openGLUtil_pImageCopyUtil image))))
      image)))
(fn ImageCopyUtil.createImageScale [self originalImage canvasScale resize]
  (var canvasScale canvasScale)
  (set canvasScale (+ canvasScale 0.0))
  (if (not (pick-values 1 (self.features_pImageCopyUtil:isFeature self.gameFeatureFactory_pImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:putF self.NO_COPY_pImageCopyUtil self self.commonStrings_pImageCopyUtil.CONSTRUCTOR)
      originalImage)
    (do
      (var newWidth (java_int (* (+ (originalImage:getWidth) 0.0) canvasScale)))
      (var newHeight (java_int (* (+ (originalImage:getHeight) 0.0) canvasScale)))
      (if resize
        (do
          (if (< newWidth newHeight)
            (do
              (set newWidth newHeight)))
          (if (< newHeight newWidth)
            (do
              (set newHeight newWidth)))))
      (var image (self:createImageWH originalImage newWidth newHeight true))
      (if (image:isMutable)
        (do
          (var originalImageData (: (pick-values 1 (originalImage:getImage)) "getImageData"))
          (var mutableImage2 image)
          (var halfWidthDelta (java_idiv (- (band (+ (- newWidth (originalImage:getWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) 2))
          (var halfHeightDelta (java_idiv (- (band (+ (- newHeight (originalImage:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000) 2))
          (var originalPixelArray (java_typed_array "I" (java_new_array 0 (- (band (+ (* (originalImage:getWidth) (originalImage:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000))))
          (var newPixelArray (java_typed_array "I" (java_new_array 0 (- (band (+ (* (image:getWidth) (image:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000))))
          (var width (originalImage:getWidth))
          (var height (originalImage:getHeight))
          (for [i 0 (- height 1)]
            (originalImageData:getPixels 0 i width originalPixelArray (- (band (+ (* i width) 0x80000000) 0xFFFFFFFF) 0x80000000)))
          (for [index halfWidthDelta (- width 1)]
            (for [index2 halfHeightDelta (- height 1)]
              (tset newPixelArray (+ (+ index (* index2 width)) 1) (. originalPixelArray (+ (+ (- index halfWidthDelta) (* (- index2 halfHeightDelta) width)) 1)))))
          (: (: (pick-values 1 (mutableImage2:getImage)) "getImageData") "setPixels" 0 0 (image:getWidth) newPixelArray 0)
          image)
        (do
          (var originalImmutableImage image)
          (var originalImageData (: (pick-values 1 (originalImage:getImage)) "getImageData"))
          (var halfWidthDelta (java_idiv (- (band (+ (- newWidth (originalImage:getWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) 2))
          (var halfHeightDelta (java_idiv (- (band (+ (- newHeight (originalImage:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000) 2))
          (var originalPixelArray (java_typed_array "I" (java_new_array 0 (- (band (+ (* (originalImage:getWidth) (originalImage:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000))))
          (var newPixelArray (java_typed_array "I" (java_new_array 0 (- (band (+ (* (image:getWidth) (image:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000))))
          (var width (originalImage:getWidth))
          (var height (originalImage:getHeight))
          (for [i 0 (- height 1)]
            (originalImageData:getPixels 0 i width originalPixelArray (- (band (+ (* i width) 0x80000000) 0xFFFFFFFF) 0x80000000)))
          (for [index halfWidthDelta (- width 1)]
            (for [index2 halfHeightDelta (- height 1)]
              (tset newPixelArray (+ (+ index (* index2 width)) 1) (. originalPixelArray (+ (+ (- index halfWidthDelta) (* (- index2 halfHeightDelta) width)) 1)))))
          (: (: (pick-values 1 (originalImmutableImage:getImage)) "getImageData") "setPixels" 0 0 (image:getWidth) newPixelArray 0)
          image)))))
(set ImageCopyUtil.instance_f (ImageCopyUtil.new))
ImageCopyUtil

