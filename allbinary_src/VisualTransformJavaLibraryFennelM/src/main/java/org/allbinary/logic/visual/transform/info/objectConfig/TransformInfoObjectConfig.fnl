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
;; package org.allbinary.logic.visual.transform.info.objectConfig
(var TransformInfoObjectConfig {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig" TransformInfoObjectConfig)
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
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var InputOutputTypeData (java_lazy "org.allbinary.logic.io.InputOutputTypeData"))
(var OutputTypeData (java_lazy "org.allbinary.logic.io.OutputTypeData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var TransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoData"))
(var TransformInfoDomNode (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoDomNode"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TransformInfosData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfosData"))
(var XslData (java_lazy "org.allbinary.logic.visual.transform.template.XslData"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Attr (java_lazy "org.w3c.dom.Attr"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var NamedNodeMap (java_lazy "org.w3c.dom.NamedNodeMap"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformInfoObjectConfigInterface (require "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface"))
(var TransformInfoObjectConfigData (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData"))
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
(set TransformInfoObjectConfig.__index TransformInfoObjectConfig)
(set TransformInfoObjectConfig.className "TransformInfoObjectConfig")
(set TransformInfoObjectConfig.javaClassName "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig")
(set TransformInfoObjectConfig.java_implements " TransformInfoObjectConfigInterface ")
(do
  (set TransformInfoObjectConfig.java_interfaces (fn []
      [TransformInfoObjectConfigInterface])))
(fn TransformInfoObjectConfig._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.ownerTransformInfoInterface nil)
    (do
      (set self.ownerTransformInfoInterface nil)))
  (if (= self.document nil)
    (do
      (set self.document nil)))
  (if (= self.outputTypeName nil)
    (do
      (set self.outputTypeName nil))))
(fn TransformInfoObjectConfig._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (TransformInfoObjectConfig._new1 self ...)) (= count 2)
    (do
      (TransformInfoObjectConfig._new2 self ...)) (= count 3)
    (do
      (TransformInfoObjectConfig._new3 self ...))
    (do
      (error (.. "No constructor of TransformInfoObjectConfig takes " (.. count " arguments")))
      (values))))
(fn TransformInfoObjectConfig.new [...]
  (var self (setmetatable {} TransformInfoObjectConfig))
  (TransformInfoObjectConfig._jinit self ...)
  self)
(fn TransformInfoObjectConfig._new1 [self transformInfoInterface]
  (TransformInfoObjectConfig._init_fields self)
  (set self.ownerTransformInfoInterface transformInfoInterface)
  (self:createDocument)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "TransformInfo: ")
      (if (not (rawequal self.ownerTransformInfoInterface nil))
        (do
          (stringBuffer:append (self.ownerTransformInfoInterface:getName)))
        (do
          (stringBuffer:append "No Owner!?#@")))
      (stringBuffer:append "\nConstructed with document: ")
      (stringBuffer:append (tostring self))
      (self.logUtil:putF (tostring stringBuffer) self "Constructor(TransformInfoInterface)")))
  self)
(fn TransformInfoObjectConfig._new2 [self transformInfoInterface document]
  (TransformInfoObjectConfig._init_fields self)
  (set self.ownerTransformInfoInterface transformInfoInterface)
  (set self.document document)
  (var node (DomSearchHelper.getNodeNoThrow (. (OutputTypeData.getInstance) "NAME") (: (self:getRootNode) "getChildNodes")))
  (if (not (rawequal node nil))
    (do
      (self:setOutputTypeName (DomNodeHelper.getTextNodeValue node))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "TransformInfo: ")
      (if (not (rawequal self.ownerTransformInfoInterface nil))
        (do
          (stringBuffer:append (self.ownerTransformInfoInterface:getName)))
        (do
          (stringBuffer:append "No Owner!?#@")))
      (stringBuffer:append "\nConstructed with document: ")
      (stringBuffer:append (tostring self))
      (self.logUtil:putF (tostring stringBuffer) self "Constructor(TransformInfoInterface, Document)")))
  self)
(fn TransformInfoObjectConfig._new3 [self transformInfoInterface name type]
  (TransformInfoObjectConfig._init_fields self)
  (set self.ownerTransformInfoInterface transformInfoInterface)
  (self:createDocument)
  (var configNameAttr (self.document:createAttribute (. (TransformInfoObjectConfigData.getInstance) "NAME")))
  (configNameAttr:setValue name)
  (var objectConfigNode (: (self.document:getElementsByTagName (. (TransformInfoObjectConfigData.getInstance) "NAME")) "item" 0))
  (objectConfigNode:appendChild configNameAttr)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "TransformInfo: ")
      (if (not (rawequal self.ownerTransformInfoInterface nil))
        (do
          (stringBuffer:append (self.ownerTransformInfoInterface:getName)))
        (do
          (stringBuffer:append "No Owner!?#@")))
      (stringBuffer:append "\nConstructed with document: ")
      (stringBuffer:append (tostring self))
      (self.logUtil:putF (tostring stringBuffer) self "Constructor(TransformInfoInterface, name, type)")))
  self)
