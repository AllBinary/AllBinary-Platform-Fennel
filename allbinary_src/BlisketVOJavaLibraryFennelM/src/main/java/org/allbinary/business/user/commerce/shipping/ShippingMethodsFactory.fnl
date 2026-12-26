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
(set ShippingMethodsFactory.__index ShippingMethodsFactory)
(set ShippingMethodsFactory.className "ShippingMethodsFactory")
(set ShippingMethodsFactory.javaClassName "org.allbinary.business.user.commerce.shipping.ShippingMethodsFactory")
(fn ShippingMethodsFactory._init_fields [self]
  (if (= self.defaultShippingMethodInterface_pShippingMethodsFactory nil)
    (do
      (set self.defaultShippingMethodInterface_pShippingMethodsFactory nil)))
  (if (= self.document_pShippingMethodsFactory nil)
    (do
      (set self.document_pShippingMethodsFactory nil)))
  (if (= self.shippingVector_pShippingMethodsFactory nil)
    (do
      (set self.shippingVector_pShippingMethodsFactory nil))))
(fn ShippingMethodsFactory._jinit [self abeClientInformation storeFrontInterface]
  (ShippingMethodsFactory._init_fields self)
  (var stringBuffer (StringMaker.new))
  (var sep (. (AbPathData.getInstance) "SEPARATOR"))
  (stringBuffer:append (URLGLOBALS.getMainPath))
  (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))
  (stringBuffer:append (storeFrontInterface:getName))
  (stringBuffer:append sep)
  (stringBuffer:append ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING)
  (var abPath (AbPath.new ((. (require "allbinary_java") "to_string") stringBuffer) ShippingMethodsFactory.SHIPPINGMETHODSFILENAME))
  (var data (: (CryptFileReader.new (. (TransformInfoObjectConfigData.getInstance) "UNCRYPTED_EXTENSION") (. (TransformInfoObjectConfigData.getInstance) "ENCRYPTED_EXTENSION")) "get" abPath))
  (set self.document_pShippingMethodsFactory (DomDocumentHelper.create data))
  (set self.shippingVector_pShippingMethodsFactory (BasicArrayListD.new))
  (var nodeList (self.document_pShippingMethodsFactory:getElementsByTagName ShippingMethodsData.NAME))
  (do
    (var index 0)
    (while (< index (nodeList:getLength))
      (var node (nodeList:item index))
      (var shippingMethodNodeChildren (node:getChildNodes))
      (var shippingMethodNameNode (DomSearchHelper.getNode ShippingMethodData.NAME shippingMethodNodeChildren))
      (var classNameNode (DomSearchHelper.getNode DynamicObjectData.NAME (shippingMethodNameNode:getChildNodes)))
      (var shippingMethodClassName (DomNodeHelper.getTextNodeValue classNameNode))
      (var shippingMethodInterface (: (AbeFactory.getInstance) "getInstance" abeClientInformation shippingMethodClassName))
      (self.shippingVector_pShippingMethodsFactory:add shippingMethodInterface)
      (var defaultShippingMethodNameNode (DomSearchHelper.getNode ShippingMethodData.DEFAULT (shippingMethodNameNode:getChildNodes)))
      (var defaultShippingMethodNameNodeValue (DomNodeHelper.getTextNodeValue defaultShippingMethodNameNode))
      (if (and (not (rawequal defaultShippingMethodNameNodeValue nil)) (rawequal (or (or (and (< defaultShippingMethodNameNodeValue ShippingMethodData.DEFAULT) (- 1)) (and (> defaultShippingMethodNameNodeValue ShippingMethodData.DEFAULT) 1)) 0) 0))
        (do
          (set self.defaultShippingMethodInterface_pShippingMethodsFactory shippingMethodInterface)))
      (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (if (< (self.shippingVector_pShippingMethodsFactory:size) 1)
    (do
      (set self.defaultShippingMethodInterface_pShippingMethodsFactory (BasicWeightShippingModuleView.new))
      (self.shippingVector_pShippingMethodsFactory:add self.defaultShippingMethodInterface_pShippingMethodsFactory)
      (self.shippingVector_pShippingMethodsFactory:add (NoShippingModuleView.new))))
  self)
(fn ShippingMethodsFactory.new [...]
  (var self (setmetatable {} ShippingMethodsFactory))
  (ShippingMethodsFactory._jinit self ...)
  self)
(fn ShippingMethodsFactory.getInstance [self]
  self.shippingVector_pShippingMethodsFactory)
(fn ShippingMethodsFactory.getDefaultInstance [self]
  self.defaultShippingMethodInterface_pShippingMethodsFactory)
(set ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING nil)
(do
  (var stringBuffer (StringMaker.new))
  (var sep (. (AbPathData.getInstance) "SEPARATOR"))
  (stringBuffer:append sep)
  (stringBuffer:append "generic")
  (stringBuffer:append sep)
  (stringBuffer:append "shipping")
  (stringBuffer:append sep)
  (set ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING ((. (require "allbinary_java") "to_string") stringBuffer)))
(set ShippingMethodsFactory.SHIPPINGMETHODSFILENAME "shippingMethods.xml")
ShippingMethodsFactory

