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
;; package org.allbinary.input.automation.actions.script.condition
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TimeIntervalActionScriptCondition {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition" TimeIntervalActionScriptCondition)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var BasicProfileActionScriptCondition (require "org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition"))
(var TimeIntervalActionScriptConditionInterface (require "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionInterface"))
(var TimeIntervalActionScriptConditionData (java_lazy "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionData"))
(var TimeIntervalActionScriptConditionJPanel (java_lazy "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
(fn java_super [class name count]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_22) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_22 true) (set jf_val_22 method)))
    (when (not jf_ret_22)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_22 true) (set jf_val_22 method)))
      (when (not jf_ret_22)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_22 jf_val_22
    (do
    (. class name))))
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
(set TimeIntervalActionScriptCondition.__index TimeIntervalActionScriptCondition)
(set TimeIntervalActionScriptCondition.className "TimeIntervalActionScriptCondition")
(set TimeIntervalActionScriptCondition.javaClassName "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition")
(setmetatable TimeIntervalActionScriptCondition {"__index" BasicProfileActionScriptCondition})
(set TimeIntervalActionScriptCondition.java_implements " TimeIntervalActionScriptConditionInterface ")
(do
  (set TimeIntervalActionScriptCondition.java_interfaces (fn []
      [TimeIntervalActionScriptConditionInterface])))
(fn TimeIntervalActionScriptCondition._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.timeIntervalActionScriptConditionJPanel nil)
    (do
      (set self.timeIntervalActionScriptConditionJPanel nil)))
  (if (= self.timeHelper nil)
    (do
      (set self.timeHelper nil))))
(fn TimeIntervalActionScriptCondition._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (TimeIntervalActionScriptCondition._new1 self ...)) (= count 0)
    (do
      (TimeIntervalActionScriptCondition._new0 self ...))
    (do
      (error (.. "No constructor of TimeIntervalActionScriptCondition takes " (.. count " arguments")))
      (values))))
(fn TimeIntervalActionScriptCondition.new [...]
  (var self (setmetatable {} TimeIntervalActionScriptCondition))
  (TimeIntervalActionScriptCondition._jinit self ...)
  self)
(fn TimeIntervalActionScriptCondition._new1 [self node]
  (java_super_init BasicProfileActionScriptCondition self TimeIntervalActionScriptCondition.NAME node)
  (TimeIntervalActionScriptCondition._init_fields self)
  (var actionNode (DomSearchHelper.getNode TimeIntervalActionScriptConditionData.NAME (node:getChildNodes)))
  (if (not (rawequal actionNode nil))
    (do
      (var nodeList (actionNode:getChildNodes))
      (for [index 0 (- (nodeList:getLength) 1)]
        (var childNode (nodeList:item index))
        (if (rawequal (: (childNode:getNodeName) "compareTo" TimeIntervalActionScriptConditionData.TIME) 0)
          (do
            (var interval (DomNodeHelper.getTextNodeValue childNode))
            (self:setTimeDelayHelper (TimeDelayHelper.new (tostring interval))))
          (do
            (error ((. (require "java.lang.Exception") "new") "Time Interval Action Script Condition Unknown Node") 0)))))
    (do
      (error ((. (require "java.lang.Exception") "new") "Time Interval Action Script Condition Node Null") 0)))
  (self:init)
  self)
(fn TimeIntervalActionScriptCondition._new0 [self]
  (java_super_init BasicProfileActionScriptCondition self TimeIntervalActionScriptCondition.NAME)
  (TimeIntervalActionScriptCondition._init_fields self)
  (self:setTimeDelayHelper (TimeDelayHelper.new 0))
  (self:init)
  self)
(fn TimeIntervalActionScriptCondition.init [self]
  (set self.timeIntervalActionScriptConditionJPanel (TimeIntervalActionScriptConditionJPanel.new self)))
(java_overload TimeIntervalActionScriptCondition "init" 0)
(fn TimeIntervalActionScriptCondition.showDialog [self]
  (: (self.timeIntervalActionScriptConditionJPanel:getTimeIntervalActionJDialog) "setVisible" true)
  (values))
(java_overload TimeIntervalActionScriptCondition "showDialog" 0)
(fn TimeIntervalActionScriptCondition.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put TimeIntervalActionScriptConditionData.TIME (tostring self.timeHelper.delay))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "HashMap: ") ((. (require "allbinary_java") "to_string") (tostring hashMap))) self "toHashMap()")
  hashMap)
(java_overload TimeIntervalActionScriptCondition "toHashMap" 0)
(fn TimeIntervalActionScriptCondition.toXmlNode [self document]
  (var node ((java_super BasicProfileActionScriptCondition "toXmlNode" 1) self document))
  (node:appendChild (ModDomHelper.createNodeWithValueNodes document TimeIntervalActionScriptConditionData.NAME (self:toHashMap)))
  node)
(do
  (java_overload TimeIntervalActionScriptCondition "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn TimeIntervalActionScriptCondition.log [self]
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Time Interval: ") ((. (require "allbinary_java") "to_string") self.timeHelper.delay)) self "log")
  (values))
(java_overload TimeIntervalActionScriptCondition "log" 0)
(fn TimeIntervalActionScriptCondition.getTimeDelayHelper [self]
  self.timeHelper)
(java_overload TimeIntervalActionScriptCondition "getTimeDelayHelper" 0)
(fn TimeIntervalActionScriptCondition.setTimeDelayHelper [self timeHelper]
  (set self.timeHelper timeHelper))
(do
  (java_overload TimeIntervalActionScriptCondition "setTimeDelayHelper" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TimeDelayHelper"))))))
(fn TimeIntervalActionScriptCondition.shouldProcess [self frame]
  (var timeHelper (self:getTimeDelayHelper))
  (if (timeHelper:isTimeTNT)
    (do
      (timeHelper:setStartTimeTNT)
      ((java_super BasicProfileActionScriptCondition "shouldProcess" 1) self frame))
    (do
      false)))
(do
  (java_overload TimeIntervalActionScriptCondition "shouldProcess" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(set TimeIntervalActionScriptCondition.NAME "Time Interval")
TimeIntervalActionScriptCondition

