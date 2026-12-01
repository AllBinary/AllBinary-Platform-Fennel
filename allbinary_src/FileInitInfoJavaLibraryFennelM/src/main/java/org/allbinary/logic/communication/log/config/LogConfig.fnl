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
;; package org.allbinary.logic.communication.log.config
(var LogConfig {})
(tset package.loaded "org.allbinary.logic.communication.log.config.LogConfig" LogConfig)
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
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var PATH_GLOBALS (java_lazy "org.allbinary.globals.PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var LogConfigType (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigType"))
(var LogConfigTypeData (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeData"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var LogConfigTypesData (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypesData"))
(var AbFileLocalInputStream (java_lazy "org.allbinary.logic.io.AbFileLocalInputStream"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var BooleanUtil (java_lazy "org.allbinary.logic.java.bool.BooleanUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var LogConfigData (java_lazy "org.allbinary.logic.communication.log.config.LogConfigData"))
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
(set LogConfig.__index LogConfig)
(set LogConfig.className "LogConfig")
(set LogConfig.javaClassName "org.allbinary.logic.communication.log.config.LogConfig")
(fn LogConfig._init_fields [self]
  (if (= self.isEnabled_f nil)
    (do
      (set self.isEnabled_f false)))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.description nil)
    (do
      (set self.description nil)))
  (if (= self.path nil)
    (do
      (set self.path nil)))
  (if (= self.fileName nil)
    (do
      (set self.fileName nil))))
(fn LogConfig._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (LogConfig._new4 self ...)) (= count 1)
    (do
      (LogConfig._new1 self ...))
    (do
      (error (.. "No constructor of LogConfig takes " (.. count " arguments")))
      (values))))
(fn LogConfig.new [...]
  (var self (setmetatable {} LogConfig))
  (LogConfig._jinit self ...)
  self)
(fn LogConfig._new4 [self aName aDescription aPath aFileName]
  (LogConfig._init_fields self)
  (set self.isEnabled_f false)
  (set self.name_f aName)
  (set self.description aDescription)
  (set self.path aPath)
  (set self.fileName aFileName)
  self)
(fn LogConfig._new1 [self node]
  (LogConfig._init_fields self)
  (var enabledValueNode (DomSearchHelper.getNode (. (EntryData.getInstance) "ENABLE") (node:getChildNodes)))
  (var isEnabledString (DomNodeHelper.getTextNodeValue enabledValueNode))
  (set self.isEnabled_f (: (BooleanUtil.getInstance) "getFromString" isEnabledString))
  (var logConfigData (LogConfigData.getInstance))
  (var nameValueNode (DomSearchHelper.getNode logConfigData.NAME (node:getChildNodes)))
  (set self.name_f (DomNodeHelper.getTextNodeValue nameValueNode))
  (var descriptionValueNode (DomSearchHelper.getNode logConfigData.DESCRIPTION (node:getChildNodes)))
  (set self.description (DomNodeHelper.getTextNodeValue descriptionValueNode))
  (var fileValueNode (DomSearchHelper.getNode logConfigData.FILE (node:getChildNodes)))
  (set self.fileName (DomNodeHelper.getTextNodeValue fileValueNode))
  self)
(fn LogConfig.getName [self]
  self.name_f)
(fn LogConfig.isEnabled [self]
  self.isEnabled_f)
(fn LogConfig.enable [self]
  (set self.isEnabled_f true))
(fn LogConfig.disable [self]
  (set self.isEnabled_f false))
(fn LogConfig.getDescription [self]
  self.description)
(fn LogConfig.getFileName [self]
  self.fileName)
(fn LogConfig.setName [self value]
  (set self.name_f value))
(fn LogConfig.setDescription [self value]
  (set self.description value))
(fn LogConfig.setPath [self value]
  (set self.path value))
(fn LogConfig.setFileName [self value]
  (set self.fileName value))
(fn LogConfig.getDoc [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (URLGLOBALS.getWebappPath))
  (stringBuffer:append (. (PATH_GLOBALS.getInstance) "INIT_PATH"))
  (stringBuffer:append (self:getFileName))
  (var file (AbFile.createAbFile (tostring stringBuffer)))
  (var document (DomDocumentHelper.create (AbFileLocalInputStream.new file)))
  document)
(fn LogConfig.getTypeVector [self]
  (var logKeyVector (BasicArrayListD.new))
  (var document (self:getDoc))
  (var logConfigTypesNodeList (document:getElementsByTagName (. (LogConfigTypesData.getInstance) "NAME")))
  (var logConfigTypesNode (logConfigTypesNodeList:item 0))
  (var logConfigTypeNodeVector (DomSearchHelper.getAllNodes (. (LogConfigTypeData.getInstance) "NAME") (logConfigTypesNode:getChildNodes)))
  (var size (logConfigTypeNodeVector:size))
  (for [i 0 (- size 1)]
    (var node (logConfigTypeNodeVector:get i))
    (var logType (LogConfigTypes.getInstance node))
    (logKeyVector:add logType))
  logKeyVector)
LogConfig

