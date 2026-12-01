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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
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
(set ImageCopyUtil.__index ImageCopyUtil)
(set ImageCopyUtil.className "ImageCopyUtil")
(set ImageCopyUtil.javaClassName "org.allbinary.media.image.ImageCopyUtil")
(fn ImageCopyUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.gameFeatureFactory (GameFeatureFactory.getInstance))
  (set self.features (Features.getInstance))
  (set self.openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
  (set self.openGLUtil (OpenGLUtil.getInstance))
  (set self.openGLESImageExclusionUtil (OpenGLESImageExclusionUtil.getInstance))
  (set self.NO_COPY "SWT should not copy images after initial loading as the alpha is not honored")
  (set self.UNABLE "Unable to scale image without dimensions")
  (set self.INFORMATION "about_")
  (set self.LEADERBOARD "leaderboard"))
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
  (if (self.features:isFeature self.openGLFeatureFactory.OPENGL)
    (do
      (var image originalImage)
      (set image (SwtOpenGLESImageBridge.addImage self.openGLUtil image))
      image)
    (do
      (self:createImage originalImage))))
(fn ImageCopyUtil.createImage [self originalImage]
  (if (not (pick-values 1 (self.features:isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
      originalImage)
    (do
      (var originalImage2 originalImage)
      (if (self.features:isFeature self.openGLFeatureFactory.OPENGL)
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
      (set image (SwtOpenGLESImageBridge.addImage self.openGLUtil image))
      image)))
(fn ImageCopyUtil.createImageWH [self originalImage width height mutable]
  (var jf_ret_17 false)
  (var jf_pack_17 nil)
  (var originalImage2 originalImage)
  (if (not (pick-values 1 (self.features:isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
      originalImage)
    (do
      (if (self.features:isFeature self.openGLFeatureFactory.OPENGL)
        (do
          (if (SwtOpenGLESImageBridge.isCustomScaling self.openGLESImageExclusionUtil originalImage)
            (do
              (set jf_ret_17 true) (set jf_pack_17 (table.pack (self:createImage2 originalImage width height mutable)))))
          (when (not jf_ret_17)
            (if (>= (originalImage:getType) OpenGLESImage.TYPE)
              (do
                (var openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage originalImage))
                (set originalImage2 (SwtOpenGLESImageBridge.getBitmapImage openGLESImage)))))))
      (if jf_ret_17 (if jf_pack_17 (table.unpack jf_pack_17 1 jf_pack_17.n))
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
                    (self.logUtil:putF self.UNABLE self self.commonStrings.CONSTRUCTOR)
                    (set image (SwtImmutableImage.new (originalImmutableImage:getName) (PostLoadSwtImmutableImageProcessor.new originalImmutableImage))))))
              (do
                (set image (SwtImmutableImage.new (originalImmutableImage:getName) (PostLoadSwtImmutableImageProcessor.new originalImmutableImage)))))))
        (set image (SwtOpenGLESImageBridge.addImage self.openGLUtil image))
        image)))))
