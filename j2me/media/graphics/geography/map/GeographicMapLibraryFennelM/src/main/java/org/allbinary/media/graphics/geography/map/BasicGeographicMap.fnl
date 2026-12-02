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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BasicGeographicMap {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.BasicGeographicMap" BasicGeographicMap)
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
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var Layer (java_lazy "org.allbinary.layer.Layer"))
(var MathUtil (java_lazy "org.allbinary.logic.math.MathUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var SimpleGeographicMap (require "org.allbinary.media.graphics.geography.map.SimpleGeographicMap"))
(var GeographicMapInterface (require "org.allbinary.media.graphics.geography.map.GeographicMapInterface"))
(var BasicGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellPositionBaseFactory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory"))
(var GeographicMapCellPositionFactoryInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var GeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"))
(var SimpleGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_14]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_14 true) (set jf_val_14 true))))))
          (if jf_ret_14 jf_val_14
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (var class class)
  (while (and (not jf_ret_16) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_16 true) (set jf_val_16 true)))
    (when (not jf_ret_16)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_16 true) (set jf_val_16 true)))
      (when (not jf_ret_16)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_16 true) (set jf_val_16 true))))))
        (when (not jf_ret_16)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_16 jf_val_16
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_25) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_25 true) (set jf_val_25 method)))
    (when (not jf_ret_25)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_25 true) (set jf_val_25 method)))
      (when (not jf_ret_25)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_25 jf_val_25
    (do
    (. class name))))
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
(set BasicGeographicMap.__index BasicGeographicMap)
(set BasicGeographicMap.className "BasicGeographicMap")
(set BasicGeographicMap.javaClassName "org.allbinary.media.graphics.geography.map.BasicGeographicMap")
(setmetatable BasicGeographicMap {"__index" SimpleGeographicMap})
(set BasicGeographicMap.java_implements " GeographicMapInterface ")
(do
  (set BasicGeographicMap.java_interfaces (fn []
      [GeographicMapInterface])))
(fn BasicGeographicMap._init_fields [self]
  (set self.mathUtil (MathUtil.getInstance))
  (if (= self.geographicMapCellPositionFactory nil)
    (do
      (set self.geographicMapCellPositionFactory nil)))
  (if (= self.geographicMapCellPositionFactoryInterface nil)
    (do
      (set self.geographicMapCellPositionFactoryInterface nil)))
  (if (= self.geographicMapCellTypeFactory nil)
    (do
      (set self.geographicMapCellTypeFactory nil))))
(fn BasicGeographicMap._jinit [self id name cellTypeIdToGeographicMapCellType tiledLayer foregroundBasicColor backgroundBasicColor geographicMapCellPositionFactoryInterface geographicMapCellPositionBaseFactory geographicMapCellTypeFactory]
  (java_super_init SimpleGeographicMap self id name cellTypeIdToGeographicMapCellType tiledLayer foregroundBasicColor backgroundBasicColor)
  (BasicGeographicMap._init_fields self)
  (set self.geographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface)
  (set self.geographicMapCellPositionFactory (geographicMapCellPositionBaseFactory:getInstance self))
  (set self.geographicMapCellTypeFactory geographicMapCellTypeFactory)
  self)
(fn BasicGeographicMap.new [...]
  (var self (setmetatable {} BasicGeographicMap))
  (BasicGeographicMap._jinit self ...)
  self)
(fn BasicGeographicMap.getCellPosition [self direction oldGeographicMapCellPosition]
  (do
    (var switch_value direction)
    (if (= switch_value 0)
      (do
        (self.geographicMapCellPositionFactory:getAt (- (oldGeographicMapCellPosition:getColumn) 1) (oldGeographicMapCellPosition:getRow))) (= switch_value 1)
      (do
        (self.geographicMapCellPositionFactory:getAt (+ (oldGeographicMapCellPosition:getColumn) 1) (oldGeographicMapCellPosition:getRow))) (= switch_value 2)
      (do
        (self.geographicMapCellPositionFactory:getAt (oldGeographicMapCellPosition:getColumn) (- (oldGeographicMapCellPosition:getRow) 1))) (= switch_value 3)
      (do
        (self.geographicMapCellPositionFactory:getAt (oldGeographicMapCellPosition:getColumn) (+ (oldGeographicMapCellPosition:getRow) 1)))
      (do
        (error ((. (require "java.lang.Exception") "new") "Only Four Directions") 0)
        (values)))))
