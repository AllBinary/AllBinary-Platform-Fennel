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
;; package org.allbinary.business.user.commerce.shipping
(var ShippingMethodsFactory {})
(tset package.loaded "org.allbinary.business.user.commerce.shipping.ShippingMethodsFactory" ShippingMethodsFactory)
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
(var DynamicObjectData (java_lazy "org.allbinary.business.DynamicObjectData"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var BasicWeightShippingModuleView (java_lazy "org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModuleView"))
(var NoShippingModuleView (java_lazy "org.allbinary.business.user.commerce.shipping.modules.NoShippingModuleView"))
(var ShippingInterface (java_lazy "org.allbinary.business.user.commerce.shipping.modules.ShippingInterface"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var FREEBLISKET_PATH_GLOBALS (java_lazy "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var CryptFileReader (java_lazy "org.allbinary.logic.control.crypt.file.CryptFileReader"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeFactory (java_lazy "org.allbinary.logic.system.loader.AbeFactory"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var TransformInfoObjectConfigData (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var ShippingMethodData (java_lazy "org.allbinary.business.user.commerce.shipping.ShippingMethodData"))
(var ShippingMethodsData (java_lazy "org.allbinary.business.user.commerce.shipping.ShippingMethodsData"))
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
(set ShippingMethodsFactory.__index ShippingMethodsFactory)
(set ShippingMethodsFactory.className "ShippingMethodsFactory")
(set ShippingMethodsFactory.javaClassName "org.allbinary.business.user.commerce.shipping.ShippingMethodsFactory")
(fn ShippingMethodsFactory._init_fields [self]
  (if (= self.defaultShippingMethodInterface nil)
    (do
      (set self.defaultShippingMethodInterface nil)))
  (if (= self.document nil)
    (do
      (set self.document nil)))
  (if (= self.shippingVector nil)
    (do
      (set self.shippingVector nil))))
(fn ShippingMethodsFactory._jinit [self abeClientInformation storeFrontInterface]
  (ShippingMethodsFactory._init_fields self)
  (var stringBuffer (StringMaker.new))
  (var sep (. (AbPathData.getInstance) "SEPARATOR"))
  (stringBuffer:append (URLGLOBALS.getMainPath))
  (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))
  (stringBuffer:append (storeFrontInterface:getName))
  (stringBuffer:append sep)
  (stringBuffer:append ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING)
  (var abPath (AbPath.new (tostring stringBuffer) ShippingMethodsFactory.SHIPPINGMETHODSFILENAME))
  (var data (: (CryptFileReader.new (. (TransformInfoObjectConfigData.getInstance) "UNCRYPTED_EXTENSION") (. (TransformInfoObjectConfigData.getInstance) "ENCRYPTED_EXTENSION")) "get" abPath))
  (set self.document (DomDocumentHelper.create data))
  (set self.shippingVector (BasicArrayListD.new))
  (var nodeList (self.document:getElementsByTagName ShippingMethodsData.NAME))
  (for [index 0 (- (nodeList:getLength) 1)]
    (var node (nodeList:item index))
    (var shippingMethodNodeChildren (node:getChildNodes))
    (var shippingMethodNameNode (DomSearchHelper.getNode ShippingMethodData.NAME shippingMethodNodeChildren))
    (var classNameNode (DomSearchHelper.getNode DynamicObjectData.NAME (shippingMethodNameNode:getChildNodes)))
    (var shippingMethodClassName (DomNodeHelper.getTextNodeValue classNameNode))
    (var shippingMethodInterface (: (AbeFactory.getInstance) "getInstance" abeClientInformation shippingMethodClassName))
    (self.shippingVector:add shippingMethodInterface)
    (var defaultShippingMethodNameNode (DomSearchHelper.getNode ShippingMethodData.DEFAULT (shippingMethodNameNode:getChildNodes)))
    (var defaultShippingMethodNameNodeValue (DomNodeHelper.getTextNodeValue defaultShippingMethodNameNode))
    (if (and (not (rawequal defaultShippingMethodNameNodeValue nil)) (rawequal (or (or (and (< defaultShippingMethodNameNodeValue ShippingMethodData.DEFAULT) (- 1)) (and (> defaultShippingMethodNameNodeValue ShippingMethodData.DEFAULT) 1)) 0) 0))
      (do
        (set self.defaultShippingMethodInterface shippingMethodInterface))))
  (if (< (self.shippingVector:size) 1)
    (do
      (set self.defaultShippingMethodInterface (BasicWeightShippingModuleView.new))
      (self.shippingVector:add self.defaultShippingMethodInterface)
      (self.shippingVector:add (NoShippingModuleView.new))))
  self)
(fn ShippingMethodsFactory.new [...]
  (var self (setmetatable {} ShippingMethodsFactory))
  (ShippingMethodsFactory._jinit self ...)
  self)
(fn ShippingMethodsFactory.getInstance [self]
  self.shippingVector)
(fn ShippingMethodsFactory.getDefaultInstance [self]
  self.defaultShippingMethodInterface)
(set ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING nil)
(do
  (var stringBuffer (StringMaker.new))
  (var sep (. (AbPathData.getInstance) "SEPARATOR"))
  (stringBuffer:append sep)
  (stringBuffer:append "generic")
  (stringBuffer:append sep)
  (stringBuffer:append "shipping")
  (stringBuffer:append sep)
  (set ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING (tostring stringBuffer)))
(set ShippingMethodsFactory.SHIPPINGMETHODSFILENAME "shippingMethods.xml")
ShippingMethodsFactory

