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
(var GeographicMapTopViewGameLayerBehavior1 {})
(tset package.loaded "org.allbinary.game.behavior.topview.GeographicMapTopViewGameLayerBehavior1" GeographicMapTopViewGameLayerBehavior1)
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
(var MultiGeographicMapBehavior (java_lazy "org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var GravityUtil (java_lazy "org.allbinary.game.physics.acceleration.GravityUtil"))
(var VelocityProperties (java_lazy "org.allbinary.game.physics.velocity.VelocityProperties"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
(set GeographicMapTopViewGameLayerBehavior1.__index GeographicMapTopViewGameLayerBehavior1)
(set GeographicMapTopViewGameLayerBehavior1.className "GeographicMapTopViewGameLayerBehavior1")
(set GeographicMapTopViewGameLayerBehavior1.javaClassName "org.allbinary.game.behavior.topview.GeographicMapTopViewGameLayerBehavior1")
(setmetatable GeographicMapTopViewGameLayerBehavior1 {"__index" GeographicMapTopViewLayerBehavior})
(fn GeographicMapTopViewGameLayerBehavior1._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.gravityUtil (GravityUtil.getInstance))
  (set self.geographicMapBehavior (MultiGeographicMapBehavior.new))
  (if (= self.autoStepBlocks nil)
    (do
      (set self.autoStepBlocks false)))
  (if (= self.offsetY nil)
    (do
      (set self.offsetY 0)))
  (set self.previousGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
(fn GeographicMapTopViewGameLayerBehavior1._jinit [self maxGravityActionIndex autoStepBlocks offsetY]
  (java_super_init GeographicMapTopViewLayerBehavior self maxGravityActionIndex)
  (GeographicMapTopViewGameLayerBehavior1._init_fields self)
  (set self.autoStepBlocks autoStepBlocks)
  (set self.offsetY offsetY)
  self)
(fn GeographicMapTopViewGameLayerBehavior1.new [...]
  (var self (setmetatable {} GeographicMapTopViewGameLayerBehavior1))
  (GeographicMapTopViewGameLayerBehavior1._jinit self ...)
  self)
(fn GeographicMapTopViewGameLayerBehavior1.gravity [self velocityProperties geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition]
  (if (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (self.geographicMapBehavior:getCellTypeAt geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition)
      (var hasSolidBlock (self:hasSolidBlock geographicMapInterfaceArray geographicMapCellTypeArray))
      (if (not hasSolidBlock)
        (do
          (self.gravityUtil:process velocityProperties self.gravityUtil.GAME_GRAVITY_VELOCITY)
          (velocityProperties:limitXYToForwardAndReverseMaxVelocity)
          (self:gravity))))))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior1 "gravity" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "VelocityProperties"))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (and (and (and (= (type java_a3) "table") (= (getmetatable java_a3) nil)) (= java_a3.jt nil)) (or (= (. java_a3 1) nil) (= (type (. java_a3 1)) "table"))))) (or (= java_a4 nil) (java_is java_a4 "GeographicMapCellPosition"))))))
(fn GeographicMapTopViewGameLayerBehavior1.getPosition [self geographicMapInterfaceArray layer x y]
  (var xCellPosition (+ (+ (layer:getXP) (- x)) (layer:getWidth)))
  (var yCellPosition (+ (+ (layer:getYP) (- y)) (layer:getHeight)))
  (: (. geographicMapInterfaceArray 1) "getCellPositionAtXYNoThrow" xCellPosition yCellPosition))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior1 "getPosition" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayer"))) (= (type java_a3) "number")) (= (type java_a4) "number")))))
(fn GeographicMapTopViewGameLayerBehavior1.getLeftPosition [self geographicMapInterfaceArray layer]
  (var xCellPosition (layer:getXP))
  (var yCellPosition (+ (layer:getYP) (layer:getHeight)))
  (: (. geographicMapInterfaceArray 1) "getCellPositionAtXYNoThrow" xCellPosition yCellPosition))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior1 "getLeftPosition" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayer"))))))
(fn GeographicMapTopViewGameLayerBehavior1.getRightPosition [self geographicMapInterfaceArray layer]
  (var xCellPosition (+ (layer:getXP) (layer:getWidth)))
  (var yCellPosition (+ (layer:getYP) (layer:getHeight)))
  (: (. geographicMapInterfaceArray 1) "getCellPositionAtXYNoThrow" xCellPosition yCellPosition))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior1 "getRightPosition" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayer"))))))
