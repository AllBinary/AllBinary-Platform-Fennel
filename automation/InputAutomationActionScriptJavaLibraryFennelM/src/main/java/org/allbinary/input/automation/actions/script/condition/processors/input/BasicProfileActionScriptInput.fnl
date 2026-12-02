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
;; package org.allbinary.input.automation.actions.script.condition.processors.input
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BasicProfileActionScriptInput {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput" BasicProfileActionScriptInput)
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
(var Iterator (java_lazy "java.util.Iterator"))
(var Set (java_lazy "java.util.Set"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var BasicProfileActionScriptProcessor (require "org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessor"))
(var InputRobotFactory (java_lazy "org.allbinary.input.automation.robot.InputRobotFactory"))
(var InputRobotInterface (java_lazy "org.allbinary.input.automation.robot.InputRobotInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var ProfileActionScriptInputInterface (require "org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputInterface"))
(var GenericProfileActionScriptInputData (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData"))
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
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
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
(set BasicProfileActionScriptInput.__index BasicProfileActionScriptInput)
(set BasicProfileActionScriptInput.className "BasicProfileActionScriptInput")
(set BasicProfileActionScriptInput.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput")
(setmetatable BasicProfileActionScriptInput {"__index" BasicProfileActionScriptProcessor})
(set BasicProfileActionScriptInput.java_implements " ProfileActionScriptInputInterface ")
(do
  (set BasicProfileActionScriptInput.java_interfaces (fn []
      [ProfileActionScriptInputInterface])))
(fn BasicProfileActionScriptInput._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.inputRobotInterface nil)
    (do
      (set self.inputRobotInterface nil)))
  (if (= self.time nil)
    (do
      (set self.time 0))))
(fn BasicProfileActionScriptInput._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (BasicProfileActionScriptInput._new2 self ...)) (= count 1)
    (do
      (BasicProfileActionScriptInput._new1 self ...))
    (do
      (error (.. "No constructor of BasicProfileActionScriptInput takes " (.. count " arguments")))
      (values))))
(fn BasicProfileActionScriptInput.new [...]
  (var self (setmetatable {} BasicProfileActionScriptInput))
  (BasicProfileActionScriptInput._jinit self ...)
  self)
(fn BasicProfileActionScriptInput._new2 [self label node]
  (java_super_init BasicProfileActionScriptProcessor self label node)
  (BasicProfileActionScriptInput._init_fields self)
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.commonStrings.START) ((. (require "allbinary_java") "to_string") label)) self self.commonStrings.CONSTRUCTOR)
  (var actionNode (DomSearchHelper.getNode GenericProfileActionScriptInputData.TYPE (node:getChildNodes)))
  (var inputTypeString (DomNodeHelper.getTextNodeValue actionNode))
  (var timeNode (DomSearchHelper.getNodeNoThrow GenericProfileActionScriptInputData.DELAY (node:getChildNodes)))
  (if (not (rawequal timeNode nil))
    (do
      (var delayString (DomNodeHelper.getTextNodeValue timeNode))
      (self:setTime ((. (require "allbinary_java") "number_value") (tostring delayString) "intValue")))
    (do
      (self:setTime 0)))
  (self:setInputRobotInterface (: (InputRobotFactory.getInstance) "get" inputTypeString))
  self)
(fn BasicProfileActionScriptInput._new1 [self label]
  (java_super_init BasicProfileActionScriptProcessor self label)
  (BasicProfileActionScriptInput._init_fields self)
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.commonStrings.START) ((. (require "allbinary_java") "to_string") label)) self self.commonStrings.CONSTRUCTOR)
  (var inputRobotFactory (InputRobotFactory.getInstance))
  (var hashtable (inputRobotFactory:get))
  (var set_jf (hashtable:keySet))
  (var iterator (set_jf:iterator))
  (self:setInputRobotInterface (inputRobotFactory:get (iterator:next)))
  (self:setTime 0)
  self)
(fn BasicProfileActionScriptInput.getTime [self]
  self.time)
(java_overload BasicProfileActionScriptInput "getTime" 0)
(fn BasicProfileActionScriptInput.setTime [self time]
  (set self.time time))
(do
  (java_overload BasicProfileActionScriptInput "setTime" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn BasicProfileActionScriptInput.BasicProfileActionScriptInput_toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put GenericProfileActionScriptInputData.TYPE (: (self:getInputRobotInterface) "getName"))
  (hashMap:put GenericProfileActionScriptInputData.DELAY (tostring (self:getTime)))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "HashMap: ") ((. (require "allbinary_java") "to_string") (tostring hashMap))) self "toHashMap()")
  hashMap)
(java_overload BasicProfileActionScriptInput "BasicProfileActionScriptInput_toHashMap" 0)
(fn BasicProfileActionScriptInput.toXmlNode [self document]
  (var node (ModDomHelper.createNodeWithValueNodes document GenericProfileActionScriptInputData.NAME (self:BasicProfileActionScriptInput_toHashMap)))
  node)
(do
  (java_overload BasicProfileActionScriptInput "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn BasicProfileActionScriptInput.setInputRobotInterface [self inputRobotInterface]
  (set self.inputRobotInterface inputRobotInterface))
(do
  (java_overload BasicProfileActionScriptInput "setInputRobotInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "InputRobotInterface"))))))
(fn BasicProfileActionScriptInput.getInputRobotInterface [self]
  self.inputRobotInterface)
(java_overload BasicProfileActionScriptInput "getInputRobotInterface" 0)
(fn BasicProfileActionScriptInput.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (tostring BasicProfileActionScriptProcessor))
  (stringBuffer:append " Input Type: ")
  (if (not (rawequal (self:getInputRobotInterface) nil))
    (do
      (stringBuffer:append (: (self:getInputRobotInterface) "getName")))
    (do
      (stringBuffer:append (. (StringUtil.getInstance) "NULL_STRING"))))
  (stringBuffer:append " Time: ")
  (stringBuffer:appendlong (self:getTime))
  (tostring stringBuffer))
(java_overload BasicProfileActionScriptInput "toString" 0)
(do
  (set BasicProfileActionScriptInput.__tostring (fn [self]
      (self:toString))))
BasicProfileActionScriptInput

