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
;; package org.allbinary.media
(var ScaleProperties {})
(tset package.loaded "org.allbinary.media.ScaleProperties" ScaleProperties)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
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
(set ScaleProperties.__index ScaleProperties)
(set ScaleProperties.className "ScaleProperties")
(set ScaleProperties.javaClassName "org.allbinary.media.ScaleProperties")
(fn ScaleProperties._init_fields [self]
  (if (= self.scaleX nil)
    (do
      (set self.scaleX 0.0)))
  (if (= self.scaleY nil)
    (do
      (set self.scaleY 0.0)))
  (if (= self.scaleWidth nil)
    (do
      (set self.scaleWidth 0)))
  (if (= self.scaleHeight nil)
    (do
      (set self.scaleHeight 0)))
  (if (= self.shouldScale nil)
    (do
      (set self.shouldScale false))))
(fn ScaleProperties._jinit [self]
  (ScaleProperties._init_fields self)
  self)
(fn ScaleProperties.new []
  (ScaleProperties._jinit (setmetatable {} ScaleProperties)))
(fn ScaleProperties.toString [self]
  (tostring (: (: (: (: (: (: (: (: (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "COLON_SEP")) "appendboolean" self.shouldScale) "append" "scaleX: ") "appendfloat" self.scaleX) "append" "scaleY: ") "appendfloat" self.scaleY) "append" "scaleWidth: ") "appendint" self.scaleWidth) "append" "scaleHeight: ") "appendint" self.scaleHeight)))
(do
  (set ScaleProperties.__tostring (fn [self]
      (self:toString))))
(set ScaleProperties.instance_f (ScaleProperties.new))
ScaleProperties

