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
;; package org.allbinary.business.user.commerce.money.payment.types
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PaymentTypeUtil {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil" PaymentTypeUtil)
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
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var PaymentGatewaysData (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewaysData"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var FREEBLISKET_PATH_GLOBALS (java_lazy "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CryptFileReader (java_lazy "org.allbinary.logic.control.crypt.file.CryptFileReader"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var TransformInfoObjectConfigData (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var PaymentType (java_lazy "org.allbinary.business.user.commerce.money.payment.types.PaymentType"))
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
(set PaymentTypeUtil.__index PaymentTypeUtil)
(set PaymentTypeUtil.className "PaymentTypeUtil")
(set PaymentTypeUtil.javaClassName "org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil")
(fn PaymentTypeUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.PAYMENTGATEWAYFILEPATHSTRING nil)
    (do
      (set self.PAYMENTGATEWAYFILEPATHSTRING nil)))
  (set self.SHIPPINGMETHODSFILENAME "paymentGatewayTypes.xml")
  (set self.defaultName nil)
  (set self.paymentTypeVector (BasicArrayListD.new)))
(fn PaymentTypeUtil.getInstance []
  PaymentTypeUtil.instance_f)
(fn PaymentTypeUtil._jinit [self]
  (PaymentTypeUtil._init_fields self)
  (var stringBuffer (StringMaker.new))
  (var sep (. (AbPathData.getInstance) "SEPARATOR"))
  (stringBuffer:append sep)
  (stringBuffer:append "generic")
  (stringBuffer:append sep)
  (stringBuffer:append "user")
  (stringBuffer:append sep)
  (stringBuffer:append "commerce")
  (stringBuffer:append sep)
  (stringBuffer:append "money")
  (stringBuffer:append sep)
  (stringBuffer:append "payment")
  (stringBuffer:append sep)
  (stringBuffer:append "gateway")
  (stringBuffer:append sep)
  (set self.PAYMENTGATEWAYFILEPATHSTRING (tostring stringBuffer))
  self)
(fn PaymentTypeUtil.new [...]
  (var self (setmetatable {} PaymentTypeUtil))
  (PaymentTypeUtil._jinit self ...)
  self)
(fn PaymentTypeUtil.add [self paymentType]
  (self.paymentTypeVector:add paymentType)
  (values))
(fn PaymentTypeUtil.get [self paymentTypeString]
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (var size (self.paymentTypeVector:size))
  (for [i 0 (- size 1) &until jf_ret_18]
    (var paymentType (self.paymentTypeVector:get i))
    (if (rawequal (: (: (paymentType:getBasicPaymentType) "getName") "compareTo" paymentTypeString) 0)
      (do
        (set jf_ret_18 true) (set jf_val_18 paymentType))))
  (if jf_ret_18 jf_val_18
    (do
    (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Unknown PaymentType: ") ((. (require "allbinary_java") "to_string") paymentTypeString))) 0)
    (values))))
(fn PaymentTypeUtil.initDefault [self storeName]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PAYMENT"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "initDefault Payment: ") ((. (require "allbinary_java") "to_string") self.defaultName)) self "initDefault")))
  (if (: (StringValidationUtil.getInstance) "isEmpty" self.defaultName)
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (URLGLOBALS.getMainPath))
      (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))
      (stringBuffer:append storeName)
      (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
      (stringBuffer:append self.PAYMENTGATEWAYFILEPATHSTRING)
      (var abPath (AbPath.new (tostring stringBuffer) self.SHIPPINGMETHODSFILENAME))
      (var data (: (CryptFileReader.new (. (TransformInfoObjectConfigData.getInstance) "UNCRYPTED_EXTENSION") (. (TransformInfoObjectConfigData.getInstance) "ENCRYPTED_EXTENSION")) "get" abPath))
      (var document (DomDocumentHelper.create data))
      (var nodeList (document:getElementsByTagName PaymentGatewaysData.NAME))
      (for [index 0 (- (nodeList:getLength) 1)]
        (var node (nodeList:item index))
        (var defaultPaymentGatewayNode (DomSearchHelper.getNode (. (EntryData.getInstance) "DEFAULT") (node:getChildNodes)))
        (var defaultPaymentGatewayNodeValue (DomNodeHelper.getTextNodeValue defaultPaymentGatewayNode))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PAYMENT"))
          (do
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "DefaultPaymentGatewayNodeValue: ") ((. (require "allbinary_java") "to_string") defaultPaymentGatewayNodeValue)) self "initDefault")))
        (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" defaultPaymentGatewayNodeValue)))
          (do
            (set self.defaultName defaultPaymentGatewayNodeValue)))))))
(fn PaymentTypeUtil.getDefault [self storeName]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PAYMENT"))
    (do
      (self.logUtil:putF self.commonStrings.START self "getDefault")))
  (self:initDefault storeName)
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" self.defaultName)))
    (do
      (self:get self.defaultName))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "No Default: ") ((. (require "allbinary_java") "to_string") self.defaultName))) 0)
      (values))))
(fn PaymentTypeUtil.isContain [self paymentType]
  (self.paymentTypeVector:contains paymentType))
(fn PaymentTypeUtil.difference [self a_PaymentTypeVector]
  (var diff (BasicArrayListD.new))
  (var size (self.paymentTypeVector:size))
  (for [i 0 (- size 1)]
    (var paymentType (self.paymentTypeVector:get i))
    (if (not (pick-values 1 (a_PaymentTypeVector:contains paymentType)))
      (do
        (diff:add paymentType))))
  diff)
(set PaymentTypeUtil.instance_f (PaymentTypeUtil.new))
PaymentTypeUtil

