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
(var TransformInfo {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.TransformInfo" TransformInfo)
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
(var Calendar (java_lazy "java.util.Calendar"))
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var FREEBLISKET_PATH_GLOBALS (java_lazy "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var Encoder (java_lazy "org.allbinary.logic.control.crypt.Encoder"))
(var CryptFileReader (java_lazy "org.allbinary.logic.control.crypt.file.CryptFileReader"))
(var OutputTypeData (java_lazy "org.allbinary.logic.io.OutputTypeData"))
(var AbFilePath (java_lazy "org.allbinary.logic.io.path.AbFilePath"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var ServiceClientInformationInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory"))
(var TransformInfoDataData (java_lazy "org.allbinary.logic.visual.transform.info.data.TransformInfoDataData"))
(var TransformInfoObjectConfig (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig"))
(var TransformInfoObjectConfigAndManipulatorFactory (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory"))
(var TransformInfoObjectConfigInterface (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface"))
(var TransformInfoTemplateData (java_lazy "org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData"))
(var TransformInfoObjectData (java_lazy "org.allbinary.logic.visual.transform.info.viewObject.TransformInfoObjectData"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformInfoInterface (require "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoData"))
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
(set TransformInfo.__index TransformInfo)
(set TransformInfo.className "TransformInfo")
(set TransformInfo.javaClassName "org.allbinary.logic.visual.transform.info.TransformInfo")
(set TransformInfo.java_implements " TransformInfoInterface ")
(do
  (set TransformInfo.java_interfaces (fn []
      [TransformInfoInterface])))
(fn TransformInfo._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
  (set self.isChild_f false)
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.storeName nil)
    (do
      (set self.storeName nil)))
  (if (= self.objectFileName nil)
    (do
      (set self.objectFileName nil)))
  (if (= self.anyType nil)
    (do
      (set self.anyType nil)))
  (if (= self.objectConfigFileName nil)
    (do
      (set self.objectConfigFileName nil)))
  (if (= self.objectConfigInterface nil)
    (do
      (set self.objectConfigInterface nil)))
  (if (= self.template nil)
    (do
      (set self.template nil)))
  (if (= self.templateFileName nil)
    (do
      (set self.templateFileName nil)))
  (if (= self.dataFileName nil)
    (do
      (set self.dataFileName nil)))
  (set self.data (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn TransformInfo._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (TransformInfo._new0 self ...)) (= count 1)
    (do
      (TransformInfo._new1 self ...)) (= count 5)
    (do
      (TransformInfo._new5 self ...))
    (do
      (error (.. "No constructor of TransformInfo takes " (.. count " arguments")))
      (values))))
(fn TransformInfo.new [...]
  (var self (setmetatable {} TransformInfo))
  (TransformInfo._jinit self ...)
  self)
(fn TransformInfo._new0 [self]
  (TransformInfo._init_fields self)
  self)
(fn TransformInfo._new1 [self name]
  (TransformInfo._init_fields self)
  (self:setName name)
  self)
(fn TransformInfo._new5 [self name objectFileName objectConfigFileName templateFileName dataFileName]
  (TransformInfo._init_fields self)
  (self:setName name)
  (self:setObjectFile objectFileName)
  (self:setObjectConfigFile objectConfigFileName)
  (self:setTemplateFile templateFileName)
  (self:setDataFile dataFileName)
  self)
(fn TransformInfo.override [self hashMap]
  (var transformInfoData (TransformInfoData.getInstance))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (var aName (hashMap:get transformInfoData.NAME))
  (if (not (pick-values 1 (stringValidationUtil:isEmpty aName)))
    (do
      (set self.name_f aName)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "TransformInfo properties overridden for: ")
      (stringBuffer:append (self:getName))
      (stringBuffer:append "\n properties: ")
      (stringBuffer:append (tostring hashMap))
      (self.logUtil:putF (tostring stringBuffer) self "override(HashMap hashMap)")))
  (var aStoreName (hashMap:get (. (StoreFrontData.getInstance) "NAME")))
  (if (not (pick-values 1 (stringValidationUtil:isEmpty aStoreName)))
    (do
      (set self.storeName aStoreName)))
  (var aObjectFileName (hashMap:get transformInfoData.OBJECTFILENAME))
  (if (not (pick-values 1 (stringValidationUtil:isEmpty aObjectFileName)))
    (do
      (set self.objectFileName aObjectFileName)))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (URLGLOBALS.getMainPath))
  (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))
  (stringBuffer:append self.storeName)
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (var fileAbPath (AbPath.new (tostring stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (var aObject (hashMap:get transformInfoData.OBJECT))
  (if (not (pick-values 1 (stringValidationUtil:isEmpty aObject)))
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "TransformInfo override view Object for: ") ((. (require "allbinary_java") "to_string") (self:getName))) self "override(HashMap hashMap)")))
      (var fileDataString (: (CryptFileReader.new (. (TransformInfoObjectData.getInstance) "UNCRYPTED_EXTENSION") (. (TransformInfoObjectData.getInstance) "ENCRYPTED_EXTENSION")) "get" (AbPath.new (tostring fileAbPath) aObject)))
      (if (not (rawequal fileDataString nil))
        (do
          (set self.anyType fileDataString)))))
  (if (not (pick-values 1 (stringValidationUtil:isEmpty (hashMap:get transformInfoData.OBJECTCONFIG))))
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "TransformInfo override ObjectConfig for: ") ((. (require "allbinary_java") "to_string") (self:getName))) self "override(HashMap hashMap)")))
      (self:setObjectConfig (hashMap:get transformInfoData.OBJECTCONFIG))))
  (var objectConfigFileName (hashMap:get transformInfoData.OBJECTCONFIGFILENAME))
  (if (not (pick-values 1 (stringValidationUtil:isEmpty objectConfigFileName)))
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "TransformInfo override ObjectConfig File for: ") ((. (require "allbinary_java") "to_string") (self:getName))) self "override(HashMap hashMap)")))
      (self:setObjectConfigFile objectConfigFileName)))
  (var type (hashMap:get (. (OutputTypeData.getInstance) "NAME")))
  (if (not (pick-values 1 (stringValidationUtil:isEmpty type)))
    (do
      (if (rawequal (self:getObjectConfigInterface) nil)
        (do
          (self:setObjectConfigInterface (TransformInfoObjectConfig.new self))))
      (: (self:getObjectConfigInterface) "setOutputTypeName" type)))
  (var aTemplateFileName (hashMap:get transformInfoData.TEMPLATEFILENAME))
  (if (not (pick-values 1 (stringValidationUtil:isEmpty aTemplateFileName)))
    (do
      (set self.templateFileName aTemplateFileName)))
  (var aTemplate (hashMap:get transformInfoData.TEMPLATE))
  (if (not (pick-values 1 (stringValidationUtil:isEmpty aTemplate)))
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "TransformInfo override Template for: ") ((. (require "allbinary_java") "to_string") (self:getName))) self "override(HashMap hashMap)")))
      (var fileDataString (: (CryptFileReader.new (. (TransformInfoTemplateData.getInstance) "UNCRYPTED_EXTENSION") (. (TransformInfoTemplateData.getInstance) "ENCRYPTED_EXTENSION")) "get" (AbPath.new (tostring fileAbPath) aTemplate)))
      (if (not (pick-values 1 (stringValidationUtil:isEmpty fileDataString)))
        (do
          (set self.template fileDataString)))))
  (var aDataFileName (hashMap:get transformInfoData.DATAFILENAME))
  (if (not (pick-values 1 (stringValidationUtil:isEmpty aDataFileName)))
    (do
      (set self.dataFileName aDataFileName)))
  (var aData (hashMap:get transformInfoData.DATA))
  (if (not (pick-values 1 (stringValidationUtil:isEmpty aData)))
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "TransformInfo override Data for: ") ((. (require "allbinary_java") "to_string") (self:getName))) self "override(HashMap hashMap)")))
      (var fileDataString (: (CryptFileReader.new (. (TransformInfoDataData.getInstance) "UNCRYPTED_EXTENSION") (. (TransformInfoDataData.getInstance) "ENCRYPTED_EXTENSION")) "get" (AbPath.new (tostring fileAbPath) aData)))
      (if (not (pick-values 1 (stringValidationUtil:isEmpty fileDataString)))
        (do
          (set self.data fileDataString)))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (set stringBuffer (StringMaker.new))
      (stringBuffer:append "Name: ")
      (stringBuffer:append aName)
      (stringBuffer:append "\nTemp Object File: ")
      (stringBuffer:append aObject)
      (stringBuffer:append "\nTemp Object Config File: ")
      (stringBuffer:append (tostring (self:getObjectConfigFilePath)))
      (stringBuffer:append "\nTemp Template File: ")
      (stringBuffer:append aTemplate)
      (stringBuffer:append "\nTemp Data File: ")
      (stringBuffer:append aData)
      (stringBuffer:append "\nStore Name: ")
      (stringBuffer:append aStoreName)
      (stringBuffer:append "\nObjectFile: ")
      (stringBuffer:append (self:getObjectFile))
      (stringBuffer:append "->TransformInfo")
      (self.logUtil:putF (tostring stringBuffer) self "TransformInfoInterface(HashMap)")))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
    (do
      (self.logUtil:putF (self:log) self "override"))))
