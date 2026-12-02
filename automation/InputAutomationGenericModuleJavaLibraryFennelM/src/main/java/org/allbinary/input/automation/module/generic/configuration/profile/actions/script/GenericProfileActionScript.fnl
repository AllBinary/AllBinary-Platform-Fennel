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
;; package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GenericProfileActionScript {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript" GenericProfileActionScript)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var DefaultMutableTreeNode (java_lazy "javax.swing.tree.DefaultMutableTreeNode"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ProfileActionScriptNodeInterface (java_lazy "org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface"))
(var ProfileActionScriptConditionFactory (java_lazy "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory"))
(var ProfileActionScriptConditionInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface"))
(var GenericProfileActionData (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData"))
(var GenericProfileActionJPanel (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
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
(set GenericProfileActionScript.__index GenericProfileActionScript)
(set GenericProfileActionScript.className "GenericProfileActionScript")
(set GenericProfileActionScript.javaClassName "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript")
(setmetatable GenericProfileActionScript {"__index" DefaultMutableTreeNode})
(set GenericProfileActionScript.java_implements " ProfileActionScriptNodeInterface ")
(do
  (set GenericProfileActionScript.java_interfaces (fn []
      [ProfileActionScriptNodeInterface])))
(fn GenericProfileActionScript._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.genericProfileActionJPanel nil)
    (do
      (set self.genericProfileActionJPanel nil)))
  (if (= self.profileActionConditionInterfaceVector nil)
    (do
      (set self.profileActionConditionInterfaceVector nil))))
(fn GenericProfileActionScript._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (GenericProfileActionScript._new2 self ...)) (= count 1)
    (do
      (GenericProfileActionScript._new1 self ...))
    (do
      (error (.. "No constructor of GenericProfileActionScript takes " (.. count " arguments")))
      (values))))
(fn GenericProfileActionScript.new [...]
  (var self (setmetatable {} GenericProfileActionScript))
  (GenericProfileActionScript._jinit self ...)
  self)
(fn GenericProfileActionScript._new2 [self genericProfileActionJPanel node]
  (java_super_init DefaultMutableTreeNode self GenericProfileActionScript.NAME)
  (GenericProfileActionScript._init_fields self)
  (set self.genericProfileActionJPanel genericProfileActionJPanel)
  (self:setProfileActionConditionInterfaceVector (BasicArrayListD.new))
  (var actionScriptNode (DomSearchHelper.getNode GenericProfileActionData.SCRIPT (node:getChildNodes)))
  (if (not (rawequal actionScriptNode nil))
    (do
      (var nodeList (actionScriptNode:getChildNodes))
      (for [index 0 (- (nodeList:getLength) 1)]
        (var actionConditionNode (nodeList:item index))
        (if (rawequal (actionConditionNode:getNodeType) Node.ELEMENT_NODE)
          (do
            (self:addCondition (ProfileActionScriptConditionFactory.getInstance actionConditionNode))))))
    (do
      (error ((. (require "java.lang.Exception") "new") "Profile Action Script Node Null") 0)))
  self)
(fn GenericProfileActionScript._new1 [self genericProfileActionJPanel]
  (java_super_init DefaultMutableTreeNode self)
  (GenericProfileActionScript._init_fields self)
  (set self.genericProfileActionJPanel genericProfileActionJPanel)
  (self:setProfileActionConditionInterfaceVector (BasicArrayListD.new))
  self)
(fn GenericProfileActionScript.addCondition [self profileActionScriptNodeInterface]
  (self.logUtil:putF self.commonStrings.START self "addCondition")
  (: (self:getProfileActionConditionInterfaceVector) "add" profileActionScriptNodeInterface)
  (self:add profileActionScriptNodeInterface)
  (values))
(do
  (java_overload GenericProfileActionScript "addCondition" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ProfileActionScriptNodeInterface"))))))
(fn GenericProfileActionScript.removeCondition [self profileActionScriptNodeInterface]
  (self.logUtil:putF self.commonStrings.START self "removeCondition")
  (: (self:getProfileActionConditionInterfaceVector) "remove" profileActionScriptNodeInterface)
  (self:remove profileActionScriptNodeInterface)
  (values))
(do
  (java_overload GenericProfileActionScript "removeCondition" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ProfileActionScriptNodeInterface"))))))
(fn GenericProfileActionScript.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "HashMap: ") ((. (require "allbinary_java") "to_string") (tostring hashMap))) self "toHashMap()")
  hashMap)
(java_overload GenericProfileActionScript "toHashMap" 0)
(fn GenericProfileActionScript.getProfileActionConditionInterfaceVector [self]
  self.profileActionConditionInterfaceVector)
(java_overload GenericProfileActionScript "getProfileActionConditionInterfaceVector" 0)
(fn GenericProfileActionScript.setProfileActionConditionInterfaceVector [self profileActionConditionInterfaceVector]
  (set self.profileActionConditionInterfaceVector profileActionConditionInterfaceVector))
(do
  (java_overload GenericProfileActionScript "setProfileActionConditionInterfaceVector" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn GenericProfileActionScript.toXmlNode [self document]
  (var node (document:createElement GenericProfileActionData.SCRIPT))
  (var vector (self:getProfileActionConditionInterfaceVector))
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (var profileActionConditionInterface (vector:get index))
    (node:appendChild (profileActionConditionInterface:toXmlNode document)))
  node)
(do
  (java_overload GenericProfileActionScript "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(set GenericProfileActionScript.NAME "Root")
GenericProfileActionScript

