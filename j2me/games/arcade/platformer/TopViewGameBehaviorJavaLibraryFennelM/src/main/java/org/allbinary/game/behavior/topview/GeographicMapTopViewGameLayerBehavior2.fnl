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
(var GeographicMapTopViewGameLayerBehavior2 {})
(tset package.loaded "org.allbinary.game.behavior.topview.GeographicMapTopViewGameLayerBehavior2" GeographicMapTopViewGameLayerBehavior2)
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
(var MultiGeographicMapBehavior (java_lazy "org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var GravityUtil (java_lazy "org.allbinary.game.physics.acceleration.GravityUtil"))
(var VelocityProperties (java_lazy "org.allbinary.game.physics.velocity.VelocityProperties"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var SimpleGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"))
(var GeographicMapTopViewLayerBehavior (require "org.allbinary.game.behavior.topview.GeographicMapTopViewLayerBehavior"))
(var TopViewCharacterInterface (java_lazy "org.allbinary.game.behavior.topview.TopViewCharacterInterface"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
        (var jf_ret_15 false)
        (var jf_val_15 nil)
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
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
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
(set GeographicMapTopViewGameLayerBehavior2.__index GeographicMapTopViewGameLayerBehavior2)
(set GeographicMapTopViewGameLayerBehavior2.className "GeographicMapTopViewGameLayerBehavior2")
(set GeographicMapTopViewGameLayerBehavior2.javaClassName "org.allbinary.game.behavior.topview.GeographicMapTopViewGameLayerBehavior2")
(setmetatable GeographicMapTopViewGameLayerBehavior2 {"__index" GeographicMapTopViewLayerBehavior})
(fn GeographicMapTopViewGameLayerBehavior2._init_fields [self]
  (set self.gravityUtil_pGeographicMapTopViewGameLayerBehavior2 (GravityUtil.getInstance))
  (set self.geographicMapBehavior_pGeographicMapTopViewGameLayerBehavior2 (MultiGeographicMapBehavior.new))
  (if (= self.autoStepBlocks_pGeographicMapTopViewGameLayerBehavior2 nil)
    (do
      (set self.autoStepBlocks_pGeographicMapTopViewGameLayerBehavior2 false)))
  (if (= self.offsetY_pGeographicMapTopViewGameLayerBehavior2 nil)
    (do
      (set self.offsetY_pGeographicMapTopViewGameLayerBehavior2 0)))
  (set self.previousGeographicMapCellPosition_pGeographicMapTopViewGameLayerBehavior2 SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
(fn GeographicMapTopViewGameLayerBehavior2._jinit [self maxGravityActionIndex autoStepBlocks offsetY]
  (java_super_init GeographicMapTopViewLayerBehavior self maxGravityActionIndex)
  (GeographicMapTopViewGameLayerBehavior2._init_fields self)
  (set self.autoStepBlocks_pGeographicMapTopViewGameLayerBehavior2 autoStepBlocks)
  (set self.offsetY_pGeographicMapTopViewGameLayerBehavior2 offsetY)
  self)
(fn GeographicMapTopViewGameLayerBehavior2.new [...]
  (var self (setmetatable {} GeographicMapTopViewGameLayerBehavior2))
  (GeographicMapTopViewGameLayerBehavior2._jinit self ...)
  self)
(fn GeographicMapTopViewGameLayerBehavior2.gravity [self velocityProperties geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition]
  (if (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (self.geographicMapBehavior_pGeographicMapTopViewGameLayerBehavior2:getCellTypeAt geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition)
      (var hasSolidBlock (self:hasSolidBlock geographicMapInterfaceArray geographicMapCellTypeArray))
      (if (not hasSolidBlock)
        (do
          (self.gravityUtil_pGeographicMapTopViewGameLayerBehavior2:process velocityProperties self.gravityUtil_pGeographicMapTopViewGameLayerBehavior2.GAME_GRAVITY_VELOCITY)
          (velocityProperties:limitXYToForwardAndReverseMaxVelocity)
          (self:gravity))))))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior2 "gravity" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "VelocityProperties"))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (and (and (and (= (type java_a3) "table") (= (getmetatable java_a3) nil)) (= java_a3.jt nil)) (or (= (. java_a3 1) nil) (= (type (. java_a3 1)) "table"))))) (or (= java_a4 nil) (java_is java_a4 "GeographicMapCellPosition")))) "ClassOrInterfaceType:VelocityProperties,ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,ClassOrInterfaceType:GeographicMapCellPosition"))
