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
(var GeographicMapTopViewLayerBehavior {})
(tset package.loaded "org.allbinary.game.behavior.topview.GeographicMapTopViewLayerBehavior" GeographicMapTopViewLayerBehavior)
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
(var VelocityProperties (java_lazy "org.allbinary.game.physics.velocity.VelocityProperties"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var SimpleGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"))
(var BasicTopViewGeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var TopViewGameLayerBehavior (require "org.allbinary.game.behavior.topview.TopViewGameLayerBehavior"))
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
(set GeographicMapTopViewLayerBehavior.__index GeographicMapTopViewLayerBehavior)
(set GeographicMapTopViewLayerBehavior.className "GeographicMapTopViewLayerBehavior")
(set GeographicMapTopViewLayerBehavior.javaClassName "org.allbinary.game.behavior.topview.GeographicMapTopViewLayerBehavior")
(setmetatable GeographicMapTopViewLayerBehavior {"__index" TopViewGameLayerBehavior})
(fn GeographicMapTopViewLayerBehavior._jinit [self maxGravityActionIndex]
  (java_super_init TopViewGameLayerBehavior self maxGravityActionIndex)
  self)
(fn GeographicMapTopViewLayerBehavior.new [...]
  (var self (setmetatable {} GeographicMapTopViewLayerBehavior))
  (GeographicMapTopViewLayerBehavior._jinit self ...)
  self)
(fn GeographicMapTopViewLayerBehavior.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y]
  SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
(do
  (java_overload GeographicMapTopViewLayerBehavior "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation" 6 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6]
      (and (and (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "VelocityProperties"))) (or (= java_a4 nil) (java_is java_a4 "AllBinaryLayer"))) (= (type java_a5) "number")) (= (type java_a6) "number")))))
(fn GeographicMapTopViewLayerBehavior.getGeographicMapCellPositionIfNotSolidBlockOrOffMap [self geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer]
  SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
(do
  (java_overload GeographicMapTopViewLayerBehavior "getGeographicMapCellPositionIfNotSolidBlockOrOffMap" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "GeographicMapCellPosition"))) (or (= java_a4 nil) (java_is java_a4 "VelocityProperties"))) (or (= java_a5 nil) (java_is java_a5 "AllBinaryLayer"))))))
(fn GeographicMapTopViewLayerBehavior.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap [self geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPositionList velocityProperties layer]
  SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
(do
  (java_overload GeographicMapTopViewLayerBehavior "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "BasicArrayList"))) (or (= java_a4 nil) (java_is java_a4 "VelocityProperties"))) (or (= java_a5 nil) (java_is java_a5 "AllBinaryLayer"))))))
(fn GeographicMapTopViewLayerBehavior.gravity [self velocityProperties geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition] nil)
(do
  (java_overload GeographicMapTopViewLayerBehavior "gravity" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "VelocityProperties"))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (and (and (and (= (type java_a3) "table") (= (getmetatable java_a3) nil)) (= java_a3.jt nil)) (or (= (. java_a3 1) nil) (= (type (. java_a3 1)) "table"))))) (or (= java_a4 nil) (java_is java_a4 "GeographicMapCellPosition"))))))
(fn GeographicMapTopViewLayerBehavior.left [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer] nil)
(do
  (java_overload GeographicMapTopViewLayerBehavior "left" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "VelocityProperties"))) (or (= java_a4 nil) (java_is java_a4 "AllBinaryLayer"))))))
(fn GeographicMapTopViewLayerBehavior.move [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y]
  false)
(do
  (java_overload GeographicMapTopViewLayerBehavior "move" 6 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6]
      (and (and (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "VelocityProperties"))) (or (= java_a4 nil) (java_is java_a4 "AllBinaryLayer"))) (= (type java_a5) "number")) (= (type java_a6) "number")))))
(fn GeographicMapTopViewLayerBehavior.moveAndLand [self geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer x y] nil)
(do
  (java_overload GeographicMapTopViewLayerBehavior "moveAndLand" 7 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6 java_a7]
      (and (and (and (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "GeographicMapCellPosition"))) (or (= java_a4 nil) (java_is java_a4 "VelocityProperties"))) (or (= java_a5 nil) (java_is java_a5 "AllBinaryLayer"))) (= (type java_a6) "number")) (= (type java_a7) "number")))))
(fn GeographicMapTopViewLayerBehavior.right [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer] nil)
(do
  (java_overload GeographicMapTopViewLayerBehavior "right" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (or (= java_a3 nil) (java_is java_a3 "VelocityProperties"))) (or (= java_a4 nil) (java_is java_a4 "AllBinaryLayer"))))))
(fn GeographicMapTopViewLayerBehavior.hasSolidBlock [self geographicMapInterfaceArray geographicMapCellTypeArray]
  (var jf_ret_45 false)
  (var jf_val_45 nil)
  (var size (or geographicMapInterfaceArray.n (length geographicMapInterfaceArray)))
  (var basicTopViewGeographicMapCellTypeFactory nil)
  (for [index 0 (- size 1) &until jf_ret_45]
    (set basicTopViewGeographicMapCellTypeFactory (: (. geographicMapInterfaceArray (+ index 1)) "getGeographicMapCellTypeFactory"))
    (if (basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE:isType (. geographicMapCellTypeArray (+ index 1)))
      (do
        (set jf_ret_45 true) (set jf_val_45 true))))
  (if jf_ret_45 jf_val_45
    (do
    false)))
(do
  (java_overload GeographicMapTopViewLayerBehavior "hasSolidBlock" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))))))
(fn GeographicMapTopViewLayerBehavior.isOffMap [self geographicMapInterfaceArray geographicMapCellTypeArray]
  (var jf_ret_49 false)
  (var jf_val_49 nil)
  (var size (or geographicMapInterfaceArray.n (length geographicMapInterfaceArray)))
  (var basicTopViewGeographicMapCellTypeFactory nil)
  (for [index 0 (- size 1) &until jf_ret_49]
    (set basicTopViewGeographicMapCellTypeFactory (: (. geographicMapInterfaceArray (+ index 1)) "getGeographicMapCellTypeFactory"))
    (if (basicTopViewGeographicMapCellTypeFactory.OFF_MAP_CELL_TYPE:isType (. geographicMapCellTypeArray (+ index 1)))
      (do
        (set jf_ret_49 true) (set jf_val_49 true))))
  (if jf_ret_49 jf_val_49
    (do
    false)))
(do
  (java_overload GeographicMapTopViewLayerBehavior "isOffMap" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))))))
GeographicMapTopViewLayerBehavior

