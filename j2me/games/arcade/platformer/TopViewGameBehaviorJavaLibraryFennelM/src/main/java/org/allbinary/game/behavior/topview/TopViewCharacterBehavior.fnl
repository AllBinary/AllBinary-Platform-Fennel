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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TopViewCharacterBehavior {})
(tset package.loaded "org.allbinary.game.behavior.topview.TopViewCharacterBehavior" TopViewCharacterBehavior)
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
(var Direction (java_lazy "org.allbinary.direction.Direction"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var BasicTopViewGeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory"))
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
(set TopViewCharacterBehavior.__index TopViewCharacterBehavior)
(set TopViewCharacterBehavior.className "TopViewCharacterBehavior")
(set TopViewCharacterBehavior.javaClassName "org.allbinary.game.behavior.topview.TopViewCharacterBehavior")
(fn TopViewCharacterBehavior._jinit [self]
  self)
(fn TopViewCharacterBehavior.new []
  (TopViewCharacterBehavior._jinit (setmetatable {} TopViewCharacterBehavior)))
(fn TopViewCharacterBehavior.terrainEvent [self layer direction x y geographicMapInterfaceArray geographicMapCellPosition] nil)
(fn TopViewCharacterBehavior.terrainMove [self layer geographicMapInterfaceArray x y] nil)
(fn TopViewCharacterBehavior.hasSolidBlock [self geographicMapInterfaceArray geographicMapCellTypeArray]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var size (or geographicMapInterfaceArray.n (length geographicMapInterfaceArray)))
  (var basicTopViewGeographicMapCellTypeFactory nil)
  (for [index 0 (- size 1) &until jf_ret_12]
    (set basicTopViewGeographicMapCellTypeFactory (: (. geographicMapInterfaceArray (+ index 1)) "getGeographicMapCellTypeFactory"))
    (if (basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE:isType (. geographicMapCellTypeArray (+ index 1)))
      (do
        (set jf_ret_12 true) (set jf_val_12 true))))
  (if jf_ret_12 jf_val_12
    (do
    false)))
TopViewCharacterBehavior