(fn TransformInfo.log [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Name: ")
  (stringBuffer:append self.name_f)
  (stringBuffer:append "\nObject File: ")
  (stringBuffer:append self.objectFileName)
  (stringBuffer:append "\nObject Config File Path: ")
  (stringBuffer:append (self:getObjectConfigFile))
  (stringBuffer:append "\nTemplate File: ")
  (stringBuffer:append self.templateFileName)
  (stringBuffer:append "\nData File: ")
  (stringBuffer:append self.dataFileName)
  (stringBuffer:append "\nStore Name: ")
  (stringBuffer:append self.storeName)
  (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (stringBuffer:append (self:getObjectFile))
  (stringBuffer:append "->TransformInfo")
  (stringBuffer:append "TransformInfoInterface(HashMap)")
  (tostring stringBuffer))
(fn TransformInfo.setName [self value]
  (set self.name_f value))
(fn TransformInfo.setStoreName [self value]
  (set self.storeName value))
(fn TransformInfo.getStoreName [self]
  self.storeName)
(fn TransformInfo.setObject [self anyType]
  (set self.anyType anyType))
(fn TransformInfo.setObjectFile [self value]
  (set self.objectFileName value))
(fn TransformInfo.setTemplate [self value]
  (set self.template value))
(fn TransformInfo.setTemplateFile [self value]
  (set self.templateFileName value))
(fn TransformInfo.setObjectConfigFileName [self value]
  (set self.objectConfigFileName value))
(fn TransformInfo.setObjectConfigFile [self value]
  (set self.objectConfigFileName value)
  (self:setObjectConfigInterface (: (TransformInfoObjectConfigAndManipulatorFactory.getInstance) "getInstance" self.abeClientInformation self (self:getObjectConfigFilePath)))
  (values))
(fn TransformInfo.setObjectConfig [self value]
  (var document (DomDocumentHelper.create value))
  (self:setObjectConfigInterface (: (TransformInfoObjectConfigAndManipulatorFactory.getInstance) "getInstance" self.abeClientInformation self document))
  (values))
(fn TransformInfo.setDataFile [self value]
  (set self.dataFileName value))
(fn TransformInfo.setData [self value]
  (set self.data value))
(fn TransformInfo.getName [self]
  self.name_f)
(fn TransformInfo.getObject [self]
  self.anyType)
(fn TransformInfo.getObjectFile [self]
  self.objectFileName)
(fn TransformInfo.getTemplate [self]
  self.template)
(fn TransformInfo.getTemplateFile [self]
  self.templateFileName)
(fn TransformInfo.getTemplateFilePath [self]
  (AbFilePath.new (self:getTemplateFile)))
(fn TransformInfo.getObjectConfigFilePath [self]
  (AbFilePath.new (self:getObjectConfigFile)))
(fn TransformInfo.getDataFilePath [self]
  (AbFilePath.new (self:getDataFile)))
(fn TransformInfo.getObjectConfigFile [self]
  self.objectConfigFileName)
(fn TransformInfo.getData [self]
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (var dataFileString (self:getDataFile))
  (if (not (pick-values 1 (stringValidationUtil:isEmpty dataFileString)))
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      (var fileData (: (CryptFileReader.new (. (TransformInfoDataData.getInstance) "UNCRYPTED_EXTENSION") (. (TransformInfoDataData.getInstance) "ENCRYPTED_EXTENSION")) "get" (self:getDataFilePath)))
      (if (not (pick-values 1 (stringValidationUtil:isEmpty self.data)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Data File overriding existing data: ") ((. (require "allbinary_java") "to_string") (self:getDataFilePath))) self "getData()")))))
      (set self.data fileData))))
      (if (not try_ok)
        (do
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
            (do
              (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "Could Not Load Data from: ") ((. (require "allbinary_java") "to_string") (self:getDataFile))) self "getData()" e)))))))
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (pick-values 1 (stringValidationUtil:isEmpty self.data)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Data: ") ((. (require "allbinary_java") "to_string") (XmlDocumentHelper.toString (DomDocumentHelper.create self.data)))) self "getData()"))))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
            (do
              (var stringBuffer (StringMaker.new))
              (stringBuffer:append "Name: ")
              (stringBuffer:append self.name_f)
              (stringBuffer:append "\nEmpty Data For: ")
              (stringBuffer:append dataFileString)
              (stringBuffer:append "\nPath: ")
              (stringBuffer:append (: (self:getDataFilePath) "toFileSystemString"))
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
                (do
                  (self.logUtil:putF (tostring stringBuffer) self "getData()"))))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "Could Not Preview Data: ") ((. (require "allbinary_java") "to_string") self.data)) self "getData()" e)))))
  self.data)
