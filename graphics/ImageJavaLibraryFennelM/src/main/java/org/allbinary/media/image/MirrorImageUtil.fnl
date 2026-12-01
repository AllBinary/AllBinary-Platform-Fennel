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
(var MirrorImageUtil {})
(tset package.loaded "org.allbinary.media.image.MirrorImageUtil" MirrorImageUtil)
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
(var Graphics2D (java_lazy "java.awt.Graphics2D"))
(var AffineTransform (java_lazy "java.awt.geom.AffineTransform"))
(var AffineTransformOp (java_lazy "java.awt.image.AffineTransformOp"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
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
(set MirrorImageUtil.__index MirrorImageUtil)
(set MirrorImageUtil.className "MirrorImageUtil")
(set MirrorImageUtil.javaClassName "org.allbinary.media.image.MirrorImageUtil")
(fn MirrorImageUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.imageUtil (ImageUtil.getInstance)))
(fn MirrorImageUtil.getInstance []
  MirrorImageUtil.instance_f)
(fn MirrorImageUtil._jinit [self]
  (MirrorImageUtil._init_fields self)
  self)
(fn MirrorImageUtil.new [...]
  (var self (setmetatable {} MirrorImageUtil))
  (MirrorImageUtil._jinit self ...)
  self)
(fn MirrorImageUtil.getImage [self bufferedImage verticle horizontal]
  (var bufferedImage bufferedImage)
  (self.logUtil:putF "Starting" self "getImage")
  (var newBufferedImage (self.imageUtil:create (bufferedImage:getWidth nil) (bufferedImage:getHeight nil)))
  (var g (newBufferedImage:createGraphics))
  (if verticle
    (do
      (var tx (AffineTransform.getScaleInstance 1 (- 1)))
      (tx:translate 0 (- (bufferedImage:getHeight nil)))
      (var op (AffineTransformOp.new tx AffineTransformOp.TYPE_NEAREST_NEIGHBOR))
      (set bufferedImage (op:filter bufferedImage nil))))
  (if horizontal
    (do
      (var tx (AffineTransform.getScaleInstance (- 1) 1))
      (tx:translate (- (bufferedImage:getWidth nil)) 0)
      (var op (AffineTransformOp.new tx AffineTransformOp.TYPE_NEAREST_NEIGHBOR))
      (set bufferedImage (op:filter bufferedImage nil))))
  (g:drawImage bufferedImage 0 0 (bufferedImage:getWidth nil) (bufferedImage:getHeight nil) nil)
  (g:dispose)
  newBufferedImage)
(fn MirrorImageUtil.getImages [self bufferedImage verticle horizontal]
  (var width (bufferedImage:getWidth))
  (var height (bufferedImage:getHeight))
  (var cellHeight height)
  (var cellWidth height)
  (var numberOfFramesPerOrientation (java_idiv width cellWidth))
  (var numberOfFrames numberOfFramesPerOrientation)
  (if verticle
    (do
      (set numberOfFrames (* numberOfFrames 2))))
  (if horizontal
    (do
      (set numberOfFrames (* numberOfFrames 2))))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "numberOfFramesPerOrientation: ") ((. (require "allbinary_java") "to_string") numberOfFramesPerOrientation))) ((. (require "allbinary_java") "to_string") " numberOfFrames: "))) ((. (require "allbinary_java") "to_string") numberOfFrames)) self "getImages")
  (var bufferedImageArray (java_new_array nil numberOfFrames))
  (var y 0)
  (for [index 0 (- numberOfFramesPerOrientation 1)]
    (var x (* index cellWidth))
    (tset bufferedImageArray (+ index 1) (bufferedImage:getSubimage x y cellWidth cellHeight)))
  (for [index 0 (- numberOfFramesPerOrientation 1)]
    (tset bufferedImageArray (+ (+ index numberOfFramesPerOrientation) 1) (self:getImage (. bufferedImageArray (+ index 1)) verticle horizontal)))
  bufferedImageArray)
(set MirrorImageUtil.instance_f (MirrorImageUtil.new))
MirrorImageUtil