(fn ImageCopyUtil.createImage2 [self originalImage width height mutable]
  (var originalImage2 originalImage)
  (if (not (pick-values 1 (self.features:isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
      originalImage)
    (do
      (var image nil)
      (if (self.features:isFeature self.openGLFeatureFactory.OPENGL)
        (do
          (var displayInfoSingleton (DisplayInfoSingleton.getInstance))
          (if (>= (originalImage:getType) OpenGLESImage.TYPE)
            (do
              (var openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage originalImage))
              (var openGLESImageProperties openGLESImage.openGLESImageProperties)
              (var openGLWidth (openGLESImage.openGLBitmap:getWidth))
              (var openGLHeight (openGLESImage.openGLBitmap:getHeight))
              (set openGLESImageProperties.scaleX2 (/ (+ width 0.0) (+ openGLWidth 0.0)))
              (set openGLESImageProperties.scaleX openGLESImageProperties.scaleX2)
              (set openGLESImageProperties.scaleY2 (/ (+ height 0.0) (+ openGLHeight 0.0)))
              (set openGLESImageProperties.scaleY openGLESImageProperties.scaleY2)
              (set openGLESImageProperties.scaleX (* openGLESImageProperties.scaleX 0.75))
              (set openGLESImageProperties.scaleY (* openGLESImageProperties.scaleY 0.75))
              (if (not (rawequal (% (originalImage:getHeight) 2) 0))
                (do
                  (set openGLESImageProperties.scaleX2 (+ openGLESImageProperties.scaleX2 (/ 1.0 (+ openGLWidth 0.0))))
                  (set openGLESImageProperties.scaleY2 (+ openGLESImageProperties.scaleY2 (/ 1.0 (+ openGLHeight 0.0))))))
              (set image (SwtOpenGLESImageBridge.asImage openGLESImage)))
            (do
              (set image originalImage)
              (var openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage (SwtOpenGLESImageBridge.addImage self.openGLUtil image)))
              (var openGLESImageProperties openGLESImage.openGLESImageProperties)
              (set openGLESImageProperties.scaleX2 (+ (/ (+ width 0.0) (openGLESImage:getWidth)) 0.0))
              (set openGLESImageProperties.scaleX openGLESImageProperties.scaleX2)
              (set openGLESImageProperties.scaleY2 (+ (/ (+ height 0.0) (openGLESImage:getHeight)) 0.0))
              (set openGLESImageProperties.scaleY openGLESImageProperties.scaleY2)
              (if (: (image:getName) "startsWith" self.INFORMATION)
                (do
                  (set openGLESImage.openGLESImageTranslate (OpenGLESDeviceImageTranslate.new))
                  (var openGLESDeviceImageTranslate openGLESImage.openGLESImageTranslate)
                  (set openGLESDeviceImageTranslate.translateX (/ (/ (displayInfoSingleton:getLastWidth) 1.4) openGLESImageProperties.scaleX))
                  (set openGLESDeviceImageTranslate.translateY (/ (/ (displayInfoSingleton:getLastHeight) 4) openGLESImageProperties.scaleY))
                  (set openGLESImageProperties.scaleX (* openGLESImageProperties.scaleX 0.25))
                  (set openGLESImageProperties.scaleY (* openGLESImageProperties.scaleY 0.25)))
                (do
                  (set openGLESImageProperties.scaleX (* openGLESImageProperties.scaleX 0.75))
                  (set openGLESImageProperties.scaleY (* openGLESImageProperties.scaleY 0.75))
                  (if (: (image:getName) "startsWith" self.LEADERBOARD)
                    (do
                      (set openGLESImage.openGLESImageTranslate (OpenGLESDeviceImageTranslate.new))
                      (var openGLESDeviceImageTranslate openGLESImage.openGLESImageTranslate)
                      (set openGLESDeviceImageTranslate.translateX (/ (/ (- (displayInfoSingleton:getLastWidth)) 40) openGLESImageProperties.scaleX))))
                  (if (: (image:getName) "startsWith" self.LEADERBOARD)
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
          (set image (SwtOpenGLESImageBridge.addImage self.openGLUtil image))))
      image)))
(fn ImageCopyUtil.createImageScale [self originalImage canvasScale resize]
  (if (not (pick-values 1 (self.features:isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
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
      (var image (self:createImageWH originalImage newWidth newHeight true))
      (if (image:isMutable)
        (do
          (var originalImageData (: (pick-values 1 (originalImage:getImage)) "getImageData"))
          (var mutableImage2 image)
          (var halfWidthDelta (/ (- newWidth (originalImage:getWidth)) 2))
          (var halfHeightDelta (/ (- newHeight (originalImage:getHeight)) 2))
          (var originalPixelArray (java_typed_array "I" (java_new_array 0 (* (originalImage:getWidth) (originalImage:getHeight)))))
          (var newPixelArray (java_typed_array "I" (java_new_array 0 (* (image:getWidth) (image:getHeight)))))
          (var width (originalImage:getWidth))
          (var height (originalImage:getHeight))
          (for [i 0 (- height 1)]
            (originalImageData:getPixels 0 i width originalPixelArray (* i width)))
          (for [index halfWidthDelta (- width 1)]
            (for [index2 halfHeightDelta (- height 1)]
              (tset newPixelArray (+ (+ index (* index2 width)) 1) (. originalPixelArray (+ (+ (- index halfWidthDelta) (* (- index2 halfHeightDelta) width)) 1)))))
          (: (: (pick-values 1 (mutableImage2:getImage)) "getImageData") "setPixels" 0 0 (image:getWidth) newPixelArray 0)
          image)
        (do
          (var originalImmutableImage image)
          (var originalImageData (: (pick-values 1 (originalImage:getImage)) "getImageData"))
          (var halfWidthDelta (/ (- newWidth (originalImage:getWidth)) 2))
          (var halfHeightDelta (/ (- newHeight (originalImage:getHeight)) 2))
          (var originalPixelArray (java_typed_array "I" (java_new_array 0 (* (originalImage:getWidth) (originalImage:getHeight)))))
          (var newPixelArray (java_typed_array "I" (java_new_array 0 (* (image:getWidth) (image:getHeight)))))
          (var width (originalImage:getWidth))
          (var height (originalImage:getHeight))
          (for [i 0 (- height 1)]
            (originalImageData:getPixels 0 i width originalPixelArray (* i width)))
          (for [index halfWidthDelta (- width 1)]
            (for [index2 halfHeightDelta (- height 1)]
              (tset newPixelArray (+ (+ index (* index2 width)) 1) (. originalPixelArray (+ (+ (- index halfWidthDelta) (* (- index2 halfHeightDelta) width)) 1)))))
          (: (: (pick-values 1 (originalImmutableImage:getImage)) "getImageData") "setPixels" 0 0 (image:getWidth) newPixelArray 0)
          image)))))
(set ImageCopyUtil.instance_f (ImageCopyUtil.new))
ImageCopyUtil

