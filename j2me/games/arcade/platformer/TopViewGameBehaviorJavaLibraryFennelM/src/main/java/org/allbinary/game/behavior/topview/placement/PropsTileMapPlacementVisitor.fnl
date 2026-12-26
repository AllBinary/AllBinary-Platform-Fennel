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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PropsTileMapPlacementVisitor {})
(tset package.loaded "org.allbinary.game.behavior.topview.placement.PropsTileMapPlacementVisitor" PropsTileMapPlacementVisitor)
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
(set PropsTileMapPlacementVisitor.__index PropsTileMapPlacementVisitor)
(set PropsTileMapPlacementVisitor.className "PropsTileMapPlacementVisitor")
(set PropsTileMapPlacementVisitor.javaClassName "org.allbinary.game.behavior.topview.placement.PropsTileMapPlacementVisitor")
(setmetatable PropsTileMapPlacementVisitor {"__index" TileMapPlacementVisitor})
(fn PropsTileMapPlacementVisitor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.randomFactory_pPropsTileMapPlacementVisitor (MyRandomFactory.getInstance)))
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
      (if (rawequal (java_fmod index 7) 0)
        (do
          (if (rawequal (. (. mapArray (+ index 1)) (+ index2 1)) 19)
            (do
              (var randomInt (self.randomFactory_pPropsTileMapPlacementVisitor:getAbsoluteNextIntAllowZero 3))
              (if (rawequal randomInt 0)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 1)) (rawequal randomInt 1)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 81)) (rawequal randomInt 2)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 97)))) (rawequal (. (. mapArray (+ index 1)) (+ index2 1)) 17)
            (do
              (var randomInt (self.randomFactory_pPropsTileMapPlacementVisitor:getAbsoluteNextIntAllowZero 3))
              (if (rawequal randomInt 0)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 17)) (rawequal randomInt 1)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 81)) (rawequal randomInt 2)
                (do
                  (tset (. mapData (+ index 1)) (+ index2 1) 97)))))))
      (if (rawequal (java_fmod index2 7) 0)
        (do
          (if (rawequal (. (. mapArray (+ index 1)) (+ index2 1)) 34)
            (do
              (var randomInt (self.randomFactory_pPropsTileMapPlacementVisitor:getAbsoluteNextIntAllowZero 4))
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
      (and (and true (or (= java_a1 nil) (java_is java_a1 "TiledMap"))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table")))))) "ClassOrInterfaceType:TiledMap,ArrayType:[ArrayType:"))
(fn PropsTileMapPlacementVisitor.visit2 [self mapArray mapData index index2]
  (var jf_ret_36 false)
  (var jf_val_36 nil)
  (var commonStrings (CommonStrings.getInstance))
  (var countX 0)
  (var countY 0)
  (var index3 (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (for [index4 (- (band (+ (- index2 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (+ 0 1) (- 1) &until jf_ret_36]
    (set index3 (- (band (+ (- index3 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (if (or (< index3 0) (< index4 0))
      (do
        (set jf_ret_36 true)))
    (when (not jf_ret_36)
      (if (or (not (rawequal (. (. mapArray (+ index3 1)) (+ index4 1)) 14)) (not (rawequal (. (. mapData (+ index3 1)) (+ index4 1)) 0)))
        (do
          (if (and (> countX 10) (> countY 10))
            (do
              (for [index5 (- (band (+ (+ index3 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1) &until jf_ret_36]
                (for [index6 (+ index4 1) (- (- (band (+ (- index2 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1) &until jf_ret_36]
                  (if (or (not (rawequal (. (. mapArray (+ index5 1)) (+ index6 1)) 14)) (not (rawequal (. (. mapData (+ index5 1)) (+ index6 1)) 0)))
                    (do
                      (set jf_ret_36 true)))))
              (when (not jf_ret_36)
                (var x (- (band (+ (- index (pick-values 1 (java_idiv countX 2))) 0x80000000) 0xFFFFFFFF) 0x80000000))
                (var y (- (band (+ (- index2 (pick-values 1 (java_idiv countY 2))) 0x80000000) 0xFFFFFFFF) 0x80000000))
                (if (and (and (and (>= x 0) (>= y 0)) (< x (or mapData.n (length mapData)))) (< y (or (. (. mapData 1) "n") (length (. mapData 1)))))
                  nil))))
          (when (not jf_ret_36)
            (set jf_ret_36 true))))
      (when (not jf_ret_36)
        (set countY (- (band (+ (+ countY 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (set countX (- (band (+ (+ countX 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
  (if jf_ret_36 jf_val_36))
(do
  (java_overload PropsTileMapPlacementVisitor "visit2" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table"))))) (= (type java_a3) "number")) (= (type java_a4) "number"))) "ArrayType:[ArrayType:,ArrayType:[ArrayType:,INT:,INT:"))
PropsTileMapPlacementVisitor

