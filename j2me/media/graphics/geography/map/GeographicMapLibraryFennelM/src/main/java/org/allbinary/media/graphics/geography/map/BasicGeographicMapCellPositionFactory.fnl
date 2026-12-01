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
;; package org.allbinary.media.graphics.geography.map
(var BasicGeographicMapCellPositionFactory {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory" BasicGeographicMapCellPositionFactory)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellPositionFactoryInitVisitorInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface"))
(var GeographicMapCellPositionFactoryInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set BasicGeographicMapCellPositionFactory.__index BasicGeographicMapCellPositionFactory)
(set BasicGeographicMapCellPositionFactory.className "BasicGeographicMapCellPositionFactory")
(set BasicGeographicMapCellPositionFactory.javaClassName "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory")
(fn BasicGeographicMapCellPositionFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.geographicMapCellPositionArray nil)
    (do
      (set self.geographicMapCellPositionArray nil)))
  (if (= self.geographicMapInterface nil)
    (do
      (set self.geographicMapInterface nil)))
  (if (= self.geographicMapCellPositionFactoryInterface nil)
    (do
      (set self.geographicMapCellPositionFactoryInterface nil)))
  (if (= self.columns nil)
    (do
      (set self.columns 0)))
  (if (= self.rows nil)
    (do
      (set self.rows 0)))
  (if (= self.tiledLayer nil)
    (do
      (set self.tiledLayer nil))))
(fn BasicGeographicMapCellPositionFactory._jinit [self geographicMapInterface]
  (BasicGeographicMapCellPositionFactory._init_fields self)
  (set self.geographicMapInterface geographicMapInterface)
  (set self.geographicMapCellPositionFactoryInterface (self.geographicMapInterface:getGeographicMapCellPositionFactoryInterface))
  (set self.tiledLayer (self.geographicMapInterface:getAllBinaryTiledLayer))
  (set self.columns (self.tiledLayer:getColumns))
  (set self.rows (self.tiledLayer:getRows))
  (set self.geographicMapCellPositionArray (java_new_array nil self.rows self.columns))
  (self:init)
  self)
(fn BasicGeographicMapCellPositionFactory.new [...]
  (var self (setmetatable {} BasicGeographicMapCellPositionFactory))
  (BasicGeographicMapCellPositionFactory._jinit self ...)
  self)
(fn BasicGeographicMapCellPositionFactory.init [self]
  (var tiledLayer self.tiledLayer)
  (var columns (self:getColumns))
  (var rows (self:getRows))
  (var width (tiledLayer:getCellWidth))
  (var height (tiledLayer:getCellHeight))
  (for [column 0 (- columns 1)]
    (for [row 0 (- rows 1)]
      (self:createInstance column row width height))))
(fn BasicGeographicMapCellPositionFactory.visit [self geographicMapCelPositionFactoryInitVisitorInterface]
  (var tiledLayer self.tiledLayer)
  (var columns (self:getColumns))
  (var rows (self:getRows))
  (var (try_ok try_error try_value) (pcall (fn []
      (var cellPosition nil)
      (for [column 0 (- columns 1)]
        (for [row 0 (- rows 1)]
          (set cellPosition (self:getAt column row))
          (geographicMapCelPositionFactoryInitVisitorInterface:visit tiledLayer cellPosition))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonSeps (CommonSeps.getInstance))
      (self.logUtil:put (tostring (: (: (: (: (: (: (StringMaker.new) "append" commonSeps.BRACKET_OPEN) "appendint" rows) "append" commonSeps.BRACKET_CLOSE) "append" commonSeps.BRACKET_OPEN) "appendint" columns) "append" commonSeps.BRACKET_CLOSE)) self "visit" e)
      (error e 0))))
(fn BasicGeographicMapCellPositionFactory.getAt [self i_column i_row]
  (. (. self.geographicMapCellPositionArray (+ i_row 1)) (+ i_column 1)))
(fn BasicGeographicMapCellPositionFactory.getInstance [self anotherMapGeographicMapCellPosition]
  (self:getAt (anotherMapGeographicMapCellPosition:getColumn) (anotherMapGeographicMapCellPosition:getRow)))
(fn BasicGeographicMapCellPositionFactory.createInstance [self i_column i_row width height]
  (var cellPositionCanBeNull (. (. self.geographicMapCellPositionArray (+ i_row 1)) (+ i_column 1)))
  (if (rawequal cellPositionCanBeNull nil)
    (do
      (set cellPositionCanBeNull (self.geographicMapCellPositionFactoryInterface:getInstance self.geographicMapInterface i_column i_row self.columns self.rows width height))
      (tset (. self.geographicMapCellPositionArray (+ i_row 1)) (+ i_column 1) cellPositionCanBeNull)))
  cellPositionCanBeNull)
(fn BasicGeographicMapCellPositionFactory.getColumns [self]
  self.columns)
(fn BasicGeographicMapCellPositionFactory.getRows [self]
  self.rows)
BasicGeographicMapCellPositionFactory

