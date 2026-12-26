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
(var TransformInfoDomNode {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.TransformInfoDomNode" TransformInfoDomNode)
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
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var Attr (java_lazy "org.w3c.dom.Attr"))
(var NamedNodeMap (java_lazy "org.w3c.dom.NamedNodeMap"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformInfo (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfo"))
(var TransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoData"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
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
(set TransformInfoDomNode.__index TransformInfoDomNode)
(set TransformInfoDomNode.className "TransformInfoDomNode")
(set TransformInfoDomNode.javaClassName "org.allbinary.logic.visual.transform.info.TransformInfoDomNode")
(fn TransformInfoDomNode._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.transformInfoInterface_pTransformInfoDomNode nil)
    (do
      (set self.transformInfoInterface_pTransformInfoDomNode nil)))
  (if (= self.mappedName_pTransformInfoDomNode nil)
    (do
      (set self.mappedName_pTransformInfoDomNode nil))))
(fn TransformInfoDomNode._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (TransformInfoDomNode._new1 self ...)) (= count 2)
    (do
      (TransformInfoDomNode._new2 self ...))
    (do
      (error (.. "No constructor of TransformInfoDomNode takes " (.. count " arguments")))
      (values))))
(fn TransformInfoDomNode.new [...]
  (var self (setmetatable {} TransformInfoDomNode))
  (TransformInfoDomNode._jinit self ...)
  self)
(fn TransformInfoDomNode._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "Node")))
    (do
      (TransformInfoDomNode._new1_1 self ...))
    (do
      (TransformInfoDomNode._new1_2 self ...))))
(fn TransformInfoDomNode._new2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (java_is java_a1 "TransformInfoInterface"))) (or (= java_a2 nil) (= (type java_a2) "string")))
    (do
      (TransformInfoDomNode._new2_1 self ...))
    (do
      (TransformInfoDomNode._new2_2 self ...))))
(fn TransformInfoDomNode._new1_1 [self node]
  (TransformInfoDomNode._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "Constructing TransformInfo From TransformInfoDomNode: " ((. (require "allbinary_java") "to_string") (node:getNodeName))) self "TransformInfoDomNode(Node node)")))
  (var transformInfoData (TransformInfoData.getInstance))
  (var attributes (node:getAttributes))
  (var attrNode (attributes:getNamedItem transformInfoData.NAME))
  (var name (attrNode:getValue))
  (var nodeList (node:getChildNodes))
  (if (> (nodeList:getLength) 1)
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Constructing Complete TransformInfo Node For: ")
          (stringBuffer:append name)
          (stringBuffer:append " with ")
          (stringBuffer:appendint (nodeList:getLength))
          (stringBuffer:append " children")
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "TransformInfoObjectConfigComponent(Node node)")))
      (var objectFileNameNode (DomSearchHelper.getNode transformInfoData.OBJECTFILENAME nodeList))
      (var objectFileName (DomNodeHelper.getTextNodeValue objectFileNameNode))
      (var objectConfigFileNameNode (DomSearchHelper.getNode transformInfoData.OBJECTCONFIGFILENAME nodeList))
      (var objectConfigFileName (DomNodeHelper.getTextNodeValue objectConfigFileNameNode))
      (var templateFileNameNode (DomSearchHelper.getNode transformInfoData.TEMPLATEFILENAME nodeList))
      (var templateFileName (DomNodeHelper.getTextNodeValue templateFileNameNode))
      (var dataFileNameNode (DomSearchHelper.getNode transformInfoData.DATAFILENAME nodeList))
      (var dataFileName (DomNodeHelper.getTextNodeValue dataFileNameNode))
      (set self.transformInfoInterface_pTransformInfoDomNode (TransformInfo.new name objectFileName objectConfigFileName templateFileName dataFileName)))
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Constructing Partial TransformInfo Node For: ")
          (stringBuffer:append name)
          (stringBuffer:append " with ")
          (stringBuffer:appendint (nodeList:getLength))
          (stringBuffer:append " children")
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "TransformInfoObjectConfigComponent(Node node)")))
      (set self.transformInfoInterface_pTransformInfoDomNode (TransformInfo.new name))))
  (var templateAttrNode (attributes:getNamedItem transformInfoData.MAPPED))
  (if (not (rawequal templateAttrNode nil))
    (do
      (set self.mappedName_pTransformInfoDomNode (templateAttrNode:getValue)))
    (do
      (set self.mappedName_pTransformInfoDomNode (: (self:getTransformInfoInterface) "getName"))))
  self)
(fn TransformInfoDomNode._new1_2 [self transformInfoInterface]
  (TransformInfoDomNode._init_fields self)
  (set self.transformInfoInterface_pTransformInfoDomNode transformInfoInterface)
  (set self.mappedName_pTransformInfoDomNode (transformInfoInterface:getName))
  self)
(fn TransformInfoDomNode._new2_1 [self transformInfoInterface mappedName]
  (TransformInfoDomNode._init_fields self)
  (set self.transformInfoInterface_pTransformInfoDomNode transformInfoInterface)
  (set self.mappedName_pTransformInfoDomNode mappedName)
  self)
(fn TransformInfoDomNode._new2_2 [self name mappedName]
  (TransformInfoDomNode._init_fields self)
  (set self.transformInfoInterface_pTransformInfoDomNode (TransformInfo.new name))
  (set self.mappedName_pTransformInfoDomNode mappedName)
  self)
(fn TransformInfoDomNode.getTransformInfoInterface [self]
  self.transformInfoInterface_pTransformInfoDomNode)
(fn TransformInfoDomNode.getMappedName [self]
  self.mappedName_pTransformInfoDomNode)
(fn TransformInfoDomNode.getReplaceKey [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "<transform:component name=\"")
  (stringBuffer:append "body")
  (stringBuffer:append "\"/>")
  (var key ((. (require "allbinary_java") "to_string") stringBuffer))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "Component Key: " ((. (require "allbinary_java") "to_string") key)) self "getReplaceKey()")))
  key)
TransformInfoDomNode

