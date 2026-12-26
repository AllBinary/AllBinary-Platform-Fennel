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
;; package org.allbinary.game.layer.identification
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GroupLayerManagerListener {})
(tset package.loaded "org.allbinary.game.layer.identification.GroupLayerManagerListener" GroupLayerManagerListener)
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
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var GroupInterfaceCompositeInterface (java_lazy "org.allbinary.game.identification.GroupInterfaceCompositeInterface"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var LayerManagerEvent (java_lazy "org.allbinary.layer.event.LayerManagerEvent"))
(var LayerManagerEventHandler (java_lazy "org.allbinary.layer.event.LayerManagerEventHandler"))
(var LayerManagerEventListener (require "org.allbinary.layer.event.LayerManagerEventListener"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set GroupLayerManagerListener.__index GroupLayerManagerListener)
(set GroupLayerManagerListener.className "GroupLayerManagerListener")
(set GroupLayerManagerListener.javaClassName "org.allbinary.game.layer.identification.GroupLayerManagerListener")
(setmetatable GroupLayerManagerListener {"__index" LayerManagerEventListener})
(fn GroupLayerManagerListener._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.list_pGroupLayerManagerListener (BasicArrayListD.new)))
(fn GroupLayerManagerListener.getInstance []
  GroupLayerManagerListener.SINGLETON)
(fn GroupLayerManagerListener._jinit [self]
  (java_super_init LayerManagerEventListener self)
  (GroupLayerManagerListener._init_fields self)
  (: (LayerManagerEventHandler.getInstance) "addListener" self)
  self)
(fn GroupLayerManagerListener.new [...]
  (var self (setmetatable {} GroupLayerManagerListener))
  (GroupLayerManagerListener._jinit self ...)
  self)
(fn GroupLayerManagerListener.clear [self]
  (var groupList nil)
  (var size (self.list_pGroupLayerManagerListener:size))
  (for [index (- size 1) 0 (- 1)]
    (set groupList (. self.list_pGroupLayerManagerListener.objectArray (+ index 1)))
    (groupList:clear)))
(java_overload GroupLayerManagerListener "clear" 0 nil "")
(fn GroupLayerManagerListener.getGroupSizeFromInterface [self groupInterfaceCompositeInterface]
  (var groupInterfaceArray (groupInterfaceCompositeInterface:getGroupInterface))
  (self:getGroupSize (. groupInterfaceArray 1)))
(do
  (java_overload GroupLayerManagerListener "getGroupSizeFromInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GroupInterfaceCompositeInterface")))) "ClassOrInterfaceType:GroupInterfaceCompositeInterface"))
(fn GroupLayerManagerListener.getGroupSize [self groupInterface]
  (var id (groupInterface:getGroupId))
  (self:getGroupSizeById id))