(fn GeographicMapTopViewGameLayerBehavior1.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y]
  (var jf_ret_34 false)
  (var jf_val_34 nil)
  (var geographicMapCellPosition (self:getPosition geographicMapInterfaceArray layer x y))
  (if (and (not (rawequal self.previousGeographicMapCellPosition geographicMapCellPosition)) (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
    (do
      (var possibleStepGeographicMapCellPosition geographicMapCellPosition)
      (var tiledLayer (: (. geographicMapInterfaceArray 1) "getAllBinaryTiledLayer"))
      (if (and (and (and (> (possibleStepGeographicMapCellPosition:getColumn) 0) (> (possibleStepGeographicMapCellPosition:getRow) 0)) (< (possibleStepGeographicMapCellPosition:getColumn) (tiledLayer:getColumns))) (< (possibleStepGeographicMapCellPosition:getRow) (tiledLayer:getRows)))
        (do
          (self.geographicMapBehavior:getCellTypeAt geographicMapInterfaceArray geographicMapCellTypeArray possibleStepGeographicMapCellPosition)
          (var hasSolidBlock (self:hasSolidBlock geographicMapInterfaceArray geographicMapCellTypeArray))
          (if hasSolidBlock
            (do
              (: (velocityProperties:getVelocityXBasicDecimalP) "setint" 0)
              (set self.previousGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
              (set jf_ret_34 true) (set jf_val_34 SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
              (set self.previousGeographicMapCellPosition possibleStepGeographicMapCellPosition)
              (set jf_ret_34 true) (set jf_val_34 possibleStepGeographicMapCellPosition)))))))
  (if jf_ret_34 jf_val_34
    (do
    (set self.previousGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior1 "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation" 6 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6]
      (and (and (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "VelocityProperties"))) (or (= java_a4 nil) (java_is java_a4 "AllBinaryLayer"))) (= (type java_a5) "number")) (= (type java_a6) "number")))))
(fn GeographicMapTopViewGameLayerBehavior1.moveAndLand [self geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer x y]
  (if (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (var topViewCharacterInterface layer)
      (topViewCharacterInterface:terrainMove geographicMapInterfaceArray geographicMapCellTypeArray x y))))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior1 "moveAndLand" 7 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6 java_a7]
      (and (and (and (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "GeographicMapCellPosition"))) (or (= java_a4 nil) (java_is java_a4 "VelocityProperties"))) (or (= java_a5 nil) (java_is java_a5 "AllBinaryLayer"))) (= (type java_a6) "number")) (= (type java_a7) "number")))))
(fn GeographicMapTopViewGameLayerBehavior1.move [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y]
  (var geographicMapCellPosition (self:getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y))
  (self:moveAndLand geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer x y)
  (if (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (do
      false)
    (do
      true)))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior1 "move" 6 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6]
      (and (and (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "VelocityProperties"))) (or (= java_a4 nil) (java_is java_a4 "AllBinaryLayer"))) (= (type java_a5) "number")) (= (type java_a6) "number")))))
(fn GeographicMapTopViewGameLayerBehavior1.left [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer]
  (var geographicMapCellPosition (self:getLeftPosition geographicMapInterfaceArray layer))
  (if (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (var possibleStepGeographicMapCellPosition (: (: (. geographicMapInterfaceArray 1) "getGeographicMapCellPositionFactory") "getAt" (geographicMapCellPosition:getColumn) (- (geographicMapCellPosition:getRow) 1)))
      (self.geographicMapBehavior:getCellTypeAt geographicMapInterfaceArray geographicMapCellTypeArray possibleStepGeographicMapCellPosition)
      (var hasSolidBlock (self:hasSolidBlock geographicMapInterfaceArray geographicMapCellTypeArray))
      (if hasSolidBlock
        (do
          (if self.autoStepBlocks
            (do
              (var topViewCharacterInterface layer)
              (topViewCharacterInterface:leftp))
            (do
              (: (velocityProperties:getVelocityXBasicDecimalP) "setint" 0))))
        (do
          (var topViewCharacterInterface layer)
          (topViewCharacterInterface:leftp))))))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior1 "left" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "VelocityProperties"))) (or (= java_a4 nil) (java_is java_a4 "AllBinaryLayer"))))))
(fn GeographicMapTopViewGameLayerBehavior1.right [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer]
  (var geographicMapCellPosition (self:getRightPosition geographicMapInterfaceArray layer))
  (if (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (var possibleStepGeographicMapCellPosition (: (: (. geographicMapInterfaceArray 1) "getGeographicMapCellPositionFactory") "getAt" (geographicMapCellPosition:getColumn) (- (geographicMapCellPosition:getRow) 1)))
      (self.geographicMapBehavior:getCellTypeAt geographicMapInterfaceArray geographicMapCellTypeArray possibleStepGeographicMapCellPosition)
      (var hasSolidBlock (self:hasSolidBlock geographicMapInterfaceArray geographicMapCellTypeArray))
      (if hasSolidBlock
        (do
          (if self.autoStepBlocks
            (do
              (var topViewCharacterInterface layer)
              (topViewCharacterInterface:rightp))
            (do
              (: (velocityProperties:getVelocityXBasicDecimalP) "setint" 0))))
        (do
          (var topViewCharacterInterface layer)
          (topViewCharacterInterface:rightp))))))
(do
  (java_overload GeographicMapTopViewGameLayerBehavior1 "right" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "VelocityProperties"))) (or (= java_a4 nil) (java_is java_a4 "AllBinaryLayer"))))))
GeographicMapTopViewGameLayerBehavior1