(fn TransformInfoObjectConfig.createDocument [self]
  (set self.document (DomDocumentHelper.create))
  (var objectConfigNode (self.document:createElement (. (TransformInfoObjectConfigData.getInstance) "NAME")))
  (self.document:appendChild objectConfigNode)
  (values))
(fn TransformInfoObjectConfig.getTransformInfoInterface [self]
  self.ownerTransformInfoInterface)
(fn TransformInfoObjectConfig.toXmlDoc [self]
  self.document)
(fn TransformInfoObjectConfig.setDocument [self document]
  (set self.document document))
(fn TransformInfoObjectConfig.containsView [self transformInfoInterface]
  (var jf_ret_26 false)
  (var jf_val_26 nil)
  (var objectConfigNode (: (self.document:getElementsByTagName (. (TransformInfoObjectConfigData.getInstance) "NAME")) "item" 0))
  (var viewNodeList (objectConfigNode:getChildNodes))
  (var numberOfViews (viewNodeList:getLength))
  (for [index 0 (- numberOfViews 1) &until jf_ret_26]
    (var viewNode (viewNodeList:item index))
    (var viewAttributes (viewNode:getAttributes))
    (var attrNode (viewAttributes:getNamedItem (. (TransformInfoData.getInstance) "NAME")))
    (if (rawequal (: (transformInfoInterface:getName) "compareTo" (attrNode:getValue)) 0)
      (do
        (set jf_ret_26 true) (set jf_val_26 true))))
  (if jf_ret_26 jf_val_26
    (do
    false)))
(fn TransformInfoObjectConfig.getTemplateAttributes [self]
  (var componentNode (: (self.document:getElementsByTagName (. (TransformInfoObjectConfigData.getInstance) "NAME")) "item" 0))
  (componentNode:getAttributes))
(fn TransformInfoObjectConfig.getName [self]
  (var attrNode (: (self:getTemplateAttributes) "getNamedItem" (. (TransformInfoObjectConfigData.getInstance) "NAME")))
  (attrNode:getValue))
(fn TransformInfoObjectConfig.setName [self name]
  (var attrNode (: (self:getTemplateAttributes) "getNamedItem" (. (TransformInfoObjectConfigData.getInstance) "NAME")))
  (attrNode:setValue name)
  (values))
(fn TransformInfoObjectConfig.getNodeVector [self nodeName]
  (var componentsNodeList (self.document:getElementsByTagName nodeName))
  (if (and (not (rawequal componentsNodeList nil)) (> (componentsNodeList:getLength) 0))
    (do
      (var viewNodeVector (DomSearchHelper.getAllNodes (. (TransformInfoData.getInstance) "NAME") (: (componentsNodeList:item 0) "getChildNodes")))
      (var numberOfViews (viewNodeVector:size))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Number Of ")
          (stringBuffer:append nodeName)
          (stringBuffer:append " Nodes: ")
          (stringBuffer:appendint numberOfViews)
          (self.logUtil:putF (tostring stringBuffer) self "getNodeVector(nodename)")))
      viewNodeVector)
    (do
      (BasicArrayListD.new))))
(fn TransformInfoObjectConfig.getTransformDomNodes_j1 [self nodeName]
  (var viewVector (BasicArrayListD.new))
  (var viewNodeVector (self:getNodeVector nodeName))
  (var size (viewNodeVector:size))
  (for [index 0 (- size 1)]
    (var viewNode (viewNodeVector:get index))
    (viewVector:add (TransformInfoDomNode.new viewNode)))
  viewVector)
(fn TransformInfoObjectConfig.getTransforms_j1 [self nodeName]
  (var viewVector (BasicArrayListD.new))
  (var viewNodeVector (self:getNodeVector nodeName))
  (var size (viewNodeVector:size))
  (for [index 0 (- size 1)]
    (var viewNode (viewNodeVector:get index))
    (viewVector:add (: (TransformInfoDomNode.new viewNode) "getTransformInfoInterface")))
  viewVector)
