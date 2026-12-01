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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageTypeUtil {})
(tset package.loaded "org.allbinary.image.ImageTypeUtil" ImageTypeUtil)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set ImageTypeUtil.__index ImageTypeUtil)
(set ImageTypeUtil.className "ImageTypeUtil")
(set ImageTypeUtil.javaClassName "org.allbinary.image.ImageTypeUtil")
(fn ImageTypeUtil._init_fields [self]
  (set self.PNG "png")
  (set self.JPG "jpg")
  (set self.GIF "gif")
  (tset self "list" (BasicArrayListD.new)))
(fn ImageTypeUtil._jinit [self]
  (ImageTypeUtil._init_fields self)
  (: (. self "list") "add" self.JPG)
  (: (. self "list") "add" self.GIF)
  (: (. self "list") "add" self.PNG)
  self)
(fn ImageTypeUtil.new [...]
  (var self (setmetatable {} ImageTypeUtil))
  (ImageTypeUtil._jinit self ...)
  self)
(fn ImageTypeUtil.isSupported [self mediaFileType]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var mediaFileType mediaFileType)
  (set mediaFileType (string.lower mediaFileType))
  (for [index (- (: (. self "list") "size") 1) 0 (- 1) &until jf_ret_11]
    (var name (: (. self "list") "get" index))
    (if (rawequal (or (or (and (< mediaFileType name) (- 1)) (and (> mediaFileType name) 1)) 0) 0)
      (do
        (set jf_ret_11 true) (set jf_val_11 true))))
  (if jf_ret_11 jf_val_11
    (do
    false)))
(fn ImageTypeUtil.getInstance []
  ImageTypeUtil.SINGLETON)
(set ImageTypeUtil.SINGLETON (ImageTypeUtil.new))
ImageTypeUtil

