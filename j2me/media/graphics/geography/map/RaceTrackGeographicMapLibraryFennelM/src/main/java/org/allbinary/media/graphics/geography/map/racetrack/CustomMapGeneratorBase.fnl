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
;; package org.allbinary.media.graphics.geography.map.racetrack
(var CustomMapGeneratorBase {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBase" CustomMapGeneratorBase)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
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
(set CustomMapGeneratorBase.__index CustomMapGeneratorBase)
(set CustomMapGeneratorBase.className "CustomMapGeneratorBase")
(set CustomMapGeneratorBase.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBase")
(fn CustomMapGeneratorBase._jinit [self]
  self)
(fn CustomMapGeneratorBase.new []
  (CustomMapGeneratorBase._jinit (setmetatable {} CustomMapGeneratorBase)))
(fn CustomMapGeneratorBase.copyMapIntoCustomMap [self] nil)
(fn CustomMapGeneratorBase.getCustomMapArray [self]
  (. (NullUtil.getInstance) "NULL_INT_ARRAY_ARRAY"))
(fn CustomMapGeneratorBase.getCustomType [self column row currentType]
  (- 1))
CustomMapGeneratorBase

