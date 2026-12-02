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
(var PropsTileMapPlacementVisitor {})
(tset package.loaded "org.allbinary.game.behavior.topview.placement.PropsTileMapPlacementVisitor" PropsTileMapPlacementVisitor)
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
(var MyRandomFactory (java_lazy "org.allbinary.game.rand.MyRandomFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var TileLayer (java_lazy "org.mapeditor.core.TileLayer"))
(var TiledMap (java_lazy "org.mapeditor.core.TiledMap"))
(var TileMapPlacementVisitor (require "org.allbinary.game.behavior.topview.placement.TileMapPlacementVisitor"))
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
(set PropsTileMapPlacementVisitor.__index PropsTileMapPlacementVisitor)
(set PropsTileMapPlacementVisitor.className "PropsTileMapPlacementVisitor")
(set PropsTileMapPlacementVisitor.javaClassName "org.allbinary.game.behavior.topview.placement.PropsTileMapPlacementVisitor")
(setmetatable PropsTileMapPlacementVisitor {"__index" TileMapPlacementVisitor})
(fn PropsTileMapPlacementVisitor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.randomFactory (MyRandomFactory.getInstance)))
(fn PropsTileMapPlacementVisitor._jinit [self]
  (java_super_init TileMapPlacementVisitor self)
  (PropsTileMapPlacementVisitor._init_fields self)
  self)
(fn PropsTileMapPlacementVisitor.new []
  (PropsTileMapPlacementVisitor._jinit (setmetatable {} PropsTileMapPlacementVisitor)))
(fn PropsTileMapPlacementVisitor.visit [self lastMap mapData]
  (var layerIndex 0)
  (var tileLayer (pick-values 1 (lastMap:getLayer layerIndex)))
  (var mapArray (tileLayer:getMapArray))
  (var size (or mapData.n (length mapData)))
  (var size2 (or (. (. mapData 1) "n") (length (. mapData 1))))
  (for [index 0 (- size 1)]
    (for [index2 0 (- size2 1)]
      (if (rawequal (. (. mapArray (+ index 1)) (+ index2 1)) 14)
        nil
        (do
          (self:visit2 mapArray mapData index index2)))
      (if (rawequal (math.fmod index 7) 0)
        (do
          (if (rawequal (. (. mapArray (+ index 1)) (+ index2 1)) 19)
            (do
              (var randomInt (self.randomFactory:getAbsoluteNextIntAllowZero 3))
              (if (rawequal randomInt 0)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 1)) (rawequal randomInt 1)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 81)) (rawequal randomInt 2)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 97)))) (rawequal (. (. mapArray (+ index 1)) (+ index2 1)) 17)
            (do
              (var randomInt (self.randomFactory:getAbsoluteNextIntAllowZero 3))
              (if (rawequal randomInt 0)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 17)) (rawequal randomInt 1)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 81)) (rawequal randomInt 2)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 97)))))))
      (if (rawequal (math.fmod index2 7) 0)
        (do
          (if (rawequal (. (. mapArray (+ index 1)) (+ index2 1)) 34)
            (do
              (var randomInt (self.randomFactory:getAbsoluteNextIntAllowZero 4))
              (if (rawequal randomInt 0)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 33)) (rawequal randomInt 1)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 65)) (rawequal randomInt 2)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 81)) (rawequal randomInt 3)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 97))))))))))
(do
  (java_overload PropsTileMapPlacementVisitor "visit" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "TiledMap"))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))))))
(fn PropsTileMapPlacementVisitor.visit2 [self mapArray mapData index index2]
  (var jf_ret_27 false)
  (var jf_val_27 nil)
  (var commonStrings (CommonStrings.getInstance))
  (var countX 0)
  (var countY 0)
  (var index3 (- index 1))
  (for [index4 (- index2 1) (+ 0 1) (- 1) &until jf_ret_27]
    (set index3 (- index3 1))
    (if (or (< index3 0) (< index4 0))
      (do
        (set jf_ret_27 true)))
    (when (not jf_ret_27)
      (if (or (not (rawequal (. (. mapArray (+ index3 1)) (+ index4 1)) 14)) (not (rawequal (. (. mapData (+ index3 1)) (+ index4 1)) 0)))
        (do
          (if (and (> countX 10) (> countY 10))
            (do
              (for [index5 (+ index3 1) (- (- index 1) 1) &until jf_ret_27]
                (for [index6 (+ index4 1) (- (- index2 1) 1) &until jf_ret_27]
                  (if (or (not (rawequal (. (. mapArray (+ index5 1)) (+ index6 1)) 14)) (not (rawequal (. (. mapData (+ index5 1)) (+ index6 1)) 0)))
                    (do
                      (set jf_ret_27 true)))))
              (when (not jf_ret_27)
                (var x (- index (pick-values 1 (java_idiv countX 2))))
                (var y (- index2 (pick-values 1 (java_idiv countY 2))))
                (if (and (and (and (>= x 0) (>= y 0)) (< x (or mapData.n (length mapData)))) (< y (or (. (. mapData 1) "n") (length (. mapData 1)))))
                  nil))))
          (when (not jf_ret_27)
            (set jf_ret_27 true))))
      (when (not jf_ret_27)
        (set countY (+ countY 1))
        (set countX (+ countX 1)))))
  (if jf_ret_27 jf_val_27))
(do
  (java_overload PropsTileMapPlacementVisitor "visit2" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (= (type java_a3) "number")) (= (type java_a4) "number")))))
PropsTileMapPlacementVisitor

