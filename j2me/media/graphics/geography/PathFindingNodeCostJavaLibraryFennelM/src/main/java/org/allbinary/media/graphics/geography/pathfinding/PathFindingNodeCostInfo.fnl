;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2006 AllBinary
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
(var PathFindingNodeCostInfo {})
(tset package.loaded "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo" PathFindingNodeCostInfo)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var Comparable {})
(var PathFindingNodeCostInfoData (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoData"))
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
(set PathFindingNodeCostInfo.__index PathFindingNodeCostInfo)
(set PathFindingNodeCostInfo.className "PathFindingNodeCostInfo")
(set PathFindingNodeCostInfo.javaClassName "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo")
(set PathFindingNodeCostInfo.java_implements " Comparable ")
(do
  (set PathFindingNodeCostInfo.java_interfaces (fn []
      [Comparable])))
(fn PathFindingNodeCostInfo._init_fields [self]
  (set self.pathFindingNodeCostInfoData_pPathFindingNodeCostInfo (PathFindingNodeCostInfoData.getInstance))
  (if (= self.costFromStartP nil)
    (do
      (set self.costFromStartP 0)))
  (if (= self.costToEndP nil)
    (do
      (set self.costToEndP 0)))
  (if (= self.totalCostP nil)
    (do
      (set self.totalCostP 0))))
(fn PathFindingNodeCostInfo._jinit [self costFromStart costToGoal]
  (PathFindingNodeCostInfo._init_fields self)
  (set self.costFromStartP costFromStart)
  (set self.costToEndP costToGoal)
  (self:setCalculatedTotalCost)
  self)
(fn PathFindingNodeCostInfo.new [...]
  (var self (setmetatable {} PathFindingNodeCostInfo))
  (PathFindingNodeCostInfo._jinit self ...)
  self)
(fn PathFindingNodeCostInfo.setCostToEnd [self costToEnd]
  (set self.costToEndP costToEnd))
(fn PathFindingNodeCostInfo.setTotalCost [self totalCost]
  (set self.totalCostP totalCost))
(fn PathFindingNodeCostInfo.setCalculatedTotalCost [self]
  (set self.totalCostP (+ self.costFromStartP self.costToEndP))
  (if (> self.totalCostP self.pathFindingNodeCostInfoData_pPathFindingNodeCostInfo.MAX_NODE_COST)
    (do
      (error ((. (require "java.lang.Exception") "new") "Max Cost Exceeded") 0))))
(fn PathFindingNodeCostInfo.setCostFromStart [self cost]
  (set self.costFromStartP cost))
(fn PathFindingNodeCostInfo.addCostFromStart [self cost]
  (set self.costFromStartP (+ self.costFromStartP cost)))
(fn PathFindingNodeCostInfo.compareTo [self pathFindingNodeCostInfo]
  (if (< self.totalCostP pathFindingNodeCostInfo.totalCostP)
    (do
      (- 1)) (> self.totalCostP pathFindingNodeCostInfo.totalCostP)
    (do
      1)
    (do
      0)))
(fn PathFindingNodeCostInfo.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")))
  (stringBuffer:append (. (CommonLabels.getInstance) "COLON_SEP"))
  (stringBuffer:append "CostFromStart: ")
  (stringBuffer:appendlong self.costFromStartP)
  (stringBuffer:append " CostToEnd: ")
  (stringBuffer:appendlong self.costToEndP)
  (stringBuffer:append " TotalCost: ")
  (stringBuffer:appendlong self.totalCostP)
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set PathFindingNodeCostInfo.__tostring (fn [self]
      (self:toString))))
PathFindingNodeCostInfo

