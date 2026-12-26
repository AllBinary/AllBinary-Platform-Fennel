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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_15 false)
  (var jf_val_15 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_15]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_15 true) (set jf_val_15 true))))))
          (if jf_ret_15 jf_val_15
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var class class)
  (while (and (not jf_ret_17) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_17 true) (set jf_val_17 true)))
    (when (not jf_ret_17)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_17 true) (set jf_val_17 true)))
      (when (not jf_ret_17)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_17]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_17 true) (set jf_val_17 true))))))
        (when (not jf_ret_17)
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
  (if jf_ret_17 jf_val_17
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_24 false)
        (var jf_val_24 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_25 false)
                (while (and (not (or jf_brk_25 jf_ret_24)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_24 true) (set jf_val_24 false)))
                      (when (not jf_ret_24)
                        (set jf_brk_25 true))))
                  (when (not (or jf_brk_25 jf_ret_24))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_24 jf_val_24
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_29 false)
      (while (and (not jf_brk_29) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_29 true)))
        (when (not jf_brk_29)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set BasicGeographicMap.__index BasicGeographicMap)
(set BasicGeographicMap.className "BasicGeographicMap")
(set BasicGeographicMap.javaClassName "org.allbinary.media.graphics.geography.map.BasicGeographicMap")
(setmetatable BasicGeographicMap {"__index" SimpleGeographicMap})
(set BasicGeographicMap.java_implements " GeographicMapInterface ")
(do
  (set BasicGeographicMap.java_interfaces (fn []
      [GeographicMapInterface])))
(fn BasicGeographicMap._init_fields [self]
  (set self.mathUtil_pBasicGeographicMap (MathUtil.getInstance))
  (if (= self.geographicMapCellPositionFactory_pBasicGeographicMap nil)
    (do
      (set self.geographicMapCellPositionFactory_pBasicGeographicMap nil)))
  (if (= self.geographicMapCellPositionFactoryInterface_pBasicGeographicMap nil)
    (do
      (set self.geographicMapCellPositionFactoryInterface_pBasicGeographicMap nil)))
  (if (= self.geographicMapCellTypeFactory_pBasicGeographicMap nil)
    (do
      (set self.geographicMapCellTypeFactory_pBasicGeographicMap nil))))
(fn BasicGeographicMap._jinit [self id name cellTypeIdToGeographicMapCellType tiledLayer foregroundBasicColor backgroundBasicColor geographicMapCellPositionFactoryInterface geographicMapCellPositionBaseFactory geographicMapCellTypeFactory]
  (java_super_init SimpleGeographicMap self id name cellTypeIdToGeographicMapCellType tiledLayer foregroundBasicColor backgroundBasicColor)
  (BasicGeographicMap._init_fields self)
  (set self.geographicMapCellPositionFactoryInterface_pBasicGeographicMap geographicMapCellPositionFactoryInterface)
  (set self.geographicMapCellPositionFactory_pBasicGeographicMap (geographicMapCellPositionBaseFactory:getInstance self))
  (set self.geographicMapCellTypeFactory_pBasicGeographicMap geographicMapCellTypeFactory)
  self)
(fn BasicGeographicMap.new [...]
  (var self (setmetatable {} BasicGeographicMap))
  (BasicGeographicMap._jinit self ...)
  self)
