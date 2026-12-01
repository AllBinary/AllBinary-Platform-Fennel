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
(var ImageArrayRotationUtil {})
(tset package.loaded "org.allbinary.media.image.ImageArrayRotationUtil" ImageArrayRotationUtil)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ImageJ2SERotationUtil (java_lazy "org.allbinary.media.image.ImageJ2SERotationUtil"))
(var ImageProcessedVisitor (java_lazy "org.allbinary.media.image.ImageProcessedVisitor"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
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
(set ImageArrayRotationUtil.__index ImageArrayRotationUtil)
(set ImageArrayRotationUtil.className "ImageArrayRotationUtil")
(set ImageArrayRotationUtil.javaClassName "org.allbinary.media.image.ImageArrayRotationUtil")
(fn ImageArrayRotationUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.TOTAL_ANGLE "totalAngle: "))
(fn ImageArrayRotationUtil._jinit [self]
  (ImageArrayRotationUtil._init_fields self)
  self)
(fn ImageArrayRotationUtil.new []
  (ImageArrayRotationUtil._jinit (setmetatable {} ImageArrayRotationUtil)))
(fn ImageArrayRotationUtil.getInstance []
  ImageArrayRotationUtil.instance_f)
(fn ImageArrayRotationUtil.process [self imageProcessorInput input visitor]
  (var totalAngle nil)
  (if (rawequal input self.commonStrings.UP)
    (do
      (set totalAngle (tostring (- 90)))) (rawequal input self.commonStrings.DOWN)
    (do
      (set totalAngle (tostring 90)))
    (do
      (set totalAngle (tostring input))))
  (var generatedBufferedImage nil)
  (var bufferedImageArray (imageProcessorInput:getBufferedImageArray))
  (for [index 0 (- (or bufferedImageArray.n (length bufferedImageArray)) 1)]
    (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.TOTAL_ANGLE) ((. (require "allbinary_java") "to_string") totalAngle)) self self.commonStrings.RUN)
    (set generatedBufferedImage (: (ImageJ2SERotationUtil.getInstance) "getRotatedImage" (. bufferedImageArray (+ index 1)) ((. (require "allbinary_java") "number_value") totalAngle "intValue")))
    (visitor:visit generatedBufferedImage input index)))
(set ImageArrayRotationUtil.instance_f (ImageArrayRotationUtil.new))
ImageArrayRotationUtil

