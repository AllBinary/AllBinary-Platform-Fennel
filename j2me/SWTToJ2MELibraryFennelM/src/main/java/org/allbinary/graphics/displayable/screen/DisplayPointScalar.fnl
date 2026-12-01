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
;; package org.allbinary.graphics.displayable.screen
(var DisplayPointScalar {})
(tset package.loaded "org.allbinary.graphics.displayable.screen.DisplayPointScalar" DisplayPointScalar)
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
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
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
(set DisplayPointScalar.__index DisplayPointScalar)
(set DisplayPointScalar.className "DisplayPointScalar")
(set DisplayPointScalar.javaClassName "org.allbinary.graphics.displayable.screen.DisplayPointScalar")
(fn DisplayPointScalar.getInstance []
  DisplayPointScalar.instance_f)
(fn DisplayPointScalar._jinit [self]
  self)
(fn DisplayPointScalar.new [...]
  (var self (setmetatable {} DisplayPointScalar))
  (DisplayPointScalar._jinit self ...)
  self)
(fn DisplayPointScalar.processX [self value]
  value)
(fn DisplayPointScalar.processY [self value]
  value)
(fn DisplayPointScalar.process [self point]
  point)
(set DisplayPointScalar.instance_f (DisplayPointScalar.new))
DisplayPointScalar

