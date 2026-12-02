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
;; package org.allbinary.logic.communication.smtp.configuration.user.event
(var UserEmailEventConfigurationView {})
(tset package.loaded "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationView" UserEmailEventConfigurationView)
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
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var UserEmailEventConfiguration (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfiguration"))
(var UserEmailEventConfigurationData (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData"))
(var UserEmailEventConfigurationInterface (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationInterface"))
(var UserEmailEventConfigurationMapping (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationMapping"))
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
(set UserEmailEventConfigurationView.__index UserEmailEventConfigurationView)
(set UserEmailEventConfigurationView.className "UserEmailEventConfigurationView")
(set UserEmailEventConfigurationView.javaClassName "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationView")
(set UserEmailEventConfigurationView.java_implements " DomNodeInterface ")
(do
  (set UserEmailEventConfigurationView.java_interfaces (fn []
      [DomNodeInterface])))
(fn UserEmailEventConfigurationView._init_fields [self]
  (if (= self.userEmailEventConfigurationInterface nil)
    (do
      (set self.userEmailEventConfigurationInterface nil))))
(fn UserEmailEventConfigurationView._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (UserEmailEventConfigurationView._new1 self ...))
    (do
      (error (.. "No constructor of UserEmailEventConfigurationView takes " (.. count " arguments")))
      (values))))
(fn UserEmailEventConfigurationView.new [...]
  (var self (setmetatable {} UserEmailEventConfigurationView))
  (UserEmailEventConfigurationView._jinit self ...)
  self)
(fn UserEmailEventConfigurationView._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "Node")))
    (do
      (UserEmailEventConfigurationView._new1_1 self ...))
    (do
      (UserEmailEventConfigurationView._new1_2 self ...))))
(fn UserEmailEventConfigurationView._new1_1 [self node]
  (UserEmailEventConfigurationView._init_fields self)
  (var childNodeList (node:getChildNodes))
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (var name (DomNodeHelper.getTextNodeValue UserEmailEventConfigurationData.NAME childNodeList))
  (hashMap:put UserEmailEventConfigurationData.NAME name)
  (var eventListenerClassPath (DomNodeHelper.getTextNodeValue UserEmailEventConfigurationData.LISTENER_CLASSPATH childNodeList))
  (hashMap:put UserEmailEventConfigurationData.LISTENER_CLASSPATH eventListenerClassPath)
  (self:setUserEmailEventConfigurationInterface (UserEmailEventConfiguration.new hashMap))
  self)
(fn UserEmailEventConfigurationView._new1_2 [self userEmailEventConfigurationInterface]
  (UserEmailEventConfigurationView._init_fields self)
  (self:setUserEmailEventConfigurationInterface userEmailEventConfigurationInterface)
  self)
(fn UserEmailEventConfigurationView.toXmlNode [self document]
  (var userEmailEventConfigurationMapping (UserEmailEventConfigurationMapping.new (self:getUserEmailEventConfigurationInterface)))
  (var hashMap (userEmailEventConfigurationMapping:toHashMap))
  (var node (ModDomHelper.createNameValueNodes document UserEmailEventConfigurationData.NAME hashMap))
  node)
(fn UserEmailEventConfigurationView.getUserEmailEventConfigurationInterface [self]
  self.userEmailEventConfigurationInterface)
(fn UserEmailEventConfigurationView.setUserEmailEventConfigurationInterface [self userEmailEventConfigurationInterface]
  (set self.userEmailEventConfigurationInterface userEmailEventConfigurationInterface))
UserEmailEventConfigurationView

