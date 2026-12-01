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
(var ImageCreationUtil {})
(tset package.loaded "org.allbinary.media.image.ImageCreationUtil" ImageCreationUtil)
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
(set ImageCreationUtil.__index ImageCreationUtil)
(set ImageCreationUtil.className "ImageCreationUtil")
(set ImageCreationUtil.javaClassName "org.allbinary.media.image.ImageCreationUtil")
(fn ImageCreationUtil.getInstance []
  ImageCreationUtil.instance_f)
(fn ImageCreationUtil._jinit [self]
  self)
(fn ImageCreationUtil.new [...]
  (var self (setmetatable {} ImageCreationUtil))
  (ImageCreationUtil._jinit self ...)
  self)
(fn ImageCreationUtil.createImageWH [self width height]
  (var image (: (GameFeatureImageCacheFactory.getInstance) "get" (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")) width height))
  image)
(fn ImageCreationUtil.createImage [self width height maxScaleX maxScaleY]
  (var image (: (GameFeatureImageCacheFactory.getInstance) "get" (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")) (+ (java_int (* (+ width 0.0) maxScaleX)) 1) (+ (java_int (* (+ height 0.0) maxScaleY)) 1)))
  image)
(set ImageCreationUtil.instance_f (ImageCreationUtil.new))
ImageCreationUtil