(fn GeographicMapTopViewGameLayerBehavior2.getPositionTopLeft [self geographicMapInterfaceArray layer x y]
  (var xCellPosition (- (band (+ (+ (layer:getXP) (- x)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var yCellPosition (- (band (+ (+ (layer:getYP) (- y)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (: (. geographicMapInterfaceArray 1) "getCellPositionAtXYNoThrow" xCellPosition yCellPosition))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior2 "getPositionTopLeft" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayer"))) (= (type java_a3) "number")) (= (type java_a4) "number"))) "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ClassOrInterfaceType:AllBinaryLayer,INT:,INT:"))
(fn GeographicMapTopViewGameLayerBehavior2.getPositionTopRight [self geographicMapInterfaceArray layer x y]
  (var xCellPosition (- (band (+ (+ (+ (layer:getXP) (- x)) (layer:getWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var yCellPosition (- (band (+ (+ (layer:getYP) (- y)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (: (. geographicMapInterfaceArray 1) "getCellPositionAtXYNoThrow" xCellPosition yCellPosition))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior2 "getPositionTopRight" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayer"))) (= (type java_a3) "number")) (= (type java_a4) "number"))) "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ClassOrInterfaceType:AllBinaryLayer,INT:,INT:"))
(fn GeographicMapTopViewGameLayerBehavior2.getPositionBottomLeft [self geographicMapInterfaceArray layer x y]
  (var xCellPosition (- (band (+ (+ (layer:getXP) (- x)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var yCellPosition (- (band (+ (+ (+ (layer:getYP) (- y)) (layer:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (: (. geographicMapInterfaceArray 1) "getCellPositionAtXYNoThrow" xCellPosition yCellPosition))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior2 "getPositionBottomLeft" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayer"))) (= (type java_a3) "number")) (= (type java_a4) "number"))) "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ClassOrInterfaceType:AllBinaryLayer,INT:,INT:"))
(fn GeographicMapTopViewGameLayerBehavior2.getPositionBottomRight [self geographicMapInterfaceArray layer x y]
  (var xCellPosition (- (band (+ (+ (+ (layer:getXP) (- x)) (layer:getWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var yCellPosition (- (band (+ (+ (+ (layer:getYP) (- y)) (layer:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (: (. geographicMapInterfaceArray 1) "getCellPositionAtXYNoThrow" xCellPosition yCellPosition))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior2 "getPositionBottomRight" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayer"))) (= (type java_a3) "number")) (= (type java_a4) "number"))) "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ClassOrInterfaceType:AllBinaryLayer,INT:,INT:"))
(fn GeographicMapTopViewGameLayerBehavior2.getLeftPosition [self geographicMapInterfaceArray layer]
  (var xCellPosition (layer:getXP))
  (var yCellPosition (- (band (+ (+ (layer:getYP) (layer:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (: (. geographicMapInterfaceArray 1) "getCellPositionAtXYNoThrow" xCellPosition yCellPosition))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior2 "getLeftPosition" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayer")))) "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ClassOrInterfaceType:AllBinaryLayer"))
(fn GeographicMapTopViewGameLayerBehavior2.getRightPosition [self geographicMapInterfaceArray layer]
  (var xCellPosition (- (band (+ (+ (layer:getXP) (layer:getWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var yCellPosition (- (band (+ (+ (layer:getYP) (layer:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (: (. geographicMapInterfaceArray 1) "getCellPositionAtXYNoThrow" xCellPosition yCellPosition))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior2 "getRightPosition" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayer")))) "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ClassOrInterfaceType:AllBinaryLayer"))
(fn GeographicMapTopViewGameLayerBehavior2.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y]
  (var geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (var topLeftGeographicMapCellPosition (self:getPositionTopLeft geographicMapInterfaceArray layer x y))
  (set geographicMapCellPosition (self:getGeographicMapCellPositionIfNotSolidBlockOrOffMap geographicMapInterfaceArray geographicMapCellTypeArray topLeftGeographicMapCellPosition velocityProperties layer))
  (if (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (do
      SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (do
      (var topRightGeographicMapCellPosition (self:getPositionTopRight geographicMapInterfaceArray layer x y))
      (set geographicMapCellPosition (self:getGeographicMapCellPositionIfNotSolidBlockOrOffMap geographicMapInterfaceArray geographicMapCellTypeArray topRightGeographicMapCellPosition velocityProperties layer))
      (if (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        (do
          SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        (do
          (var bottomLeftGeographicMapCellPosition (self:getPositionBottomLeft geographicMapInterfaceArray layer x y))
          (set geographicMapCellPosition (self:getGeographicMapCellPositionIfNotSolidBlockOrOffMap geographicMapInterfaceArray geographicMapCellTypeArray bottomLeftGeographicMapCellPosition velocityProperties layer))
          (if (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
            (do
              SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
            (do
              (var bottomRightGeographicMapCellPosition (self:getPositionBottomRight geographicMapInterfaceArray layer x y))
              (set geographicMapCellPosition (self:getGeographicMapCellPositionIfNotSolidBlockOrOffMap geographicMapInterfaceArray geographicMapCellTypeArray bottomRightGeographicMapCellPosition velocityProperties layer))
              (if (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
                nil)
              geographicMapCellPosition)))))))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior2 "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation" 6 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6]
      (and (and (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "VelocityProperties"))) (or (= java_a4 nil) (java_is java_a4 "AllBinaryLayer"))) (= (type java_a5) "number")) (= (type java_a6) "number"))) "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,ClassOrInterfaceType:VelocityProperties,ClassOrInterfaceType:AllBinaryLayer,INT:,INT:"))
(fn GeographicMapTopViewGameLayerBehavior2.getGeographicMapCellPositionIfNotSolidBlockOrOffMap [self geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer]
  (var jf_ret_55 false)
  (var jf_val_55 nil)
  (if (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (var possibleStepGeographicMapCellPosition geographicMapCellPosition)
      (var tiledLayer (: (. geographicMapInterfaceArray 1) "getAllBinaryTiledLayer"))
      (if (and (and (and (> (possibleStepGeographicMapCellPosition:getColumn) 0) (> (possibleStepGeographicMapCellPosition:getRow) 0)) (< (possibleStepGeographicMapCellPosition:getColumn) (tiledLayer:getColumns))) (< (possibleStepGeographicMapCellPosition:getRow) (tiledLayer:getRows)))
        (do
          (self.geographicMapBehavior_pGeographicMapTopViewGameLayerBehavior2:getCellTypeAt geographicMapInterfaceArray geographicMapCellTypeArray possibleStepGeographicMapCellPosition)
          (var hasSolidBlock (self:hasSolidBlock geographicMapInterfaceArray geographicMapCellTypeArray))
          (var hasOffMap (self:isOffMap geographicMapInterfaceArray geographicMapCellTypeArray))
          (if (or hasSolidBlock hasOffMap)
            (do
              (set self.previousGeographicMapCellPosition_pGeographicMapTopViewGameLayerBehavior2 SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
              (set jf_ret_55 true) (set jf_val_55 SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
              (set self.previousGeographicMapCellPosition_pGeographicMapTopViewGameLayerBehavior2 possibleStepGeographicMapCellPosition)
              (set jf_ret_55 true) (set jf_val_55 possibleStepGeographicMapCellPosition)))))))
  (if jf_ret_55 jf_val_55
    (do
    (set self.previousGeographicMapCellPosition_pGeographicMapTopViewGameLayerBehavior2 SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior2 "getGeographicMapCellPositionIfNotSolidBlockOrOffMap" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "GeographicMapCellPosition"))) (or (= java_a4 nil) (java_is java_a4 "VelocityProperties"))) (or (= java_a5 nil) (java_is java_a5 "AllBinaryLayer")))) "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:VelocityProperties,ClassOrInterfaceType:AllBinaryLayer"))
(fn GeographicMapTopViewGameLayerBehavior2.moveAndLand [self geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer x y]
  (if (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (var topViewCharacterInterface layer)
      (topViewCharacterInterface:terrainMove geographicMapInterfaceArray geographicMapCellTypeArray x y))))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior2 "moveAndLand" 7 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6 java_a7]
      (and (and (and (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "GeographicMapCellPosition"))) (or (= java_a4 nil) (java_is java_a4 "VelocityProperties"))) (or (= java_a5 nil) (java_is java_a5 "AllBinaryLayer"))) (= (type java_a6) "number")) (= (type java_a7) "number"))) "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:VelocityProperties,ClassOrInterfaceType:AllBinaryLayer,INT:,INT:"))
(fn GeographicMapTopViewGameLayerBehavior2.move [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y]
  (var geographicMapCellPosition (self:getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y))
  (self:moveAndLand geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer x y)
  (if (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (do
      false)
    (do
      true)))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior2 "move" 6 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6]
      (and (and (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "VelocityProperties"))) (or (= java_a4 nil) (java_is java_a4 "AllBinaryLayer"))) (= (type java_a5) "number")) (= (type java_a6) "number"))) "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,ClassOrInterfaceType:VelocityProperties,ClassOrInterfaceType:AllBinaryLayer,INT:,INT:"))
(fn GeographicMapTopViewGameLayerBehavior2.left [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer]
  (var geographicMapCellPosition (self:getLeftPosition geographicMapInterfaceArray layer))
  (if (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (var possibleStepGeographicMapCellPosition (: (: (. geographicMapInterfaceArray 1) "getGeographicMapCellPositionFactory") "getAt" (geographicMapCellPosition:getColumn) (- (band (+ (- (geographicMapCellPosition:getRow) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (self.geographicMapBehavior_pGeographicMapTopViewGameLayerBehavior2:getCellTypeAt geographicMapInterfaceArray geographicMapCellTypeArray possibleStepGeographicMapCellPosition)
      (var hasSolidBlock (self:hasSolidBlock geographicMapInterfaceArray geographicMapCellTypeArray))
      (if hasSolidBlock
        (do
          (if self.autoStepBlocks_pGeographicMapTopViewGameLayerBehavior2
            (do
              (var topViewCharacterInterface layer)
              (topViewCharacterInterface:leftp))
            (do
              (: (velocityProperties:getVelocityXBasicDecimalP) "setint" 0))))
        (do
          (var topViewCharacterInterface layer)
          (topViewCharacterInterface:leftp))))))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior2 "left" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "VelocityProperties"))) (or (= java_a4 nil) (java_is java_a4 "AllBinaryLayer")))) "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,ClassOrInterfaceType:VelocityProperties,ClassOrInterfaceType:AllBinaryLayer"))
(fn GeographicMapTopViewGameLayerBehavior2.right [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer]
  (var geographicMapCellPosition (self:getRightPosition geographicMapInterfaceArray layer))
  (if (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (var possibleStepGeographicMapCellPosition (: (: (. geographicMapInterfaceArray 1) "getGeographicMapCellPositionFactory") "getAt" (geographicMapCellPosition:getColumn) (- (band (+ (- (geographicMapCellPosition:getRow) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (self.geographicMapBehavior_pGeographicMapTopViewGameLayerBehavior2:getCellTypeAt geographicMapInterfaceArray geographicMapCellTypeArray possibleStepGeographicMapCellPosition)
      (var hasSolidBlock (self:hasSolidBlock geographicMapInterfaceArray geographicMapCellTypeArray))
      (if hasSolidBlock
        (do
          (if self.autoStepBlocks_pGeographicMapTopViewGameLayerBehavior2
            (do
              (var topViewCharacterInterface layer)
              (topViewCharacterInterface:rightp))
            (do
              (: (velocityProperties:getVelocityXBasicDecimalP) "setint" 0))))
        (do
          (var topViewCharacterInterface layer)
          (topViewCharacterInterface:rightp))))))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior2 "right" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "VelocityProperties"))) (or (= java_a4 nil) (java_is java_a4 "AllBinaryLayer")))) "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,ClassOrInterfaceType:VelocityProperties,ClassOrInterfaceType:AllBinaryLayer"))
GeographicMapTopViewGameLayerBehavior2

