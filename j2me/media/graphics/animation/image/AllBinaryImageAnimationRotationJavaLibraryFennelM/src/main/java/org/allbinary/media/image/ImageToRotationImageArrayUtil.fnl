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
(var ImageToRotationImageArrayUtil {})
(tset package.loaded "org.allbinary.media.image.ImageToRotationImageArrayUtil" ImageToRotationImageArrayUtil)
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
(var ImageRotationUtil (java_lazy "org.allbinary.media.image.ImageRotationUtil"))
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
(set ImageToRotationImageArrayUtil.__index ImageToRotationImageArrayUtil)
(set ImageToRotationImageArrayUtil.className "ImageToRotationImageArrayUtil")
(set ImageToRotationImageArrayUtil.javaClassName "org.allbinary.media.image.ImageToRotationImageArrayUtil")
(fn ImageToRotationImageArrayUtil.getInstance []
  ImageToRotationImageArrayUtil.instance_f)
(fn ImageToRotationImageArrayUtil._jinit [self]
  self)
(fn ImageToRotationImageArrayUtil.new [...]
  (var self (setmetatable {} ImageToRotationImageArrayUtil))
  (ImageToRotationImageArrayUtil._jinit self ...)
  self)
(fn ImageToRotationImageArrayUtil.generate [self image angleIncrement totalAngle]
  (var imageRotationUtil (ImageRotationUtil.getInstance))
  (var totalFrames (java_idiv totalAngle angleIncrement))
  (var imageArray (java_new_array nil totalFrames))
  (tset imageArray 1 image)
  (for [index 1 (- totalFrames 1)]
    (tset imageArray (+ index 1) (imageRotationUtil:createRotatedImage image (* index angleIncrement))))
  imageArray)
(set ImageToRotationImageArrayUtil.instance_f (ImageToRotationImageArrayUtil.new))
ImageToRotationImageArrayUtil