(do
  (java_overload BasicGeographicMap "getCellPosition" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition"))))))
(fn BasicGeographicMap.getCellPositionNoThrow [self direction oldGeographicMapCellPosition]
  (do
    (var switch_value direction)
    (if (= switch_value 0)
      (do
        (if (>= (- (oldGeographicMapCellPosition:getColumn) 1) 0)
          (do
            (self.geographicMapCellPositionFactory:getAt (- (oldGeographicMapCellPosition:getColumn) 1) (oldGeographicMapCellPosition:getRow)))
          (do
            SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (= switch_value 1)
      (do
        (if (< (+ (oldGeographicMapCellPosition:getColumn) 1) (: (self:getAllBinaryTiledLayer) "getColumns"))
          (do
            (self.geographicMapCellPositionFactory:getAt (+ (oldGeographicMapCellPosition:getColumn) 1) (oldGeographicMapCellPosition:getRow)))
          (do
            SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (= switch_value 2)
      (do
        (if (>= (- (oldGeographicMapCellPosition:getRow) 1) 0)
          (do
            (self.geographicMapCellPositionFactory:getAt (oldGeographicMapCellPosition:getColumn) (- (oldGeographicMapCellPosition:getRow) 1)))
          (do
            SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (= switch_value 3)
      (do
        (if (< (+ (oldGeographicMapCellPosition:getRow) 1) (: (self:getAllBinaryTiledLayer) "getRows"))
          (do
            (self.geographicMapCellPositionFactory:getAt (oldGeographicMapCellPosition:getColumn) (+ (oldGeographicMapCellPosition:getRow) 1)))
          (do
            SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
      (do
        SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
(do
  (java_overload BasicGeographicMap "getCellPositionNoThrow" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition"))))))
(fn BasicGeographicMap.isOfFourDirections [self oldGeographicMapCellPosition newGeographicMapCellPosition]
  (var jf_ret_40 false)
  (var jf_val_40 nil)
  (for [index 0 (- 4 1) &until jf_ret_40]
    (if (rawequal newGeographicMapCellPosition (self:getCellPositionNoThrow index oldGeographicMapCellPosition))
      (do
        (set jf_ret_40 true) (set jf_val_40 true))))
  (if jf_ret_40 jf_val_40
    (do
    false)))
(do
  (java_overload BasicGeographicMap "isOfFourDirections" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition"))))))
(fn BasicGeographicMap.getCellPositionAtXY [self x y]
  (var allBinaryTiledLayer (self:getAllBinaryTiledLayer))
  (var i_column (self.mathUtil:abs (/ x (allBinaryTiledLayer:getCellHeight))))
  (var i_row (self.mathUtil:abs (/ y (allBinaryTiledLayer:getCellWidth))))
  (self.geographicMapCellPositionFactory:getAt i_column i_row))
(do
  (java_overload BasicGeographicMap "getCellPositionAtXY" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn BasicGeographicMap.getCellPositionAtXYNoThrow [self x y]
  (var allBinaryTiledLayer (self:getAllBinaryTiledLayer))
  (var i_column (self.mathUtil:abs (/ x (allBinaryTiledLayer:getCellHeight))))
  (var i_row (self.mathUtil:abs (/ y (allBinaryTiledLayer:getCellWidth))))
  (if (and (> (allBinaryTiledLayer:getColumns) i_column) (> (allBinaryTiledLayer:getRows) i_row))
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (self.geographicMapCellPositionFactory:getAt i_column i_row))))))
      (if (not try_ok)
        (do
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        (do
          (if (and try_ok (= try_error "__jreturn"))
            (do
              try_value)
            (values)))))
    (do
      SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
(do
  (java_overload BasicGeographicMap "getCellPositionAtXYNoThrow" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn BasicGeographicMap.isOnMap [self geographicMapCellPosition]
  (var allBinaryTiledLayer (self:getAllBinaryTiledLayer))
  (var i_column (geographicMapCellPosition:getColumn))
  (var i_row (geographicMapCellPosition:getRow))
  (if (and (> (allBinaryTiledLayer:getColumns) i_column) (> (allBinaryTiledLayer:getRows) i_row))
    (do
      true)
    (do
      false)))
(do
  (java_overload BasicGeographicMap "isOnMap" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))))))
(fn BasicGeographicMap.getCellPositionAtNoThrow [self x y x2 y2 geographicMapCellPositionList]
  (geographicMapCellPositionList:clear)
  (var allBinaryTiledLayer (self:getAllBinaryTiledLayer))
  (var i_columnMin (self.mathUtil:abs (/ x (allBinaryTiledLayer:getCellHeight))))
  (var i_rowMin (self.mathUtil:abs (/ y (allBinaryTiledLayer:getCellWidth))))
  (var i_columnMax (+ (self.mathUtil:abs (/ x2 (allBinaryTiledLayer:getCellHeight))) 1))
  (var i_rowMax (+ (self.mathUtil:abs (/ y2 (allBinaryTiledLayer:getCellWidth))) 1))
  (for [columnIndex i_columnMin (- i_columnMax 1)]
    (for [rowIndex i_rowMin (- i_rowMax 1)]
      (if (and (> (allBinaryTiledLayer:getColumns) columnIndex) (> (allBinaryTiledLayer:getRows) rowIndex))
        (do
          (geographicMapCellPositionList:add (self.geographicMapCellPositionFactory:getAt columnIndex rowIndex))))))
  geographicMapCellPositionList)
(do
  (java_overload BasicGeographicMap "getCellPositionAtNoThrow" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")) (or (= java_a5 nil) (java_is java_a5 "BasicArrayList"))))))
(fn BasicGeographicMap.getCellPositionsAt [self layer currentCellPositionArray cellPositionArray]
  (var hasChanged false)
  (var size (or cellPositionArray.n (length cellPositionArray)))
  (var size2 (or (. (. cellPositionArray 1) "n") (length (. cellPositionArray 1))))
  (var xPortion (/ (layer:getXP) (- size 1)))
  (var yPortion (/ (layer:getYP) (- size 1)))
  (for [index 0 (- size 1)]
    (for [index2 0 (- size2 1)]
      (var x (* xPortion index))
      (var y (* yPortion index))
      (tset (. cellPositionArray (+ index 1)) (+ index2 1) (self:getCellPositionAtXY x y))
      (if (not (rawequal (. (. currentCellPositionArray (+ index 1)) (+ index2 1)) (. (. cellPositionArray (+ index 1)) (+ index2 1))))
        (do
          (set hasChanged true)))))
  hasChanged)
(do
  (java_overload BasicGeographicMap "getCellPositionsAt" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Layer"))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (and (and (and (= (type java_a3) "table") (= (getmetatable java_a3) nil)) (= java_a3.jt nil)) (or (= (. java_a3 1) nil) (= (type (. java_a3 1)) "table"))))))))
(fn BasicGeographicMap.getCellTypeAtXY [self x y]
  (var cellPosition (self:getCellPositionAtXY x y))
  (self:getCellTypeAt cellPosition))
(do
  (java_overload BasicGeographicMap "getCellTypeAtXY" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn BasicGeographicMap.getGeographicMapCellPositionFactory [self]
  self.geographicMapCellPositionFactory)
(java_overload BasicGeographicMap "getGeographicMapCellPositionFactory" 0)
(fn BasicGeographicMap.getGeographicMapCellPositionFactoryInterface [self]
  self.geographicMapCellPositionFactoryInterface)
(java_overload BasicGeographicMap "getGeographicMapCellPositionFactoryInterface" 0)
(fn BasicGeographicMap.getGeographicMapCellTypeFactory [self]
  self.geographicMapCellTypeFactory)
(java_overload BasicGeographicMap "getGeographicMapCellTypeFactory" 0)
(fn BasicGeographicMap.getId [self]
  ((java_super SimpleGeographicMap "getId" 0) self))
(java_overload BasicGeographicMap "getId" 0)
(fn BasicGeographicMap.getName [self]
  ((java_super SimpleGeographicMap "getName" 0) self))
(java_overload BasicGeographicMap "getName" 0)
(fn BasicGeographicMap.reset [self]
  ((java_super SimpleGeographicMap "reset" 0) self)
  (values))
(java_overload BasicGeographicMap "reset" 0)
(fn BasicGeographicMap.getAllBinaryTiledLayer [self]
  ((java_super SimpleGeographicMap "getAllBinaryTiledLayer" 0) self))
(java_overload BasicGeographicMap "getAllBinaryTiledLayer" 0)
(fn BasicGeographicMap.getCellTypeFromMapCellTypeInt [self cellTypeId]
  ((java_super SimpleGeographicMap "getCellTypeFromMapCellTypeInt" 1) self cellTypeId))
(do
  (java_overload BasicGeographicMap "getCellTypeFromMapCellTypeInt" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn BasicGeographicMap.getCellTypeAt [self cellPosition]
  ((java_super SimpleGeographicMap "getCellTypeAt" 1) self cellPosition))
(do
  (java_overload BasicGeographicMap "getCellTypeAt" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))))))
(fn BasicGeographicMap.getForegroundBasicColor [self]
  ((java_super SimpleGeographicMap "getForegroundBasicColor" 0) self))
(java_overload BasicGeographicMap "getForegroundBasicColor" 0)
(fn BasicGeographicMap.getBackgroundBasicColor [self]
  ((java_super SimpleGeographicMap "getBackgroundBasicColor" 0) self))
(java_overload BasicGeographicMap "getBackgroundBasicColor" 0)
(set BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY (java_new_array nil 0))
BasicGeographicMap

