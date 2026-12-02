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
;; package org.allbinary.graphics.j2me.workarea.tools
(var Points {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.tools.Points" Points)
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
(var PointsInterface (require "org.allbinary.graphics.j2me.workarea.tools.PointsInterface"))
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
(set Points.__index Points)
(set Points.className "Points")
(set Points.javaClassName "org.allbinary.graphics.j2me.workarea.tools.Points")
(set Points.java_implements " PointsInterface ")
(do
  (set Points.java_interfaces (fn []
      [PointsInterface])))
(fn Points._init_fields [self]
  (if (= self.pointVector nil)
    (do
      (set self.pointVector nil))))
(fn Points._jinit [self]
  (Points._init_fields self)
  (set self.pointVector (BasicArrayListD.new))
  self)
(fn Points.new [...]
  (var self (setmetatable {} Points))
  (Points._jinit self ...)
  self)
(fn Points.init [self]
  (self.pointVector:clear)
  (values))
(fn Points.getPoints [self]
  self.pointVector)
(fn Points.addPoints [self vector]
  (self.pointVector:addAll2 vector)
  (values))
(fn Points.isValid [self]
  (if (> (self.pointVector:size) 1)
    (do
      true)
    (do
      false)))
(fn Points.getSize [self]
  (self.pointVector:size))
Points