(fn TransformInfo.getDataDocument [self]
  (var localData (self:getData))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (stringValidationUtil:isEmpty localData)
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:putF "No Data So Creating New Document" self "getDataDocument()")))
      (DomDocumentHelper.create))
    (do
      (var document (DomDocumentHelper.create localData))
      document)))
(fn TransformInfo.getDataFile [self]
  self.dataFileName)
(fn TransformInfo.toHashMap [self]
  (var transformInfoData (TransformInfoData.getInstance))
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put transformInfoData.NAME self.name_f)
  (hashMap:put (. (StoreFrontData.getInstance) "NAME") self.storeName)
  (hashMap:put transformInfoData.OBJECTFILENAME self.objectFileName)
  (hashMap:put transformInfoData.OBJECT self.anyType)
  (hashMap:put transformInfoData.OBJECTCONFIGFILENAME (self:getObjectConfigFile))
  (hashMap:put transformInfoData.OBJECTCONFIG (Encoder.encode [(string.byte (tostring (self:getObjectConfigInterface)) 1 (- 1))]))
  (hashMap:put transformInfoData.TEMPLATEFILENAME self.templateFileName)
  (hashMap:put transformInfoData.TEMPLATE self.template)
  (hashMap:put transformInfoData.DATAFILENAME self.dataFileName)
  (hashMap:put transformInfoData.DATA (Encoder.encode [(string.byte self.data 1 (- 1))]))
  (var calendar (Calendar.getInstance))
  (var time (tostring (tostring (calendar:getTimeInMillis))))
  (hashMap:put (. (EntryData.getInstance) "LASTMODIFIED") time)
  hashMap)
(fn TransformInfo.toVector [self]
  (var vector (BasicArrayListD.new))
  (vector:add self.name_f)
  (vector:add self.storeName)
  (vector:add self.objectFileName)
  (vector:add self.anyType)
  (vector:add (self:getObjectConfigFile))
  (vector:add (Encoder.encode [(string.byte (tostring (self:getObjectConfigInterface)) 1 (- 1))]))
  (vector:add self.templateFileName)
  (vector:add self.template)
  (vector:add self.dataFileName)
  (vector:add (Encoder.encode [(string.byte self.data 1 (- 1))]))
  (var calendar (Calendar.getInstance))
  (var time (tostring (tostring (calendar:getTimeInMillis))))
  (vector:add time)
  (vector:add time)
  vector)
(fn TransformInfo.getKey [self]
  (self:getName))
(fn TransformInfo.setChild [self]
  (set self.isChild_f true))
(fn TransformInfo.isChild [self]
  self.isChild_f)
(fn TransformInfo.getObjectConfigInterface [self]
  self.objectConfigInterface)
(fn TransformInfo.setObjectConfigInterface [self objectConfigInterface]
  (set self.objectConfigInterface objectConfigInterface))
TransformInfo

