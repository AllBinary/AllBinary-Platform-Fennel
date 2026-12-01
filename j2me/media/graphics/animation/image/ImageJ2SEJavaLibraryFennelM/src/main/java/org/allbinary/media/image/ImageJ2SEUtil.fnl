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
(var ImageJ2SEUtil {})
(tset package.loaded "org.allbinary.media.image.ImageJ2SEUtil" ImageJ2SEUtil)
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
(var Color (java_lazy "java.awt.Color"))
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
(set ImageJ2SEUtil.__index ImageJ2SEUtil)
(set ImageJ2SEUtil.className "ImageJ2SEUtil")
(set ImageJ2SEUtil.javaClassName "org.allbinary.media.image.ImageJ2SEUtil")
(fn ImageJ2SEUtil._init_fields [self]
  (set self.TRANSPARENT_COLOR (Color.new 0 0 0 0)))
(fn ImageJ2SEUtil._jinit [self]
  (ImageJ2SEUtil._init_fields self)
  self)
(fn ImageJ2SEUtil.new []
  (ImageJ2SEUtil._jinit (setmetatable {} ImageJ2SEUtil)))
(fn ImageJ2SEUtil.getInstance []
  ImageJ2SEUtil.instance_f)
(set ImageJ2SEUtil.instance_f (ImageJ2SEUtil.new))
ImageJ2SEUtil