(fn TransformInfoObjectConfig.getTransformsGroup [self group]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Started: ") ((. (require "allbinary_java") "to_string") group)) self "getTransformsGroup()")))
  (var viewVector (BasicArrayListD.new))
  (var GROUP (. (TransformInfosData.getInstance) "GROUP"))
  (var componentsNodeList (self.document:getElementsByTagName GROUP))
  (if (and (not (rawequal componentsNodeList nil)) (> (componentsNodeList:getLength) 0))
    (do
      (var componentsNode (componentsNodeList:item 0))
      (var length_jf (componentsNodeList:getLength))
      (var jf_brk_37 false)
      (for [index 0 (- length_jf 1) &until jf_brk_37]
        (var node (componentsNodeList:item index))
        (var attributes (node:getAttributes))
        (var attrNode (attributes:getNamedItem GROUP))
        (var value (attrNode:getValue))
        (if (rawequal (or (or (and (< value group) (- 1)) (and (> value group) 1)) 0) 0)
          (do
            (set componentsNode node)
            (set jf_brk_37 true))))
      (var viewNodeVector (DomSearchHelper.getAllNodes (. (TransformInfoData.getInstance) "NAME") (componentsNode:getChildNodes)))
      (var numberOfViews (viewNodeVector:size))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Number Of Nodes: ") ((. (require "allbinary_java") "to_string") numberOfViews)) self "getTransformsGroup()")))
      (var size (viewNodeVector:size))
      (for [index 0 (- size 1)]
        (var viewNode (viewNodeVector:get index))
        (viewVector:add (TransformInfoDomNode.new viewNode))))
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (if (rawequal componentsNodeList nil)
            (do
              (self.logUtil:putF "Number Of Nodes: NULL" self "getTransformsGroup()"))
            (do
              (self.logUtil:putF "Number Of Nodes: 0" self "getTransformsGroup()")))))))
  viewVector)
(fn TransformInfoObjectConfig.getTransformDomNodes_j0 [self]
  (self:getTransformDomNodes (. (TransformInfosData.getInstance) "GROUP")))
(fn TransformInfoObjectConfig.getTransformDomNodes [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getTransformDomNodes_j1 ...))
    (do
      (if (= count 0)
        (do
          (self:getTransformDomNodes_j0 ...))
        (do
          (error (.. "No method getTransformDomNodes takes " (.. count " arguments")))
          (values))))))
(set TransformInfoObjectConfig.getTransformDomNodes__jdispatcher TransformInfoObjectConfig.getTransformDomNodes)
(fn TransformInfoObjectConfig.getTransforms_j0 [self]
  (self:getTransforms (. (TransformInfosData.getInstance) "NAME")))
(fn TransformInfoObjectConfig.getTransforms [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getTransforms_j1 ...))
    (do
      (if (= count 0)
        (do
          (self:getTransforms_j0 ...))
        (do
          (error (.. "No method getTransforms takes " (.. count " arguments")))
          (values))))))
(set TransformInfoObjectConfig.getTransforms__jdispatcher TransformInfoObjectConfig.getTransforms)
(fn TransformInfoObjectConfig.getGroupTransforms [self]
  (self:getTransforms (. (TransformInfosData.getInstance) "GROUP")))
(fn TransformInfoObjectConfig.getParentTransforms [self]
  (self:getTransforms (. (TransformInfoData.getInstance) "PARENT")))
(fn TransformInfoObjectConfig.getRootNode [self]
  (: (self.document:getElementsByTagName (. (TransformInfoObjectConfigData.getInstance) "NAME")) "item" 0))
(fn TransformInfoObjectConfig.setOutputTypeName [self outputTypeName]
  (set self.outputTypeName outputTypeName))
(fn TransformInfoObjectConfig.getOutputTypeName [self]
  self.outputTypeName)
(fn TransformInfoObjectConfig.getInputOutputTypeName [self]
  (var node (DomSearchHelper.getNode (. (InputOutputTypeData.getInstance) "NAME") (: (self:getRootNode) "getChildNodes")))
  (DomNodeHelper.getTextNodeValue node))
(fn TransformInfoObjectConfig.getInputOutputTypeFile [self]
  (var node (DomSearchHelper.getNode (. (InputOutputTypeData.getInstance) "FILE") (: (self:getRootNode) "getChildNodes")))
  (DomNodeHelper.getTextNodeValue node))
(fn TransformInfoObjectConfig.getImportUriPath [self]
  (var node (DomSearchHelper.getNode (. (XslData.getInstance) "ROOT_IMPORT_URI") (: (self:getRootNode) "getChildNodes")))
  (DomNodeHelper.getTextNodeValue node))
(fn TransformInfoObjectConfig.toString [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal self.document nil))
        (do
          (do
            (values "__jreturn" (XmlDocumentHelper.toString self.document))))
        (do
          (do
            (values "__jreturn" nil)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:putF "DOM Document error" self self.commonStrings.TOSTRING)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (set TransformInfoObjectConfig.__tostring (fn [self]
      (self:toString))))
TransformInfoObjectConfig

