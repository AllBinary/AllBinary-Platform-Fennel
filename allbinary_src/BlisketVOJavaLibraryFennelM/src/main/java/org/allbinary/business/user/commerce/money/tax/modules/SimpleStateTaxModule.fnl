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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var SimpleStateTaxModule {})
(tset package.loaded "org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule" SimpleStateTaxModule)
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
  (if (= self.streetAddress nil)
    (do
      (set self.streetAddress nil)))
  (if (= self.storeFrontInterface nil)
    (do
      (set self.storeFrontInterface nil)))
  (set self.ALL (. (CommonPhoneStrings.getInstance) "STAR"))
  (set self.STATETAXPATH "/generic/taxes/")
  (set self.STATETAXFILE "stateTaxation.xml")
  (if (= self.document nil)
    (do
      (set self.document nil))))
(fn SimpleStateTaxModule._jinit [self]
  (SimpleStateTaxModule._init_fields self)
  self)
(fn SimpleStateTaxModule.new [...]
  (var self (setmetatable {} SimpleStateTaxModule))
  (SimpleStateTaxModule._jinit self ...)
  self)
(fn SimpleStateTaxModule.getTaxRate [self streetAddress storeFrontInterface]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (set self.streetAddress streetAddress)
  (set self.storeFrontInterface storeFrontInterface)
  (var fileAbPath (AbPath.new (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (+ (URLGLOBALS.getMainPath) (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))) ((. (require "allbinary_java") "to_string") (self.storeFrontInterface:getName)))) ((. (require "allbinary_java") "to_string") self.STATETAXPATH)) self.STATETAXFILE))
  (var data (: (CryptFileReader.new (. (TransformInfoObjectConfigData.getInstance) "UNCRYPTED_EXTENSION") (. (TransformInfoObjectConfigData.getInstance) "ENCRYPTED_EXTENSION")) "get" fileAbPath))
  (set self.document (DomDocumentHelper.create data))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAX"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Tax Doc: ") ((. (require "allbinary_java") "to_string") (XmlDocumentHelper.toString self.document))) self "getTaxRate")))
  (var state (self.streetAddress:getState))
  (var country (self.streetAddress:getCountry))
  (set state (string.upper state))
  (var nodeList (self.document:getElementsByTagName TaxData.NAME))
  (for [index 0 (- (nodeList:getLength) 1) &until jf_ret_13]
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
            (set jf_ret_13 true) (set jf_val_13 taxRateFloat))))))
  (if jf_ret_13 jf_val_13
    (do
    0)))
(fn SimpleStateTaxModule.isValid [self streetAddress storeFrontInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_16 false)
      (var jf_pack_16 nil)
      (set self.streetAddress streetAddress)
      (set self.storeFrontInterface storeFrontInterface)
      (var fileAbPath (AbPath.new (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (+ (URLGLOBALS.getMainPath) (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))) ((. (require "allbinary_java") "to_string") (self.storeFrontInterface:getName)))) ((. (require "allbinary_java") "to_string") self.STATETAXPATH)) self.STATETAXFILE))
      (var data (: (CryptFileReader.new (. (TransformInfoObjectConfigData.getInstance) "UNCRYPTED_EXTENSION") (. (TransformInfoObjectConfigData.getInstance) "ENCRYPTED_EXTENSION")) "get" fileAbPath))
      (set self.document (DomDocumentHelper.create data))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAX"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Tax Doc: ") ((. (require "allbinary_java") "to_string") (XmlDocumentHelper.toString self.document))) self self.commonStrings.IS_VALID)))
      (var country (self.streetAddress:getCountry))
      (var rootNode (: (self.document:getElementsByTagName (. (TransformInfoObjectConfigData.getInstance) "NAME")) "item" 0))
      (var nodeList (self.document:getElementsByTagName TaxData.NAME))
      (for [index 0 (- (nodeList:getLength) 1) &until jf_ret_16]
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
            (stringBuffer:appendint (java_int (: (streetAddressNode:getChildNodes) "getLength")))
            (self.logUtil:putF (tostring stringBuffer) self self.commonStrings.IS_VALID)))
        (var taxableStreetAddress (StreetAddress.new streetAddressNode))
        (var stringValidationUtil (StringValidationUtil.getInstance))
        (if (and (and (not (pick-values 1 (stringValidationUtil:isEmpty country))) (not (pick-values 1 (stringValidationUtil:isEmpty (taxableStreetAddress:getCountry))))) (rawequal (: (taxableStreetAddress:getCountry) "compareTo" self.ALL) 0))
          (do
            (do
              (set jf_ret_16 true) (set jf_pack_16 (table.pack "__jreturn" true)))))
        (when (not jf_ret_16)
          (if (and (and (not (pick-values 1 (stringValidationUtil:isEmpty country))) (not (pick-values 1 (stringValidationUtil:isEmpty (taxableStreetAddress:getCountry))))) (rawequal (or (or (and (< country (taxableStreetAddress:getCountry)) (- 1)) (and (> country (taxableStreetAddress:getCountry)) 1)) 0) 0))
            (do
              (var state (self.streetAddress:getState))
              (if (not (rawequal state nil))
                (do
                  (do
                    (set jf_ret_16 true) (set jf_pack_16 (table.pack "__jreturn" true)))))))))
      (if jf_ret_16 (if jf_pack_16 (table.unpack jf_pack_16 1 jf_pack_16.n))
        (do
        (do
          (values "__jreturn" false)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put "Failed to validate" self self.commonStrings.IS_VALID e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
SimpleStateTaxModule

