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
(var PaymentTypeUtil {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil" PaymentTypeUtil)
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
(set PaymentTypeUtil.__index PaymentTypeUtil)
(set PaymentTypeUtil.className "PaymentTypeUtil")
(set PaymentTypeUtil.javaClassName "org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil")
(fn PaymentTypeUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pPaymentTypeUtil (CommonStrings.getInstance))
  (if (= self.PAYMENTGATEWAYFILEPATHSTRING_pPaymentTypeUtil nil)
    (do
      (set self.PAYMENTGATEWAYFILEPATHSTRING_pPaymentTypeUtil nil)))
  (set self.SHIPPINGMETHODSFILENAME_pPaymentTypeUtil "paymentGatewayTypes.xml")
  (set self.defaultName_pPaymentTypeUtil nil)
  (set self.paymentTypeVector_pPaymentTypeUtil (BasicArrayListD.new)))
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
  (set self.PAYMENTGATEWAYFILEPATHSTRING_pPaymentTypeUtil ((. (require "allbinary_java") "to_string") stringBuffer))
  self)
(fn PaymentTypeUtil.new [...]
  (var self (setmetatable {} PaymentTypeUtil))
  (PaymentTypeUtil._jinit self ...)
  self)
(fn PaymentTypeUtil.add [self paymentType]
  (self.paymentTypeVector_pPaymentTypeUtil:add paymentType)
  (values))
(fn PaymentTypeUtil.get [self paymentTypeString]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (var size (self.paymentTypeVector_pPaymentTypeUtil:size))
  (for [i 0 (- size 1) &until jf_ret_25]
    (var paymentType (self.paymentTypeVector_pPaymentTypeUtil:get i))
    (if (rawequal (or (or (and (< (: (paymentType:getBasicPaymentType) "getName") paymentTypeString) (- 1)) (and (> (: (paymentType:getBasicPaymentType) "getName") paymentTypeString) 1)) 0) 0)
      (do
        (set jf_ret_25 true) (set jf_val_25 paymentType))))
  (if jf_ret_25 jf_val_25
    (do
    (error ((. (require "java.lang.Exception") "new") (.. "Unknown PaymentType: " ((. (require "allbinary_java") "to_string") paymentTypeString))) 0)
    (values))))
(fn PaymentTypeUtil.initDefault [self storeName]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PAYMENT"))
    (do
      (self.logUtil:putF (.. "initDefault Payment: " ((. (require "allbinary_java") "to_string") self.defaultName_pPaymentTypeUtil)) self "initDefault")))
  (if (: (StringValidationUtil.getInstance) "isEmpty" self.defaultName_pPaymentTypeUtil)
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (URLGLOBALS.getMainPath))
      (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))
      (stringBuffer:append storeName)
      (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
      (stringBuffer:append self.PAYMENTGATEWAYFILEPATHSTRING_pPaymentTypeUtil)
      (var abPath (AbPath.new ((. (require "allbinary_java") "to_string") stringBuffer) self.SHIPPINGMETHODSFILENAME_pPaymentTypeUtil))
      (var data (: (CryptFileReader.new (. (TransformInfoObjectConfigData.getInstance) "UNCRYPTED_EXTENSION") (. (TransformInfoObjectConfigData.getInstance) "ENCRYPTED_EXTENSION")) "get" abPath))
      (var document (DomDocumentHelper.create data))
      (var nodeList (document:getElementsByTagName PaymentGatewaysData.NAME))
      (for [index 0 (- (nodeList:getLength) 1)]
        (var node (nodeList:item index))
        (var defaultPaymentGatewayNode (DomSearchHelper.getNode (. (EntryData.getInstance) "DEFAULT") (node:getChildNodes)))
        (var defaultPaymentGatewayNodeValue (DomNodeHelper.getTextNodeValue defaultPaymentGatewayNode))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PAYMENT"))
          (do
            (self.logUtil:putF (.. "DefaultPaymentGatewayNodeValue: " ((. (require "allbinary_java") "to_string") defaultPaymentGatewayNodeValue)) self "initDefault")))
        (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" defaultPaymentGatewayNodeValue)))
          (do
            (set self.defaultName_pPaymentTypeUtil defaultPaymentGatewayNodeValue)))))))
(fn PaymentTypeUtil.getDefault [self storeName]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PAYMENT"))
    (do
      (self.logUtil:putF self.commonStrings_pPaymentTypeUtil.START self "getDefault")))
  (self:initDefault storeName)
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" self.defaultName_pPaymentTypeUtil)))
    (do
      (self:get self.defaultName_pPaymentTypeUtil))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. "No Default: " ((. (require "allbinary_java") "to_string") self.defaultName_pPaymentTypeUtil))) 0)
      (values))))
(fn PaymentTypeUtil.isContain [self paymentType]
  (self.paymentTypeVector_pPaymentTypeUtil:contains paymentType))
(fn PaymentTypeUtil.difference [self a_PaymentTypeVector]
  (var diff (BasicArrayListD.new))
  (var size (self.paymentTypeVector_pPaymentTypeUtil:size))
  (for [i 0 (- size 1)]
    (var paymentType (self.paymentTypeVector_pPaymentTypeUtil:get i))
    (if (not (pick-values 1 (a_PaymentTypeVector:contains paymentType)))
      (do
        (diff:add paymentType))))
  diff)
(set PaymentTypeUtil.instance_f (PaymentTypeUtil.new))
PaymentTypeUtil

