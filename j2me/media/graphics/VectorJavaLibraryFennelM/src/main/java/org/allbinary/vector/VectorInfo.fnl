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
;; package org.allbinary.vector
(var VectorInfo {})
(tset package.loaded "org.allbinary.vector.VectorInfo" VectorInfo)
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
(set VectorInfo.__index VectorInfo)
(set VectorInfo.className "VectorInfo")
(set VectorInfo.javaClassName "org.allbinary.vector.VectorInfo")
(fn VectorInfo._init_fields [self]
  (if (= self.width nil)
    (do
      (set self.width 0)))
  (if (= self.height nil)
    (do
      (set self.height 0)))
  (if (= self.points nil)
    (do
      (set self.points nil)))
  (if (= self.totalFrames nil)
    (do
      (set self.totalFrames 0))))
(fn VectorInfo._jinit [self width height points totalFrames]
  (VectorInfo._init_fields self)
  (set self.width width)
  (set self.height height)
  (set self.points points)
  (set self.totalFrames totalFrames)
  self)
(fn VectorInfo.new [...]
  (var self (setmetatable {} VectorInfo))
  (VectorInfo._jinit self ...)
  self)
(fn VectorInfo.getWidth [self]
  self.width)
(fn VectorInfo.setWidth [self width]
  (set self.width width))
(fn VectorInfo.getHeight [self]
  self.height)
(fn VectorInfo.setHeight [self height]
  (set self.height height))
(fn VectorInfo.getPoints [self]
  self.points)
(fn VectorInfo.setPoints [self points]
  (set self.points points))
(fn VectorInfo.getTotalFrames [self]
  self.totalFrames)
(fn VectorInfo.setTotalFrames [self totalFrames]
  (set self.totalFrames totalFrames))
VectorInfo