(do
  (java_overload GroupLayerManagerListener "getGroupSize" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Group")))) "ClassOrInterfaceType:Group"))
(fn GroupLayerManagerListener.getList [self groupInterface]
  (var id (groupInterface:getGroupId))
  (self:getListById id))
(do
  (java_overload GroupLayerManagerListener "getList" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Group")))) "ClassOrInterfaceType:Group"))
(fn GroupLayerManagerListener.getListById [self groupId]
  (var groupList (. self.list_pGroupLayerManagerListener.objectArray (+ groupId 1)))
  groupList)
(do
  (java_overload GroupLayerManagerListener "getListById" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn GroupLayerManagerListener.getGroupSizeById [self groupId]
  (var groupList (. self.list_pGroupLayerManagerListener.objectArray (+ groupId 1)))
  (var size (groupList:size))
  size)
(do
  (java_overload GroupLayerManagerListener "getGroupSizeById" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn GroupLayerManagerListener.areAllOtherGroupsEmpty [self groupInterface]
  (var jf_ret_49 false)
  (var jf_val_49 nil)
  (var id (groupInterface:getGroupId))
  (var size (self.list_pGroupLayerManagerListener:size))
  (for [index (- size 1) 0 (- 1) &until jf_ret_49]
    (if (not (rawequal id index))
      (do
        (var groupSize (self:getGroupSizeById index))
        (if (not (rawequal groupSize 0))
          (do
            (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Group Size: ") "appendint" groupSize)) self "areAllOtherGroupsEmpty")
            (set jf_ret_49 true) (set jf_val_49 false))))))
  (if jf_ret_49 jf_val_49
    (do
    true)))
(do
  (java_overload GroupLayerManagerListener "areAllOtherGroupsEmpty" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Group")))) "ClassOrInterfaceType:Group"))
(fn GroupLayerManagerListener.isIdInList [self id excludeGroupList]
  (var jf_ret_53 false)
  (var jf_val_53 nil)
  (var size (excludeGroupList:size))
  (var groupInterfaceArray nil)
  (var groupInterface nil)
  (var groupId 0)
  (for [index (- size 1) 0 (- 1) &until jf_ret_53]
    (set groupInterfaceArray (. excludeGroupList.objectArray (+ index 1)))
    (var size2 (or groupInterfaceArray.n (length groupInterfaceArray)))
    (for [index2 0 (- size2 1) &until jf_ret_53]
      (set groupInterface (. groupInterfaceArray (+ index2 1)))
      (set groupId (groupInterface:getGroupId))
      (if (rawequal groupId id)
        (do
          (set jf_ret_53 true) (set jf_val_53 true)))))
  (if jf_ret_53 jf_val_53
    (do
    false)))
(do
  (java_overload GroupLayerManagerListener "isIdInList" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList")))) "INT:,ClassOrInterfaceType:BasicArrayList"))
(fn GroupLayerManagerListener.areAllOtherGroupsLessThan [self excludeGroupList maxSize]
  (var jf_ret_58 false)
  (var jf_val_58 nil)
  (var size (self.list_pGroupLayerManagerListener:size))
  (for [index (- size 1) 0 (- 1) &until jf_ret_58]
    (if (not (pick-values 1 (self:isIdInList index excludeGroupList)))
      (do
        (var groupSize (self:getGroupSizeById index))
        (if (>= groupSize maxSize)
          (do
            (set jf_ret_58 true) (set jf_val_58 false))))))
  (if jf_ret_58 jf_val_58
    (do
    true)))
(do
  (java_overload GroupLayerManagerListener "areAllOtherGroupsLessThan" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))) (= (type java_a2) "number"))) "ClassOrInterfaceType:BasicArrayList,INT:"))
(fn GroupLayerManagerListener.init [self total]
  (while (<= (self.list_pGroupLayerManagerListener:size) (- (band (+ (+ total 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (self.list_pGroupLayerManagerListener:add (BasicArrayListD.new))))
(do
  (java_overload GroupLayerManagerListener "init" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn GroupLayerManagerListener.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload GroupLayerManagerListener "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject")))) "ClassOrInterfaceType:AllBinaryEventObject"))
(fn GroupLayerManagerListener.onCreateLayerManagerEvent [self layerManagerEvent]
  (var layerInterface (layerManagerEvent:getLayerInterface))
  (var groupInterfaceArray (layerInterface:getGroupInterface))
  (var size (or groupInterfaceArray.n (length groupInterfaceArray)))
  (var id 0)
  (var groupList nil)
  (for [index 0 (- size 1)]
    (set id (: (. groupInterfaceArray (+ index 1)) "getGroupId"))
    (set groupList (. self.list_pGroupLayerManagerListener.objectArray (+ id 1)))
    (if (rawequal groupList nil)
      (do
        (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "id: ") "appendint" id)) self "onCreateLayerManagerEvent")))
    (if (not (pick-values 1 (groupList:contains layerInterface)))
      (do
        (groupList:add layerInterface)))))
(do
  (java_overload GroupLayerManagerListener "onCreateLayerManagerEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "LayerManagerEvent")))) "ClassOrInterfaceType:LayerManagerEvent"))
(fn GroupLayerManagerListener.onDeleteLayerManagerEvent [self layerManagerEvent]
  (var layerInterface (layerManagerEvent:getLayerInterface))
  (var groupInterfaceArray (layerInterface:getGroupInterface))
  (var size (or groupInterfaceArray.n (length groupInterfaceArray)))
  (var id 0)
  (var groupList nil)
  (for [index 0 (- size 1)]
    (set id (: (. groupInterfaceArray (+ index 1)) "getGroupId"))
    (set groupList (. self.list_pGroupLayerManagerListener.objectArray (+ id 1)))
    (groupList:remove layerInterface)))
(do
  (java_overload GroupLayerManagerListener "onDeleteLayerManagerEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "LayerManagerEvent")))) "ClassOrInterfaceType:LayerManagerEvent"))
(fn GroupLayerManagerListener.log [self]
  (var stringBuffer (StringMaker.new))
  (var GROUP "Group: ")
  (var SPACE (. (CommonSeps.getInstance) "SPACE"))
  (var TOTAL_LABEL (. (CommonLabels.getInstance) "TOTAL_LABEL"))
  (var size (self.list_pGroupLayerManagerListener:size))
  (for [index (- size 1) 0 (- 1)]
    (var groupList (. self.list_pGroupLayerManagerListener.objectArray (+ index 1)))
    (stringBuffer:append GROUP)
    (stringBuffer:appendint index)
    (stringBuffer:append SPACE)
    (stringBuffer:append TOTAL_LABEL)
    (stringBuffer:appendint (groupList:size))
    (stringBuffer:append SPACE))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "log")
  (values))
(java_overload GroupLayerManagerListener "log" 0 nil "")
(set GroupLayerManagerListener.SINGLETON (GroupLayerManagerListener.new))
GroupLayerManagerListener

