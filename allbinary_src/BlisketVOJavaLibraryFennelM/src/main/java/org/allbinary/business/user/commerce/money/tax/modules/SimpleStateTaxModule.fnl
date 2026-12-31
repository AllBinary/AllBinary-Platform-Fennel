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
;; package org.allbinary.business.user.commerce.money.tax.modules
(var SimpleStateTaxModule {})
(tset package.loaded "org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule" SimpleStateTaxModule)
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
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var StreetAddress (java_lazy "org.allbinary.business.user.address.StreetAddress"))
(var StreetAddressData (java_lazy "org.allbinary.business.user.address.StreetAddressData"))
(var TaxData (java_lazy "org.allbinary.business.user.commerce.money.tax.components.TaxData"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var FREEBLISKET_PATH_GLOBALS (java_lazy "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CryptFileReader (java_lazy "org.allbinary.logic.control.crypt.file.CryptFileReader"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var TransformInfoObjectConfigData (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TaxModuleInterface (require "org.allbinary.business.user.commerce.money.tax.modules.TaxModuleInterface"))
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
(set SimpleStateTaxModule.__index SimpleStateTaxModule)
(set SimpleStateTaxModule.className "SimpleStateTaxModule")
(set SimpleStateTaxModule.javaClassName "org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule")
(set SimpleStateTaxModule.java_implements " TaxModuleInterface ")
(do
  (set SimpleStateTaxModule.java_interfaces (fn []
      [TaxModuleInterface])))
(fn SimpleStateTaxModule._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.streetAddress_pSimpleStateTaxModule nil)
    (do
      (set self.streetAddress_pSimpleStateTaxModule nil)))
  (if (= self.storeFrontInterface_pSimpleStateTaxModule nil)
    (do
      (set self.storeFrontInterface_pSimpleStateTaxModule nil)))
  (set self.ALL_pSimpleStateTaxModule (. (CommonPhoneStrings.getInstance) "STAR"))
  (set self.STATETAXPATH_pSimpleStateTaxModule "/generic/taxes/")
  (set self.STATETAXFILE_pSimpleStateTaxModule "stateTaxation.xml")
  (if (= self.document_pSimpleStateTaxModule nil)
    (do
      (set self.document_pSimpleStateTaxModule nil))))
(fn SimpleStateTaxModule._jinit [self]
  (SimpleStateTaxModule._init_fields self)
  self)
(fn SimpleStateTaxModule.new [...]
  (var self (setmetatable {} SimpleStateTaxModule))
  (SimpleStateTaxModule._jinit self ...)
  self)
(fn SimpleStateTaxModule.getTaxRate [self streetAddress storeFrontInterface]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (set self.streetAddress_pSimpleStateTaxModule streetAddress)
  (set self.storeFrontInterface_pSimpleStateTaxModule storeFrontInterface)
  (var fileAbPath (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getMainPath)) (.. ((. (require "allbinary_java") "to_string") (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH")) (.. ((. (require "allbinary_java") "to_string") (self.storeFrontInterface_pSimpleStateTaxModule:getName)) ((. (require "allbinary_java") "to_string") self.STATETAXPATH_pSimpleStateTaxModule)))) self.STATETAXFILE_pSimpleStateTaxModule))
  (var data (: (CryptFileReader.new (. (TransformInfoObjectConfigData.getInstance) "UNCRYPTED_EXTENSION") (. (TransformInfoObjectConfigData.getInstance) "ENCRYPTED_EXTENSION")) "get" fileAbPath))
  (set self.document_pSimpleStateTaxModule (DomDocumentHelper.create data))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAX"))
    (do
      (self.logUtil:putF (.. "Tax Doc: " ((. (require "allbinary_java") "to_string") (XmlDocumentHelper.toString self.document_pSimpleStateTaxModule))) self "getTaxRate")))
  (var state (self.streetAddress_pSimpleStateTaxModule:getState))
  (var country (self.streetAddress_pSimpleStateTaxModule:getCountry))
  (set state (string.upper state))
  (var nodeList (self.document_pSimpleStateTaxModule:getElementsByTagName TaxData.NAME))
  (for [index 0 (- (nodeList:getLength) 1) &until jf_ret_20]
    (var node (nodeList:item index))
    (var taxNodeChildren (node:getChildNodes))
    (var streetAddressNode (DomSearchHelper.getNode StreetAddressData.NAME taxNodeChildren))
    (var taxableStreetAddress (StreetAddress.new streetAddressNode))
    (var stringValidationUtil (StringValidationUtil.getInstance))
    (if (and (and (not (pick-values 1 (stringValidationUtil:isEmpty country))) (not (pick-values 1 (stringValidationUtil:isEmpty (taxableStreetAddress:getCountry))))) (rawequal (or (or (and (< country (taxableStreetAddress:getCountry)) (- 1)) (and (> country (taxableStreetAddress:getCountry)) 1)) 0) 0))
      (do
        (if (and (and (not (rawequal state nil)) (not (rawequal (taxableStreetAddress:getState) nil))) (rawequal (or (or (and (< state (taxableStreetAddress:getState)) (- 1)) (and (> state (taxableStreetAddress:getState)) 1)) 0) 0))
          (do
            (var rateNode (DomSearchHelper.getNode TaxData.RATE taxNodeChildren))
            (var taxRate (DomNodeHelper.getTextNodeValue rateNode))
            (var taxRateFloat (* (+ taxRate 0.0) 0.01))
            (set jf_ret_20 true) (set jf_val_20 taxRateFloat))))))
  (if jf_ret_20 jf_val_20
    (do
    0)))
(fn SimpleStateTaxModule.isValid [self streetAddress storeFrontInterface]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_23 false)
      (var jf_pack_23 nil)
      (set self.streetAddress_pSimpleStateTaxModule streetAddress)
      (set self.storeFrontInterface_pSimpleStateTaxModule storeFrontInterface)
      (var fileAbPath (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getMainPath)) (.. ((. (require "allbinary_java") "to_string") (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH")) (.. ((. (require "allbinary_java") "to_string") (self.storeFrontInterface_pSimpleStateTaxModule:getName)) ((. (require "allbinary_java") "to_string") self.STATETAXPATH_pSimpleStateTaxModule)))) self.STATETAXFILE_pSimpleStateTaxModule))
      (var data (: (CryptFileReader.new (. (TransformInfoObjectConfigData.getInstance) "UNCRYPTED_EXTENSION") (. (TransformInfoObjectConfigData.getInstance) "ENCRYPTED_EXTENSION")) "get" fileAbPath))
      (set self.document_pSimpleStateTaxModule (DomDocumentHelper.create data))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAX"))
        (do
          (self.logUtil:putF (.. "Tax Doc: " ((. (require "allbinary_java") "to_string") (XmlDocumentHelper.toString self.document_pSimpleStateTaxModule))) self self.commonStrings.IS_VALID)))
      (var country (self.streetAddress_pSimpleStateTaxModule:getCountry))
      (var rootNode (: (self.document_pSimpleStateTaxModule:getElementsByTagName (. (TransformInfoObjectConfigData.getInstance) "NAME")) "item" 0))
      (var nodeList (self.document_pSimpleStateTaxModule:getElementsByTagName TaxData.NAME))
      (for [index 0 (- (nodeList:getLength) 1) &until jf_ret_23]
        (var node (nodeList:item index))
        (var taxNodeChildren (node:getChildNodes))
        (var streetAddressNode (DomSearchHelper.getNode StreetAddressData.NAME taxNodeChildren))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAX"))
          (do
            (var stringBuffer (StringMaker.new))
            (stringBuffer:append "StreetAddress Node: ")
            (stringBuffer:append (streetAddressNode:getNodeName))
            (stringBuffer:append " Value: ")
            (stringBuffer:append (streetAddressNode:getNodeValue))
            (stringBuffer:append " Number Of Children: ")
            (stringBuffer:appendint (: (streetAddressNode:getChildNodes) "getLength"))
            (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.commonStrings.IS_VALID)))
        (var taxableStreetAddress (StreetAddress.new streetAddressNode))
        (var stringValidationUtil (StringValidationUtil.getInstance))
        (if (and (and (not (pick-values 1 (stringValidationUtil:isEmpty country))) (not (pick-values 1 (stringValidationUtil:isEmpty (taxableStreetAddress:getCountry))))) (rawequal (or (or (and (< (taxableStreetAddress:getCountry) self.ALL_pSimpleStateTaxModule) (- 1)) (and (> (taxableStreetAddress:getCountry) self.ALL_pSimpleStateTaxModule) 1)) 0) 0))
          (do
            (do
              (set jf_ret_23 true) (set jf_pack_23 (table.pack "__jreturn" true)))))
        (when (not jf_ret_23)
          (if (and (and (not (pick-values 1 (stringValidationUtil:isEmpty country))) (not (pick-values 1 (stringValidationUtil:isEmpty (taxableStreetAddress:getCountry))))) (rawequal (or (or (and (< country (taxableStreetAddress:getCountry)) (- 1)) (and (> country (taxableStreetAddress:getCountry)) 1)) 0) 0))
            (do
              (var state (self.streetAddress_pSimpleStateTaxModule:getState))
              (if (not (rawequal state nil))
                (do
                  (do
                    (set jf_ret_23 true) (set jf_pack_23 (table.pack "__jreturn" true)))))))))
      (if jf_ret_23 (if jf_pack_23 (table.unpack jf_pack_23 1 jf_pack_23.n))
        (do
        (do
          (values "__jreturn" false)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
            (do
              (self.logUtil:put "Failed to validate" self self.commonStrings.IS_VALID e)))
          (set jf_ret_22 true) (set jf_val_22 false)))))
  (if jf_ret_22 jf_val_22
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
SimpleStateTaxModule

