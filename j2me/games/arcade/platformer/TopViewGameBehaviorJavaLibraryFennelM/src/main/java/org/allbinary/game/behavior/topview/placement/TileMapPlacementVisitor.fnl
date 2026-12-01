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
;; package org.allbinary.game.behavior.topview.placement
(var TileMapPlacementVisitor {})
(tset package.loaded "org.allbinary.game.behavior.topview.placement.TileMapPlacementVisitor" TileMapPlacementVisitor)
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
(var TiledMap (java_lazy "org.mapeditor.core.TiledMap"))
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
(set TileMapPlacementVisitor.__index TileMapPlacementVisitor)
(set TileMapPlacementVisitor.className "TileMapPlacementVisitor")
(set TileMapPlacementVisitor.javaClassName "org.allbinary.game.behavior.topview.placement.TileMapPlacementVisitor")
(fn TileMapPlacementVisitor._jinit [self]
  self)
(fn TileMapPlacementVisitor.new []
  (TileMapPlacementVisitor._jinit (setmetatable {} TileMapPlacementVisitor)))
(fn TileMapPlacementVisitor.visit [self lastMap mapData] nil)
TileMapPlacementVisitor

