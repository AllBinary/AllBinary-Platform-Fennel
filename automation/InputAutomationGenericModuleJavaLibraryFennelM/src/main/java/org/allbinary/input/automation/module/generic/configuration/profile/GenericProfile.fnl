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
;; package org.allbinary.input.automation.module.generic.configuration.profile
(var GenericProfile {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile" GenericProfile)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var GenericProfileActions (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var GenericProfileData (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileData"))
(var GenericProfileDataWorkerData (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerData"))
(var GenericProfileDataWorkerType (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType"))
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
(set GenericProfile.__index GenericProfile)
(set GenericProfile.className "GenericProfile")
(set GenericProfile.javaClassName "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile")
(fn GenericProfile._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.vector nil)
    (do
      (set self.vector nil)))
  (if (= self.genericProfileActions nil)
    (do
      (set self.genericProfileActions nil))))
(fn GenericProfile._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (GenericProfile._new1 self ...))
    (do
      (error (.. "No constructor of GenericProfile takes " (.. count " arguments")))
      (values))))
(fn GenericProfile.new [...]
  (var self (setmetatable {} GenericProfile))
  (GenericProfile._jinit self ...)
  self)
(fn GenericProfile._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "Node")))
    (do
      (GenericProfile._new1_1 self ...))
    (do
      (GenericProfile._new1_2 self ...))))
(fn GenericProfile._new1_1 [self node]
  (GenericProfile._init_fields self)
  (self:setName (DomNodeHelper.getTextNodeValue node))
  (set self.vector (BasicArrayListD.new))
  (var nodeList (node:getChildNodes))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Name: ") ((. (require "allbinary_java") "to_string") (self:getName)))) ((. (require "allbinary_java") "to_string") " Child Nodes: "))) ((. (require "allbinary_java") "to_string") (nodeList:getLength))) self "Contructor")
  (for [index 0 (- (nodeList:getLength) 1)]
    (var profileNode (nodeList:item index))
    (if (rawequal (: (profileNode:getNodeName) "compareTo" GenericProfileDataWorkerData.NAME) 0)
      (do
        (var genericProfileDataWorkerType (GenericProfileDataWorkerType.getInstance profileNode))
        (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Adding GenericProfileDataWorkerType: ") ((. (require "allbinary_java") "to_string") (tostring genericProfileDataWorkerType))) self "Contructor")
        (self.vector:add genericProfileDataWorkerType))))
  self)
(fn GenericProfile._new1_2 [self name]
  (GenericProfile._init_fields self)
  (self:setName name)
  (set self.vector (BasicArrayListD.new))
  self)
(fn GenericProfile.getGenericProfileDataWorkerTypeVector [self]
  self.vector)
(fn GenericProfile.add [self genericProfileDataWorkerType]
  (if (not (pick-values 1 (self.vector:contains genericProfileDataWorkerType)))
    (do
      (self.vector:add genericProfileDataWorkerType))))
(fn GenericProfile.remove [self genericProfileDataWorkerType]
  (self.vector:remove genericProfileDataWorkerType)
  (values))
(fn GenericProfile.toXmlNode [self document]
  (var node (ModDomHelper.createTextNode document GenericProfileData.NAME self.name_f))
  (var size (self.vector:size))
  (for [index 0 (- size 1)]
    (var genericProfileDataWorkerType (self.vector:get index))
    (node:appendChild (genericProfileDataWorkerType:toXmlNode document)))
  node)
(fn GenericProfile.getName [self]
  self.name_f)
(fn GenericProfile.setName [self name]
  (set self.name_f name))
(fn GenericProfile.getGenericProfileActions [self]
  self.genericProfileActions)
(fn GenericProfile.setGenericProfileActions [self genericProfileActions]
  (set self.genericProfileActions genericProfileActions))
GenericProfile

