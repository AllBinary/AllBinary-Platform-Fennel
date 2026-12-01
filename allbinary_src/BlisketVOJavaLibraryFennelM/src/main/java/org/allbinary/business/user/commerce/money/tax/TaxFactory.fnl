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
;; package org.allbinary.business.user.commerce.money.tax
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TaxFactory {})
(tset package.loaded "org.allbinary.business.user.commerce.money.tax.TaxFactory" TaxFactory)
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
(var DynamicObjectData (java_lazy "org.allbinary.business.DynamicObjectData"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var TaxData (java_lazy "org.allbinary.business.user.commerce.money.tax.components.TaxData"))
(var SimpleStateTaxModule (java_lazy "org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule"))
(var TaxModuleInterface (java_lazy "org.allbinary.business.user.commerce.money.tax.modules.TaxModuleInterface"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var FREEBLISKET_PATH_GLOBALS (java_lazy "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CryptFileReader (java_lazy "org.allbinary.logic.control.crypt.file.CryptFileReader"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeFactory (java_lazy "org.allbinary.logic.system.loader.AbeFactory"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var TransformInfoObjectConfigData (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set TaxFactory.__index TaxFactory)
(set TaxFactory.className "TaxFactory")
(set TaxFactory.javaClassName "org.allbinary.business.user.commerce.money.tax.TaxFactory")
(fn TaxFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.TAXATIONFILENAME "taxationMethod.xml"))
(fn TaxFactory.getInstance []
  TaxFactory.instance_f)
(set TaxFactory.getInstance__static TaxFactory.getInstance)
(fn TaxFactory._jinit [self]
  (TaxFactory._init_fields self)
  self)
(fn TaxFactory.new [...]
  (var self (setmetatable {} TaxFactory))
  (TaxFactory._jinit self ...)
  self)
(fn TaxFactory.getInstance [self abeClientInformation storeFrontInterface]
  (var jf_ret_18 false)
  (var jf_pack_18 nil)
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (URLGLOBALS.getMainPath))
  (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))
  (stringBuffer:append (storeFrontInterface:getName))
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (stringBuffer:append "generic")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (stringBuffer:append "taxes")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (var abPath (AbPath.new (tostring stringBuffer) self.TAXATIONFILENAME))
  (var transformInfoObjectConfigData (TransformInfoObjectConfigData.getInstance))
  (var data (: (CryptFileReader.new transformInfoObjectConfigData.UNCRYPTED_EXTENSION transformInfoObjectConfigData.ENCRYPTED_EXTENSION) "get" abPath))
  (var document (DomDocumentHelper.create data))
  (var taxNameNodeList (document:getElementsByTagName TaxData.NAME))
  (for [index 0 (- (taxNameNodeList:getLength) 1) &until jf_ret_18]
    (var node (taxNameNodeList:item index))
    (var nodeList (node:getChildNodes))
    (if (not (rawequal nodeList nil))
      (do
        (var classNameNode (DomSearchHelper.getNode DynamicObjectData.NAME nodeList))
        (if (not (rawequal classNameNode nil))
          (do
            (var className (DomNodeHelper.getTextNodeValue classNameNode))
            (set jf_ret_18 true) (set jf_pack_18 (table.pack (: (AbeFactory.getInstance) "getInstance" abeClientInformation className))))
          (do
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAX"))
              (do
                (self.logUtil:putF "Class Node Null" self self.commonStrings.GET_INSTANCE))))))
      (do
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAX"))
          (do
            (self.logUtil:putF "Tax Name Node Node Children" self self.commonStrings.GET_INSTANCE))))))
  (if jf_ret_18 (if jf_pack_18 (table.unpack jf_pack_18 1 jf_pack_18.n))
    (do
    (SimpleStateTaxModule.new))))
(set TaxFactory.getInstance__instance TaxFactory.getInstance)
(fn TaxFactory.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (TaxFactory.getInstance__static))
    (do
      (TaxFactory.getInstance__instance ...))))
(set TaxFactory.instance_f (TaxFactory.new))
TaxFactory

