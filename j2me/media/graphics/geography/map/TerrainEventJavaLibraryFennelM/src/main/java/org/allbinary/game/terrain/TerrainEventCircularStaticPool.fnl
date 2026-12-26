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
;; package org.allbinary.game.terrain
(var TerrainEventCircularStaticPool {})
(tset package.loaded "org.allbinary.game.terrain.TerrainEventCircularStaticPool" TerrainEventCircularStaticPool)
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
(var AllBinaryEventCircularPool (java_lazy "org.allbinary.logic.util.event.AllBinaryEventCircularPool"))
(var BasicTerrainInfo (java_lazy "org.allbinary.game.terrain.BasicTerrainInfo"))
(var TerrainEvent (java_lazy "org.allbinary.game.terrain.TerrainEvent"))
(var TerrainEventFactory (java_lazy "org.allbinary.game.terrain.TerrainEventFactory"))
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
(set TerrainEventCircularStaticPool.__index TerrainEventCircularStaticPool)
(set TerrainEventCircularStaticPool.className "TerrainEventCircularStaticPool")
(set TerrainEventCircularStaticPool.javaClassName "org.allbinary.game.terrain.TerrainEventCircularStaticPool")
(fn TerrainEventCircularStaticPool._init_fields [self]
  (set self.lockObject_pTerrainEventCircularStaticPool {})
  (set self.EVENT_POOL_pTerrainEventCircularStaticPool (AllBinaryEventCircularPool.new 20)))
(fn TerrainEventCircularStaticPool._jinit [self]
  (TerrainEventCircularStaticPool._init_fields self)
  self)
(fn TerrainEventCircularStaticPool.new []
  (TerrainEventCircularStaticPool._jinit (setmetatable {} TerrainEventCircularStaticPool)))
(fn TerrainEventCircularStaticPool.getInstance []
  TerrainEventCircularStaticPool.instance_f)
(fn TerrainEventCircularStaticPool.init [self]
  (self.EVENT_POOL_pTerrainEventCircularStaticPool:initAllBinaryEventCircularPool (TerrainEventFactory.new))
  (values))
(fn TerrainEventCircularStaticPool.getNext [self basicTerrainInfo]
  (do
    (if (= self.lockObject_pTerrainEventCircularStaticPool nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var trackingEvent (self.EVENT_POOL_pTerrainEventCircularStaticPool:getNextInstance))
    (trackingEvent:setBasicTerrainInfoForCircularStaticPool basicTerrainInfo)
    trackingEvent))
(set TerrainEventCircularStaticPool.instance_f (TerrainEventCircularStaticPool.new))
TerrainEventCircularStaticPool

