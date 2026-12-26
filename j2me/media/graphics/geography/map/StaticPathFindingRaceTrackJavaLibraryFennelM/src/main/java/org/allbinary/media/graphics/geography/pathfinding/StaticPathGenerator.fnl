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
;; package org.allbinary.media.graphics.geography.pathfinding
(var StaticPathGenerator {})
(tset package.loaded "org.allbinary.media.graphics.geography.pathfinding.StaticPathGenerator" StaticPathGenerator)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var CellPosition (java_lazy "org.allbinary.graphics.CellPosition"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var BasicGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory"))
(var GeographicMapCellHistory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var PathData (java_lazy "org.allbinary.media.graphics.geography.map.PathData"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var PathGeneratorInterface (require "org.allbinary.media.graphics.geography.pathfinding.PathGeneratorInterface"))
(var PathCacheFactory (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathCacheFactory"))
(var PathFindingInfo (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo"))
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
(set StaticPathGenerator.__index StaticPathGenerator)
(set StaticPathGenerator.className "StaticPathGenerator")
(set StaticPathGenerator.javaClassName "org.allbinary.media.graphics.geography.pathfinding.StaticPathGenerator")
(set StaticPathGenerator.java_implements " PathGeneratorInterface ")
(do
  (set StaticPathGenerator.java_interfaces (fn []
      [PathGeneratorInterface])))
(fn StaticPathGenerator._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.basicArrayListUtil_pStaticPathGenerator (BasicArrayListUtil.getInstance)))
(fn StaticPathGenerator._jinit [self]
  (StaticPathGenerator._init_fields self)
  (PreLogUtil.put "Using Static Path Finding" self (. (CommonStrings.getInstance) "CONSTRUCTOR"))
  self)
(fn StaticPathGenerator.new [...]
  (var self (setmetatable {} StaticPathGenerator))
  (StaticPathGenerator._jinit self ...)
  self)
(fn StaticPathGenerator.init [self geographicMapInterface totalPaths] nil)
(fn StaticPathGenerator.getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList [self geographicMapCellPositionFactory pathList]
  (var list_jf (BasicArrayListD.new))
  (var size (pathList:size))
  (var basicGeographicMapCellPosition nil)
  (var geographicMapCellPosition nil)
  (for [index 0 (- size 1)]
    (set basicGeographicMapCellPosition (pathList:get index))
    (set geographicMapCellPosition (geographicMapCellPositionFactory:getAt (basicGeographicMapCellPosition:getColumn) (basicGeographicMapCellPosition:getRow)))
    (list_jf:add geographicMapCellPosition))
  list_jf)
(fn StaticPathGenerator.createList [self geographicMapInterface geographicMapCellHistory pathFindingInfo totalPaths]
  (var jf_ret_23 false)
  (var jf_pack_23 nil)
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var pathCacheFactory (PathCacheFactory.getInstance))
      (var mapIdInteger (: (geographicMapInterface:getAllBinaryTiledLayer) "getDataId"))
      (var list_jf (pathCacheFactory:getOrCreate mapIdInteger))
      (if (rawequal list_jf (self.basicArrayListUtil_pStaticPathGenerator:getImmutableInstance))
        (do
          (set list_jf (BasicArrayListD.new))
          (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
          (var geographicMapCellPositionFactory (geographicMapInterface:getGeographicMapCellPositionFactory))
          (var id (- (band (+ (+ (. (PathData.getInstance) "OFFSET") ((. (require "allbinary_java") "number_value") mapIdInteger "intValue")) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (var basicList (pathCacheFactory:getOrCreate (smallIntegerSingletonFactory:getAt id)))
          (var size (basicList:size))
          (var pathList nil)
          (for [index 0 (- size 1)]
            (set pathList (self:getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList geographicMapCellPositionFactory (basicList:get index)))
            (list_jf:add pathList))
          (pathCacheFactory:add mapIdInteger list_jf)
          (pathCacheFactory:remove (smallIntegerSingletonFactory:getAt id))))
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Using Cached Path(s): ") "append" (: (StringUtil.getInstance) "toString" list_jf))) self commonStrings.GET_INSTANCE)
      (do
        (values "__jreturn" list_jf)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)
          (set jf_ret_23 true) (set jf_pack_23 (table.pack (BasicArrayListD.new)))))))
  (if jf_ret_23 (if jf_pack_23 (table.unpack jf_pack_23 1 jf_pack_23.n))
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
StaticPathGenerator

