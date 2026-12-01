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
;; package org.allbinary.logic.visual.transform.info
(var TransformInfoPropertiesFactory {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory" TransformInfoPropertiesFactory)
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
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var Attr (java_lazy "org.w3c.dom.Attr"))
(var NamedNodeMap (java_lazy "org.w3c.dom.NamedNodeMap"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoData"))
(var TransformInfoProperties (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoProperties"))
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
(set TransformInfoPropertiesFactory.__index TransformInfoPropertiesFactory)
(set TransformInfoPropertiesFactory.className "TransformInfoPropertiesFactory")
(set TransformInfoPropertiesFactory.javaClassName "org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory")
(fn TransformInfoPropertiesFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn TransformInfoPropertiesFactory.getInstance []
  TransformInfoPropertiesFactory.instance_f)
(set TransformInfoPropertiesFactory.getInstance__static TransformInfoPropertiesFactory.getInstance)
(fn TransformInfoPropertiesFactory._jinit [self]
  (TransformInfoPropertiesFactory._init_fields self)
  self)
(fn TransformInfoPropertiesFactory.new [...]
  (var self (setmetatable {} TransformInfoPropertiesFactory))
  (TransformInfoPropertiesFactory._jinit self ...)
  self)
(fn TransformInfoPropertiesFactory.getInstance [self node]
  (var transformInfoChildNodeList (node:getChildNodes))
  (var transformInfoData (TransformInfoData.getInstance))
  (var attributes (node:getAttributes))
  (var attrNode (attributes:getNamedItem transformInfoData.NAME))
  (var name (attrNode:getValue))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "NEXT")) ((. (require "allbinary_java") "to_string") " View Name: "))) ((. (require "allbinary_java") "to_string") name)) self "toTransformInfoPropertiesHashMap()")))
  (var labelNode (DomSearchHelper.getNodeNoThrow transformInfoData.LABEL transformInfoChildNodeList))
  (var label (DomNodeHelper.getTextNodesValue labelNode))
  (if (rawequal label nil)
    (do
      (set label name)))
  (var descriptionNode (DomSearchHelper.getNode transformInfoData.DESCRIPTION transformInfoChildNodeList))
  (var description (DomNodeHelper.getTextNodesValue descriptionNode))
  (var objectFileNode (DomSearchHelper.getNode transformInfoData.OBJECTFILENAME transformInfoChildNodeList))
  (var objectFileName (DomNodeHelper.getTextNodeValue objectFileNode))
  (var objectConfigFileNode (DomSearchHelper.getNode transformInfoData.OBJECTCONFIGFILENAME transformInfoChildNodeList))
  (var objectConfigFileName (DomNodeHelper.getTextNodeValue objectConfigFileNode))
  (var templateFileNode (DomSearchHelper.getNode transformInfoData.TEMPLATEFILENAME transformInfoChildNodeList))
  (var templateFileName (DomNodeHelper.getTextNodeValue templateFileNode))
  (var transformInfoProperties (TransformInfoProperties.new name label description objectFileName objectConfigFileName templateFileName))
  transformInfoProperties)
(set TransformInfoPropertiesFactory.getInstance__instance TransformInfoPropertiesFactory.getInstance)
(fn TransformInfoPropertiesFactory.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (TransformInfoPropertiesFactory.getInstance__static))
    (do
      (TransformInfoPropertiesFactory.getInstance__instance ...))))
(set TransformInfoPropertiesFactory.instance_f (TransformInfoPropertiesFactory.new))
TransformInfoPropertiesFactory

