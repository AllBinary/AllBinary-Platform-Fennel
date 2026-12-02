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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PathFindingNodeCost {})
(tset package.loaded "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCost" PathFindingNodeCost)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var PathFindingNode (require "org.allbinary.media.graphics.geography.pathfinding.PathFindingNode"))
(var Comparable {})
(var PathFindingNodeCostInfo (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo"))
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
(set PathFindingNodeCost.__index PathFindingNodeCost)
(set PathFindingNodeCost.className "PathFindingNodeCost")
(set PathFindingNodeCost.javaClassName "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCost")
(setmetatable PathFindingNodeCost {"__index" PathFindingNode})
(set PathFindingNodeCost.java_implements " Comparable ")
(do
  (set PathFindingNodeCost.java_interfaces (fn []
      [Comparable])))
(fn PathFindingNodeCost._init_fields [self]
  (set self.commonSeps (CommonSeps.getInstance))
  (if (= self.pathFindingNodeCostInfoP nil)
    (do
      (set self.pathFindingNodeCostInfoP nil))))
(fn PathFindingNodeCost._jinit [self parent geographicMapCellPosition pathFindingNodeCostInfo]
  (java_super_init PathFindingNode self parent geographicMapCellPosition)
  (PathFindingNodeCost._init_fields self)
  (set self.pathFindingNodeCostInfoP pathFindingNodeCostInfo)
  (if (rawequal self.geographicMapCellPosition nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "No GeographicMapCellPosition") 0)))
  (if (rawequal (self:getPathFindingNodeCostInfo) nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "No PathFindingNodeCostInfo") 0)))
  self)
(fn PathFindingNodeCost.new [...]
  (var self (setmetatable {} PathFindingNodeCost))
  (PathFindingNodeCost._jinit self ...)
  self)
(fn PathFindingNodeCost.getPathFindingNodeCostInfo [self]
  self.pathFindingNodeCostInfoP)
(java_overload PathFindingNodeCost "getPathFindingNodeCostInfo" 0)
(fn PathFindingNodeCost.setPathFindingNodeCostInfo [self pathFindingNodeCostInfo]
  (set self.pathFindingNodeCostInfoP pathFindingNodeCostInfo))
(do
  (java_overload PathFindingNodeCost "setPathFindingNodeCostInfo" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingNodeCostInfo"))))))
(fn PathFindingNodeCost.compareTo [self pathFindingNodeCost]
  (self.pathFindingNodeCostInfoP:compareTo pathFindingNodeCost.pathFindingNodeCostInfoP))
(do
  (java_overload PathFindingNodeCost "compareTo" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingNodeCost"))))))
(fn PathFindingNodeCost.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")))
  (stringBuffer:append (. (CommonLabels.getInstance) "COLON_SEP"))
  (stringBuffer:append (tostring (self:getPathFindingNodeCostInfo)))
  (stringBuffer:append " Path: ")
  (stringBuffer:append (tostring self.geographicMapCellPosition))
  (var pathFindingNode self.parent)
  (while (not (rawequal pathFindingNode nil))
    (stringBuffer:append (tostring pathFindingNode.geographicMapCellPosition))
    (stringBuffer:append self.commonSeps.SPACE)
    (set pathFindingNode pathFindingNode.parent))
  (tostring stringBuffer))
(java_overload PathFindingNodeCost "toString" 0)
(do
  (set PathFindingNodeCost.__tostring (fn [self]
      (self:toString))))
(set PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY (java_new_array nil 0 0))
PathFindingNodeCost

