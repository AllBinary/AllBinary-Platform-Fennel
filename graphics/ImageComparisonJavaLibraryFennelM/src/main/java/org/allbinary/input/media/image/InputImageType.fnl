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
;; package org.allbinary.input.media.image
(var InputImageType {})
(tset package.loaded "org.allbinary.input.media.image.InputImageType" InputImageType)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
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
(set InputImageType.__index InputImageType)
(set InputImageType.className "InputImageType")
(set InputImageType.javaClassName "org.allbinary.input.media.image.InputImageType")
(fn InputImageType._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.index nil)
    (do
      (set self.index 0))))
(fn InputImageType._jinit [self name index]
  (InputImageType._init_fields self)
  (set self.name_f name)
  (set self.index index)
  (InputImageType.TYPE_VECTOR:add self)
  (InputImageType.hashMap:put (self:getName) self)
  self)
(fn InputImageType.new [...]
  (var self (setmetatable {} InputImageType))
  (InputImageType._jinit self ...)
  self)
(fn InputImageType.toString [self]
  (.. ((. (require "allbinary_java") "to_string") "ImageType: ") ((. (require "allbinary_java") "to_string") (self:getName))))
(do
  (set InputImageType.__tostring (fn [self]
      (self:toString))))
(fn InputImageType.getName [self]
  self.name_f)
(fn InputImageType.getInstance [imageTypeString]
  (InputImageType.hashMap:get imageTypeString))
(fn InputImageType.getAllAsVector []
  InputImageType.TYPE_VECTOR)
(fn InputImageType.getIndex [self]
  self.index)
(set InputImageType.hashMap (: (StdUtil.getInstance) "createHashMap"))
(set InputImageType.TYPE_VECTOR (BasicArrayListD.new))
(set InputImageType.CAPTURE (InputImageType.new "Capture" 0))
(set InputImageType.COMPARISON (InputImageType.new "Comparison" 1))
(set InputImageType.MOTION (InputImageType.new "Motion" 2))
InputImageType

