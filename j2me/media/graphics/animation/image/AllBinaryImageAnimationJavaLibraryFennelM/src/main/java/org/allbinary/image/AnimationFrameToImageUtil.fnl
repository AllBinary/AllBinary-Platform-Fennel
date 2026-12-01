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
;; package org.allbinary.image
(var AnimationFrameToImageUtil {})
(tset package.loaded "org.allbinary.image.AnimationFrameToImageUtil" AnimationFrameToImageUtil)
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
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var GameFeatureImageCacheFactory (java_lazy "org.allbinary.image.GameFeatureImageCacheFactory"))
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
(set AnimationFrameToImageUtil.__index AnimationFrameToImageUtil)
(set AnimationFrameToImageUtil.className "AnimationFrameToImageUtil")
(set AnimationFrameToImageUtil.javaClassName "org.allbinary.image.AnimationFrameToImageUtil")
(fn AnimationFrameToImageUtil._jinit [self]
  self)
(fn AnimationFrameToImageUtil.new []
  (AnimationFrameToImageUtil._jinit (setmetatable {} AnimationFrameToImageUtil)))
(fn AnimationFrameToImageUtil.getInstance []
  AnimationFrameToImageUtil.instance_f)
(fn AnimationFrameToImageUtil.getInstanceTranslate [self width height animationInterface]
  (var image (: (GameFeatureImageCacheFactory.getInstance) "get" (or (. (getmetatable AnimationFrameToImageUtil.instance_f) "javaClassName") (. (getmetatable AnimationFrameToImageUtil.instance_f) "className")) (// (* width 3) (lshift 1 1)) (// (* height 3) (lshift 1 1))))
  (var graphics (image:getGraphics))
  (var tranlateX (// width (lshift 1 2)))
  (var tranlateY (// height (lshift 1 2)))
  (graphics:translate tranlateX tranlateY)
  (animationInterface:paintXY graphics 0 0)
  (graphics:translate (- tranlateX) (- tranlateY))
  image)
(fn AnimationFrameToImageUtil.getInstanceWH [self width height animationInterface]
  (var image (: (GameFeatureImageCacheFactory.getInstance) "get" (or (. (getmetatable AnimationFrameToImageUtil.instance_f) "javaClassName") (. (getmetatable AnimationFrameToImageUtil.instance_f) "className")) width height))
  (var graphics (image:getGraphics))
  (animationInterface:paintXY graphics 0 0)
  image)
(set AnimationFrameToImageUtil.instance_f (AnimationFrameToImageUtil.new))
AnimationFrameToImageUtil

