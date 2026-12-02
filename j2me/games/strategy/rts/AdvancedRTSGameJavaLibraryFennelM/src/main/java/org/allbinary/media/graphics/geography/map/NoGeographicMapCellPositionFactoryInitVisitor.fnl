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
;; package org.allbinary.media.graphics.geography.map
(var NoGeographicMapCellPositionFactoryInitVisitor {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.NoGeographicMapCellPositionFactoryInitVisitor" NoGeographicMapCellPositionFactoryInitVisitor)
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
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var GeographicMapCellPositionFactoryInitVisitorInterface (require "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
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
(set NoGeographicMapCellPositionFactoryInitVisitor.__index NoGeographicMapCellPositionFactoryInitVisitor)
(set NoGeographicMapCellPositionFactoryInitVisitor.className "NoGeographicMapCellPositionFactoryInitVisitor")
(set NoGeographicMapCellPositionFactoryInitVisitor.javaClassName "org.allbinary.media.graphics.geography.map.NoGeographicMapCellPositionFactoryInitVisitor")
(set NoGeographicMapCellPositionFactoryInitVisitor.java_implements " GeographicMapCellPositionFactoryInitVisitorInterface ")
(do
  (set NoGeographicMapCellPositionFactoryInitVisitor.java_interfaces (fn []
      [GeographicMapCellPositionFactoryInitVisitorInterface])))
(fn NoGeographicMapCellPositionFactoryInitVisitor._jinit [self]
  self)
(fn NoGeographicMapCellPositionFactoryInitVisitor.new []
  (NoGeographicMapCellPositionFactoryInitVisitor._jinit (setmetatable {} NoGeographicMapCellPositionFactoryInitVisitor)))
(fn NoGeographicMapCellPositionFactoryInitVisitor.visit [self tiledLayer cellPosition] nil)
NoGeographicMapCellPositionFactoryInitVisitor

