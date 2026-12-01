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
;; package org.allbinary.game.behavior.topview
(var TopViewCharacterInterface {})
(tset package.loaded "org.allbinary.game.behavior.topview.TopViewCharacterInterface" TopViewCharacterInterface)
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
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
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
(set TopViewCharacterInterface.__index TopViewCharacterInterface)
(set TopViewCharacterInterface.className "TopViewCharacterInterface")
(set TopViewCharacterInterface.javaClassName "org.allbinary.game.behavior.topview.TopViewCharacterInterface")
(fn TopViewCharacterInterface.terrainMove [self geographicMapInterfaceArray geographicMapCellTypeArray x y]
  (error "abstract method terrainMove")
  (values))
(fn TopViewCharacterInterface.terrainEvent [self x y geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition]
  (error "abstract method terrainEvent")
  (values))
(fn TopViewCharacterInterface.move [self]
  (error "abstract method move")
  (values))
(fn TopViewCharacterInterface.upp [self]
  (error "abstract method upp")
  (values))
(fn TopViewCharacterInterface.leftp [self]
  (error "abstract method leftp")
  (values))
(fn TopViewCharacterInterface.rightp [self]
  (error "abstract method rightp")
  (values))
(fn TopViewCharacterInterface.reset [self]
  (error "abstract method reset")
  (values))
TopViewCharacterInterface