(fn BasicGeographicMap.getCellPosition [self direction oldGeographicMapCellPosition]
  (do
    (var jf_go_switch_N66388 false)
    (var switch_value direction)
    (if (= switch_value 0)
      (do
        (self.geographicMapCellPositionFactory_pBasicGeographicMap:getAt (- (band (+ (- (oldGeographicMapCellPosition:getColumn) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (oldGeographicMapCellPosition:getRow))) (= switch_value 1)
      (do
        (self.geographicMapCellPositionFactory_pBasicGeographicMap:getAt (- (band (+ (+ (oldGeographicMapCellPosition:getColumn) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (oldGeographicMapCellPosition:getRow))) (= switch_value 2)
      (do
        (self.geographicMapCellPositionFactory_pBasicGeographicMap:getAt (oldGeographicMapCellPosition:getColumn) (- (band (+ (- (oldGeographicMapCellPosition:getRow) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))) (= switch_value 3)
      (do
        (self.geographicMapCellPositionFactory_pBasicGeographicMap:getAt (oldGeographicMapCellPosition:getColumn) (- (band (+ (+ (oldGeographicMapCellPosition:getRow) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (do
        (error ((. (require "java.lang.Exception") "new") "Only Four Directions") 0)
        (values)))))
(do
  (java_overload BasicGeographicMap "getCellPosition" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition")))) "INT:,ClassOrInterfaceType:GeographicMapCellPosition"))
(fn BasicGeographicMap.getCellPositionNoThrow [self direction oldGeographicMapCellPosition]
  (do
    (var jf_go_switch_N66859 false)
    (var switch_value direction)
    (if (= switch_value 0)
      (do
        (if (>= (- (band (+ (- (oldGeographicMapCellPosition:getColumn) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 0)
          (do
            (self.geographicMapCellPositionFactory_pBasicGeographicMap:getAt (- (band (+ (- (oldGeographicMapCellPosition:getColumn) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (oldGeographicMapCellPosition:getRow)))
          (do
            SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (= switch_value 1)
      (do
        (if (< (- (band (+ (+ (oldGeographicMapCellPosition:getColumn) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (: (self:getAllBinaryTiledLayer) "getColumns"))
          (do
            (self.geographicMapCellPositionFactory_pBasicGeographicMap:getAt (- (band (+ (+ (oldGeographicMapCellPosition:getColumn) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (oldGeographicMapCellPosition:getRow)))
          (do
            SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (= switch_value 2)
      (do
        (if (>= (- (band (+ (- (oldGeographicMapCellPosition:getRow) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 0)
          (do
            (self.geographicMapCellPositionFactory_pBasicGeographicMap:getAt (oldGeographicMapCellPosition:getColumn) (- (band (+ (- (oldGeographicMapCellPosition:getRow) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
          (do
            SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (= switch_value 3)
      (do
        (if (< (- (band (+ (+ (oldGeographicMapCellPosition:getRow) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (: (self:getAllBinaryTiledLayer) "getRows"))
          (do
            (self.geographicMapCellPositionFactory_pBasicGeographicMap:getAt (oldGeographicMapCellPosition:getColumn) (- (band (+ (+ (oldGeographicMapCellPosition:getRow) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
          (do
            SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
      (do
        SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
(do
  (java_overload BasicGeographicMap "getCellPositionNoThrow" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition")))) "INT:,ClassOrInterfaceType:GeographicMapCellPosition"))
(fn BasicGeographicMap.isOfFourDirections [self oldGeographicMapCellPosition newGeographicMapCellPosition]
  (var jf_ret_50 false)
  (var jf_val_50 nil)
  (for [index 0 (- 4 1) &until jf_ret_50]
    (if (rawequal newGeographicMapCellPosition (self:getCellPositionNoThrow index oldGeographicMapCellPosition))
      (do
        (set jf_ret_50 true) (set jf_val_50 true))))
  (if jf_ret_50 jf_val_50
    (do
    false)))
(do
  (java_overload BasicGeographicMap "isOfFourDirections" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition")))) "ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:GeographicMapCellPosition"))
(fn BasicGeographicMap.getCellPositionAtXY [self x y]
  (var allBinaryTiledLayer (self:getAllBinaryTiledLayer))
  (var i_column (self.mathUtil_pBasicGeographicMap:abs (java_idiv x (allBinaryTiledLayer:getCellHeight))))
  (var i_row (self.mathUtil_pBasicGeographicMap:abs (java_idiv y (allBinaryTiledLayer:getCellWidth))))
  (self.geographicMapCellPositionFactory_pBasicGeographicMap:getAt i_column i_row))
(do
  (java_overload BasicGeographicMap "getCellPositionAtXY" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn BasicGeographicMap.getCellPositionAtXYNoThrow [self x y]
  (var jf_ret_57 false)
  (var jf_val_57 nil)
  (var allBinaryTiledLayer (self:getAllBinaryTiledLayer))
  (var i_column (self.mathUtil_pBasicGeographicMap:abs (java_idiv x (allBinaryTiledLayer:getCellHeight))))
  (var i_row (self.mathUtil_pBasicGeographicMap:abs (java_idiv y (allBinaryTiledLayer:getCellWidth))))
  (if (and (> (allBinaryTiledLayer:getColumns) i_column) (> (allBinaryTiledLayer:getRows) i_row))
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (self.geographicMapCellPositionFactory_pBasicGeographicMap:getAt i_column i_row))))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "Exception")
            (do
              (set try_ok true)
              (var e try_error)
              (set jf_ret_57 true) (set jf_val_57 SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
      (if jf_ret_57 jf_val_57
        (do
        (if (not try_ok)
          (do
            (error try_error 0)))
        (if (and try_ok (= try_error "__jreturn"))
          (do
            try_value)
          (values)))))
    (do
      SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
(do
  (java_overload BasicGeographicMap "getCellPositionAtXYNoThrow" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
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
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition")))) "ClassOrInterfaceType:GeographicMapCellPosition"))
(fn BasicGeographicMap.getCellPositionAtNoThrow [self x y x2 y2 geographicMapCellPositionList]
  (geographicMapCellPositionList:clear)
  (var allBinaryTiledLayer (self:getAllBinaryTiledLayer))
  (var i_columnMin (self.mathUtil_pBasicGeographicMap:abs (java_idiv x (allBinaryTiledLayer:getCellHeight))))
  (var i_rowMin (self.mathUtil_pBasicGeographicMap:abs (java_idiv y (allBinaryTiledLayer:getCellWidth))))
  (var i_columnMax (- (band (+ (+ (self.mathUtil_pBasicGeographicMap:abs (java_idiv x2 (allBinaryTiledLayer:getCellHeight))) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var i_rowMax (- (band (+ (+ (self.mathUtil_pBasicGeographicMap:abs (java_idiv y2 (allBinaryTiledLayer:getCellWidth))) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (for [columnIndex i_columnMin (- i_columnMax 1)]
    (for [rowIndex i_rowMin (- i_rowMax 1)]
      (if (and (> (allBinaryTiledLayer:getColumns) columnIndex) (> (allBinaryTiledLayer:getRows) rowIndex))
        (do
          (geographicMapCellPositionList:add (self.geographicMapCellPositionFactory_pBasicGeographicMap:getAt columnIndex rowIndex))))))
  geographicMapCellPositionList)
(do
  (java_overload BasicGeographicMap "getCellPositionAtNoThrow" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")) (or (= java_a5 nil) (java_is java_a5 "BasicArrayList")))) "INT:,INT:,INT:,INT:,ClassOrInterfaceType:BasicArrayList"))
(fn BasicGeographicMap.getCellPositionsAt [self layer currentCellPositionArray cellPositionArray]
  (var hasChanged false)
  (var size (or cellPositionArray.n (length cellPositionArray)))
  (var size2 (or (. (. cellPositionArray 1) "n") (length (. cellPositionArray 1))))
  (var xPortion (java_idiv (layer:getXP) (- size 1)))
  (var yPortion (java_idiv (layer:getYP) (- size 1)))
  (for [index 0 (- size 1)]
    (for [index2 0 (- size2 1)]
      (var x (- (band (+ (* xPortion index) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (var y (- (band (+ (* yPortion index) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (tset (. cellPositionArray (+ index 1)) (+ index2 1) (self:getCellPositionAtXY x y))
      (if (not (rawequal (. (. currentCellPositionArray (+ index 1)) (+ index2 1)) (. (. cellPositionArray (+ index 1)) (+ index2 1))))
        (do
          (set hasChanged true)))))
  hasChanged)
(do
  (java_overload BasicGeographicMap "getCellPositionsAt" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Layer"))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (and (and (and (= (type java_a3) "table") (= (getmetatable java_a3) nil)) (= java_a3.jt nil)) (or (= (. java_a3 1) nil) (= (type (. java_a3 1)) "table")))))) "ClassOrInterfaceType:Layer,ArrayType:[ArrayType:,ArrayType:[ArrayType:"))
(fn BasicGeographicMap.getCellTypeAtXY [self x y]
  (var cellPosition (self:getCellPositionAtXY x y))
  (self:getCellTypeAt cellPosition))
(do
  (java_overload BasicGeographicMap "getCellTypeAtXY" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn BasicGeographicMap.getGeographicMapCellPositionFactory [self]
  self.geographicMapCellPositionFactory_pBasicGeographicMap)
(java_overload BasicGeographicMap "getGeographicMapCellPositionFactory" 0 nil "")
(fn BasicGeographicMap.getGeographicMapCellPositionFactoryInterface [self]
  self.geographicMapCellPositionFactoryInterface_pBasicGeographicMap)
(java_overload BasicGeographicMap "getGeographicMapCellPositionFactoryInterface" 0 nil "")
(fn BasicGeographicMap.getGeographicMapCellTypeFactory [self]
  self.geographicMapCellTypeFactory_pBasicGeographicMap)
(java_overload BasicGeographicMap "getGeographicMapCellTypeFactory" 0 nil "")
(fn BasicGeographicMap.getId [self]
  ((java_super SimpleGeographicMap "getId" 0) self))
(java_overload BasicGeographicMap "getId" 0 nil "")
(fn BasicGeographicMap.getName [self]
  ((java_super SimpleGeographicMap "getName" 0) self))
(java_overload BasicGeographicMap "getName" 0 nil "")
(fn BasicGeographicMap.reset [self]
  ((java_super SimpleGeographicMap "reset" 0) self)
  (values))
(java_overload BasicGeographicMap "reset" 0 nil "")
(fn BasicGeographicMap.getAllBinaryTiledLayer [self]
  ((java_super SimpleGeographicMap "getAllBinaryTiledLayer" 0) self))
(java_overload BasicGeographicMap "getAllBinaryTiledLayer" 0 nil "")
(fn BasicGeographicMap.getCellTypeFromMapCellTypeInt [self cellTypeId]
  ((java_super SimpleGeographicMap "getCellTypeFromMapCellTypeInt" 1) self cellTypeId))
(do
  (java_overload BasicGeographicMap "getCellTypeFromMapCellTypeInt" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn BasicGeographicMap.getCellTypeAt [self cellPosition]
  ((java_super SimpleGeographicMap "getCellTypeAt" 1) self cellPosition))
(do
  (java_overload BasicGeographicMap "getCellTypeAt" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition")))) "ClassOrInterfaceType:GeographicMapCellPosition"))
(fn BasicGeographicMap.getForegroundBasicColor [self]
  ((java_super SimpleGeographicMap "getForegroundBasicColor" 0) self))
(java_overload BasicGeographicMap "getForegroundBasicColor" 0 nil "")
(fn BasicGeographicMap.getBackgroundBasicColor [self]
  ((java_super SimpleGeographicMap "getBackgroundBasicColor" 0) self))
(java_overload BasicGeographicMap "getBackgroundBasicColor" 0 nil "")
(set BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY (java_new_array nil 0))
BasicGeographicMap

