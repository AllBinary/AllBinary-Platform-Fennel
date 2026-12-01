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
(var PaintableToImageUtil {})
(tset package.loaded "org.allbinary.image.PaintableToImageUtil" PaintableToImageUtil)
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
(var PaintableInterface (java_lazy "org.allbinary.graphics.paint.PaintableInterface"))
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
(set PaintableToImageUtil.__index PaintableToImageUtil)
(set PaintableToImageUtil.className "PaintableToImageUtil")
(set PaintableToImageUtil.javaClassName "org.allbinary.image.PaintableToImageUtil")
(fn PaintableToImageUtil._jinit [self]
  self)
(fn PaintableToImageUtil.new []
  (PaintableToImageUtil._jinit (setmetatable {} PaintableToImageUtil)))
(fn PaintableToImageUtil.getImage [paintableInterface width height]
  (var image (: (GameFeatureImageCacheFactory.getInstance) "get" (or (. (getmetatable PaintableToImageUtil.instance_f) "javaClassName") (. (getmetatable PaintableToImageUtil.instance_f) "className")) width height))
  (var graphics (image:getGraphics))
  (paintableInterface:paint graphics)
  image)
(set PaintableToImageUtil.instance_f (PaintableToImageUtil.new))
PaintableToImageUtil

