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
;; package org.allbinary.media.image.cache
(var BufferedImageInfo {})
(tset package.loaded "org.allbinary.media.image.cache.BufferedImageInfo" BufferedImageInfo)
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
(set BufferedImageInfo.__index BufferedImageInfo)
(set BufferedImageInfo.className "BufferedImageInfo")
(set BufferedImageInfo.javaClassName "org.allbinary.media.image.cache.BufferedImageInfo")
(fn BufferedImageInfo._init_fields [self]
  (if (= self.width nil)
    (do
      (set self.width 0)))
  (if (= self.height nil)
    (do
      (set self.height 0)))
  (if (= self.type nil)
    (do
      (set self.type 0))))
(fn BufferedImageInfo._jinit [self width height type]
  (BufferedImageInfo._init_fields self)
  (set self.width width)
  (set self.height height)
  (set self.type type)
  self)
(fn BufferedImageInfo.new [...]
  (var self (setmetatable {} BufferedImageInfo))
  (BufferedImageInfo._jinit self ...)
  self)
(fn BufferedImageInfo.getWidth [self]
  self.width)
(fn BufferedImageInfo.setWidth [self width]
  (set self.width width))
(fn BufferedImageInfo.getHeight [self]
  self.height)
(fn BufferedImageInfo.setHeight [self height]
  (set self.height height))
(fn BufferedImageInfo.getType [self]
  self.type)
(fn BufferedImageInfo.setType [self type]
  (set self.type type))
(fn BufferedImageInfo.toString [self]
  (var commonLabels (CommonLabels.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "BufferedImageInfo -")
  (stringBuffer:append commonLabels.WIDTH_LABEL)
  (stringBuffer:appendint (self:getWidth))
  (stringBuffer:append commonLabels.HEIGHT_LABEL)
  (stringBuffer:appendint (self:getHeight))
  (stringBuffer:append " Type: ")
  (stringBuffer:appendint (self:getType))
  (tostring stringBuffer))
(do
  (set BufferedImageInfo.__tostring (fn [self]
      (self:toString))))
BufferedImageInfo

