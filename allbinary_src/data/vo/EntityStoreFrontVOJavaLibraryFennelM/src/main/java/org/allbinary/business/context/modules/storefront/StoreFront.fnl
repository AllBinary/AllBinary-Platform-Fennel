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
;; package org.allbinary.business.context.modules.storefront
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var StoreFront {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.StoreFront" StoreFront)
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
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var ContextConfiguration (java_lazy "org.allbinary.business.context.configuration.ContextConfiguration"))
(var ContextConfigurationDomDocumentMapping (java_lazy "org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping"))
(var ContextConfigurationInterface (java_lazy "org.allbinary.business.context.configuration.ContextConfigurationInterface"))
(var ContextConfigurationInterfaceFactory (java_lazy "org.allbinary.business.context.configuration.ContextConfigurationInterfaceFactory"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var FREEBLISKET_PATH_GLOBALS (java_lazy "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var RequestParams (java_lazy "org.allbinary.logic.communication.http.request.RequestParams"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FileUtil (java_lazy "org.allbinary.logic.io.file.FileUtil"))
(var Directory (java_lazy "org.allbinary.logic.io.file.directory.Directory"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var AbPathUtil (java_lazy "org.allbinary.logic.io.path.AbPathUtil"))
(var SpecialCharacterUtil (java_lazy "org.allbinary.logic.string.SpecialCharacterUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var Replace (java_lazy "org.allbinary.logic.string.regex.replace.Replace"))
(var Tokenizer (java_lazy "org.allbinary.logic.string.tokens.Tokenizer"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StringEscapeUtils (java_lazy "org.apache.commons.lang3.StringEscapeUtils"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var StoreFrontInterface (require "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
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
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_14]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_14 true) (set jf_val_14 true))))))
          (if jf_ret_14 jf_val_14
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (var class class)
  (while (and (not jf_ret_16) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_16 true) (set jf_val_16 true)))
    (when (not jf_ret_16)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_16 true) (set jf_val_16 true)))
      (when (not jf_ret_16)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_16 true) (set jf_val_16 true))))))
        (when (not jf_ret_16)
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
  (if jf_ret_16 jf_val_16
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
(set StoreFront.__index StoreFront)
(set StoreFront.className "StoreFront")
(set StoreFront.javaClassName "org.allbinary.business.context.modules.storefront.StoreFront")
(set StoreFront.java_implements " StoreFrontInterface ")
(do
  (set StoreFront.java_interfaces (fn []
      [StoreFrontInterface])))
(fn StoreFront._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.directory (Directory.getInstance))
  (set self.stringUtil (StringUtil.getInstance))
  (set self.abPathUtil (AbPathUtil.getInstance))
  (set self.name_f self.stringUtil.EMPTY_STRING)
  (set self.basketName self.stringUtil.EMPTY_STRING)
  (set self.homeHostName self.stringUtil.EMPTY_STRING)
  (set self.homeHostNamePath self.abPathUtil.NO_ABPATH)
  (set self.hostName self.stringUtil.EMPTY_STRING)
  (set self.hostNamePath self.abPathUtil.NO_ABPATH)
  (set self.testHomeHostName self.stringUtil.EMPTY_STRING)
  (set self.testHomeHostNamePath self.abPathUtil.NO_ABPATH)
  (set self.testHostName self.stringUtil.EMPTY_STRING)
  (set self.testHostNamePath self.abPathUtil.NO_ABPATH)
  (set self.imagePath self.abPathUtil.NO_ABPATH)
  (set self.staticPath self.abPathUtil.NO_ABPATH)
  (set self.categoryPath self.abPathUtil.NO_ABPATH)
  (set self.inventoryControl self.stringUtil.EMPTY_STRING)
  (if (= self.contextConfigurationInterface nil)
    (do
      (set self.contextConfigurationInterface nil)))
  (set self.subStores self.stringUtil.EMPTY_STRING)
  (set self.tagLocation self.stringUtil.EMPTY_STRING)
  (set self.packageLocation self.stringUtil.EMPTY_STRING)
  (set self.ftp self.stringUtil.EMPTY_STRING)
  (set self.ftpPath self.abPathUtil.NO_ABPATH)
  (set self.ftpUserName self.stringUtil.EMPTY_STRING)
  (set self.ftpPassword self.stringUtil.EMPTY_STRING)
  (set self.testFtp self.stringUtil.EMPTY_STRING)
  (set self.testFtpPath self.abPathUtil.NO_ABPATH)
  (set self.testFtpUserName self.stringUtil.EMPTY_STRING)
  (set self.testFtpPassword self.stringUtil.EMPTY_STRING)
  (set self.timeCreated self.stringUtil.EMPTY_STRING)
  (set self.lastModified self.stringUtil.EMPTY_STRING)
  (set self.MINCHAR 0)
  (set self.MINSTORENAMELENGTH 1)
  (set self.MAXCHAR 255)
  (set self.EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.ONE_EMPTY_STRING_ARRAY (. (StringUtil.getInstance) "ONE_EMPTY_STRING_ARRAY")))
(fn StoreFront._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (StoreFront._new0 self ...)) (= count 1)
    (do
      (StoreFront._new1 self ...))
    (do
      (error (.. "No constructor of StoreFront takes " (.. count " arguments")))
      (values))))
(fn StoreFront.new [...]
  (var self (setmetatable {} StoreFront))
  (StoreFront._jinit self ...)
  self)
(fn StoreFront._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "HttpServletRequest")))
    (do
      (StoreFront._new1_1 self ...))
    (do
      (StoreFront._new1_2 self ...))))
(fn StoreFront._new0 [self]
  (StoreFront._init_fields self)
  (set self.contextConfigurationInterface (ContextConfiguration.new))
  self)
(fn StoreFront._new1_1 [self request]
  (StoreFront._init_fields self)
  (self:getFormData (: (RequestParams.new request) "toHashMap"))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
    (do
      (self.logUtil:putF "TWB- needs update for adding and updating context configuration - currently defaults to admin context config" self "StoreFront")))
  (self:setContextConfigurationInterface (: (ContextConfigurationInterfaceFactory.getInstance) "getInstance" "Admin"))
  self)
(fn StoreFront._new1_2 [self hashMap]
  (StoreFront._init_fields self)
  (self:getFormData hashMap)
  (var domDocumentString (hashMap:get (. (StoreFrontData.getInstance) "CONFIGURATION")))
  (if (rawequal domDocumentString nil)
    (do
      (var document (DomDocumentHelper.create domDocumentString))
      (self:setContextConfigurationInterface (: (ContextConfigurationInterfaceFactory.getInstance) "getInstance" document))))
  self)
(fn StoreFront.isColumn [self columnName]
  (if (or (rawequal (or (or (and (< columnName (. (StoreFrontData.getInstance) "NAME")) (- 1)) (and (> columnName (. (StoreFrontData.getInstance) "NAME")) 1)) 0) 0) (rawequal (or (or (and (< columnName UserData.MAINEMAIL) (- 1)) (and (> columnName UserData.MAINEMAIL) 1)) 0) 0))
    (do
      true)
    (do
      false)))
(fn StoreFront.createPath_j2 [self key hashMap]
  (AbPath.new (self:create self.EMPTY_STRING key hashMap) (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn StoreFront.createPath_j3 [self append key hashMap]
  (AbPath.new (self:create append key hashMap) (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn StoreFront.createPath [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:createPath_j2 ...))
    (do
      (if (= count 3)
        (do
          (self:createPath_j3 ...))
        (do
          (error (.. "No method createPath takes " (.. count " arguments")))
          (values))))))
(set StoreFront.createPath__jdispatcher StoreFront.createPath)
(fn StoreFront.get [self key hashMap]
  (self:create self.EMPTY_STRING key hashMap))
(fn StoreFront.create [self append key hashMap]
  (var path (hashMap:get key))
  (if (: (StringValidationUtil.getInstance) "isEmpty" path)
    (do
      self.EMPTY_STRING)
    (do
      (if (self:isColumn path)
        (do
          (.. ((. (require "allbinary_java") "to_string") (hashMap:get path)) ((. (require "allbinary_java") "to_string") append)))
        (do
          path)))))
(fn StoreFront.getFormData [self storeHashMap]
  (var storeFrontData (StoreFrontData.getInstance))
  (set self.name_f (storeHashMap:get storeFrontData.NAME))
  (set self.basketName (storeHashMap:get storeFrontData.NAME))
  (set self.homeHostName (storeHashMap:get storeFrontData.HOMEHOSTNAME))
  (set self.homeHostNamePath (self:createPath storeFrontData.HOMEHOSTNAMEPATH storeHashMap))
  (set self.hostName (storeHashMap:get storeFrontData.HOSTNAME))
  (set self.hostNamePath (self:createPath storeFrontData.HOSTNAMEPATH storeHashMap))
  (set self.testHomeHostName (storeHashMap:get storeFrontData.TESTHOMEHOSTNAME))
  (set self.testHomeHostNamePath (self:createPath storeFrontData.TESTHOMEHOSTNAMEPATH storeHashMap))
  (set self.testHostName (storeHashMap:get storeFrontData.TESTHOSTNAME))
  (set self.testHostNamePath (self:createPath storeFrontData.TESTHOSTNAMEPATH storeHashMap))
  (set self.imagePath (self:createPath StoreFront.RESOURCES storeFrontData.IMAGEPATH storeHashMap))
  (set self.staticPath (self:createPath (.. ((. (require "allbinary_java") "to_string") " Products") ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR"))) storeFrontData.STATICPATH storeHashMap))
  (set self.categoryPath (self:createPath StoreFront.RESOURCES storeFrontData.CATEGORYPATH storeHashMap))
  (set self.inventoryControl (storeHashMap:get storeFrontData.INVENTORYCONTROL))
  (set self.subStores (storeHashMap:get storeFrontData.SUBSTORES))
  (set self.tagLocation (storeHashMap:get storeFrontData.TAGLOCATION))
  (set self.packageLocation (storeHashMap:get storeFrontData.PACKAGELOCATION))
  (set self.ftp (storeHashMap:get storeFrontData.FTP))
  (set self.ftpPath (self:createPath storeFrontData.FTPPATH storeHashMap))
  (set self.ftpUserName (storeHashMap:get storeFrontData.FTPUSERNAME))
  (set self.ftpPassword (storeHashMap:get storeFrontData.FTPPASSWORD))
  (set self.testFtp (storeHashMap:get storeFrontData.TESTFTP))
  (set self.testFtpPath (self:createPath storeFrontData.TESTFTPPATH storeHashMap))
  (set self.testFtpUserName (storeHashMap:get storeFrontData.TESTFTPUSERNAME))
  (set self.testFtpPassword (storeHashMap:get storeFrontData.TESTFTPPASSWORD))
  (set self.timeCreated (storeHashMap:get (. (EntryData.getInstance) "TIMECREATED")))
  (set self.lastModified (storeHashMap:get (. (EntryData.getInstance) "LASTMODIFIED"))))
(fn StoreFront.isNameValid [self]
  (var jf_ret_38 false)
  (var jf_val_38 nil)
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" self.name_f self.MINSTORENAMELENGTH self.MAXCHAR)))
    (do
      (set jf_ret_38 true) (set jf_val_38 false))
    (do
      (var isEscapedCharactersContained false)
      (var storeNameEscaped (StringEscapeUtils.escapeHtml3 self.name_f))
      (if (not (rawequal (or (or (and (< self.name_f storeNameEscaped) (- 1)) (and (> self.name_f storeNameEscaped) 1)) 0) 0))
        (do
          (set isEscapedCharactersContained true)))
      (var stringValidationUtil (StringValidationUtil.getInstance))
      (var isSpacesContained false)
      (if (stringValidationUtil:containsSpaces self.name_f)
        (do
          (set isSpacesContained true)))
      (if (or isSpacesContained isEscapedCharactersContained)
        (do
          (var hashMap (SpecialCharacterUtil.getHashMap))
          (hashMap:put [(. (CommonSeps.getInstance) "SPACE")] self.ONE_EMPTY_STRING_ARRAY)
          (set self.name_f (: (Replace.new hashMap) "all" self.name_f))))))
  (if jf_ret_38 jf_val_38
    (do
    true)))
(fn StoreFront.isValid [self]
  (var valid true)
  (set valid (self:isNameValid))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.basketName self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.homeHostName self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired (tostring self.homeHostNamePath) self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.hostName self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired (tostring self.hostNamePath) self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testHomeHostName self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired (tostring self.testHomeHostNamePath) self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testHostName self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired (tostring self.testHostNamePath) self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired (tostring self.imagePath) self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired (tostring self.staticPath) self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired (tostring self.categoryPath) self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.inventoryControl self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.subStores self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.tagLocation self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.packageLocation self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.ftp self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired (tostring self.ftpPath) self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.ftpUserName self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.ftpPassword self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testFtp self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired (tostring self.testFtpPath) self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testFtpUserName self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testFtpPassword self.MINCHAR self.MAXCHAR)))
    (do
      (set valid false)))
  (if (rawequal valid true)
    (do
      true)
    (do
      false)))
(fn StoreFront.nameValidationInfo [self]
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.name_f self.MINCHAR self.MAXCHAR)))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Name is invalid. Must be < ")
      (stringBuffer:appendint self.MAXCHAR)
      (stringBuffer:append " and > 0 characters.<br>")
      (tostring stringBuffer))
    (do
      self.EMPTY_STRING)))
(fn StoreFront.validationInfo [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringValidationUtil (StringValidationUtil.getInstance))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (self:nameValidationInfo))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.basketName self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append "Basket name is invalid. Must be < ")
          (stringBuffer:appendint self.MAXCHAR)
          (stringBuffer:append " and > 0 characters.<br>")))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.homeHostName self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append "Home host name is invalid. Must be < ")
          (stringBuffer:appendint self.MAXCHAR)
          (stringBuffer:append " and > 0 characters.<br>")))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired (tostring self.homeHostNamePath) self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append "Home host name path is invalid. Must be < ")
          (stringBuffer:appendint self.MAXCHAR)
          (stringBuffer:append " and > 0 characters.<br>")))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.hostName self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append "Host name is invalid. Must be < ")
          (stringBuffer:appendint self.MAXCHAR)
          (stringBuffer:append " and > 0 characters.<br>")))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired (tostring self.hostNamePath) self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append "Host name path is invalid. Must be < ")
          (stringBuffer:appendint self.MAXCHAR)
          (stringBuffer:append " and > 0 characters.<br>")))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testHomeHostName self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Test home host name is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired (tostring self.testHomeHostNamePath) self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Test home host name path is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testHostName self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Test host name is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired (tostring self.testHostNamePath) self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Test host name path is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired (tostring self.imagePath) self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Image path is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired (tostring self.staticPath) self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Static path is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired (tostring self.categoryPath) self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Category path is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.inventoryControl self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Inventory control is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.subStores self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Sub stores is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.tagLocation self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Tag location is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.packageLocation self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Package location is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.ftp self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Ftp is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired (tostring self.ftpPath) self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Ftp path is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.ftpUserName self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Ftp username is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.ftpPassword self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Ftp password is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testFtp self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Test ftp is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired (tostring self.testFtpPath) self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Test ftp Path is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testFtpUserName self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Test ftp username is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testFtpPassword self.MINCHAR self.MAXCHAR)))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Test ftp password is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXCHAR))) ((. (require "allbinary_java") "to_string") " and > 0 characters.<br>")))))
      (do
        (values "__jreturn" (tostring stringBuffer))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put "Failed to generate validation error info" self "validationInfo()" e)))
      "Error Validating Form")
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn StoreFront.getTestHtmlPath [self]
  (+ (URLGLOBALS.getTestHtmlPath) (self:getCurrentHostNamePath)))
(fn StoreFront.getCurrentHostName [self]
  (var location self.EMPTY_STRING)
  (if (URLGLOBALS.isTestingMode)
    (do
      (set location (self:getTestHostName)))
    (do
      (set location (self:getHostName))))
  location)
(fn StoreFront.getCurrentHostNamePath [self]
  (var location self.EMPTY_STRING)
  (if (URLGLOBALS.isTestingMode)
    (do
      (set location (self:getTestHostNamePath)))
    (do
      (set location (self:getHostNamePath))))
  location)
(fn StoreFront.getCurrentHomeHostName [self]
  (var location self.EMPTY_STRING)
  (if (URLGLOBALS.isTestingMode)
    (do
      (set location (self:getTestHomeHostName)))
    (do
      (set location (self:getHomeHostName))))
  location)
(fn StoreFront.getCurrentHomeHostNamePath [self]
  (var location self.EMPTY_STRING)
  (if (URLGLOBALS.isTestingMode)
    (do
      (set location (self:getTestHomeHostNamePath)))
    (do
      (set location (self:getHomeHostNamePath))))
  location)
(fn StoreFront.getName [self]
  self.name_f)
(fn StoreFront.getBasketName [self]
  self.basketName)
(fn StoreFront.getHomeHostName [self]
  self.homeHostName)
(fn StoreFront.getHomeHostNamePath [self]
  (tostring self.homeHostNamePath))
(fn StoreFront.getHostName [self]
  self.hostName)
(fn StoreFront.getHostNamePath [self]
  (tostring self.hostNamePath))
(fn StoreFront.getTestHomeHostName [self]
  self.testHomeHostName)
(fn StoreFront.getTestHomeHostNamePath [self]
  (tostring self.testHomeHostNamePath))
(fn StoreFront.getTestHostName [self]
  self.testHostName)
(fn StoreFront.getTestHostNamePath [self]
  (tostring self.testHostNamePath))
(fn StoreFront.getStaticPath [self]
  (tostring self.staticPath))
(fn StoreFront.getCategoryPath [self]
  (tostring self.categoryPath))
(fn StoreFront.getInventoryControl [self]
  self.inventoryControl)
(fn StoreFront.getSubStores [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var tokenizer (Tokenizer.new (. (CommonSeps.getInstance) "SEMICOLON")))
      (var subStoreVector (tokenizer:getTokensFromString self.subStores (BasicArrayListD.new)))
      (do
        (values "__jreturn" subStoreVector)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn StoreFront.getTagLocation [self]
  self.tagLocation)
(fn StoreFront.getPackageLocation_j0 [self]
  self.packageLocation)
(fn StoreFront.getFtp [self]
  self.ftp)
(fn StoreFront.getFtpUserName [self]
  self.ftpUserName)
(fn StoreFront.getFtpPassword [self]
  self.ftpPassword)
(fn StoreFront.getTestFtp [self]
  self.testFtp)
(fn StoreFront.getTestFtpUserName [self]
  self.testFtpUserName)
(fn StoreFront.getTestFtpPassword [self]
  self.testFtpPassword)
(fn StoreFront.getFtpPath [self]
  (tostring self.ftpPath))
(fn StoreFront.getTestFtpPath [self]
  (tostring self.testFtpPath))
(fn StoreFront.getTimeCreated [self]
  self.timeCreated)
(fn StoreFront.getLastModified [self]
  self.lastModified)
(fn StoreFront.setName [self value]
  (set self.name_f value))
(fn StoreFront.setBasketName [self value]
  (set self.basketName value))
(fn StoreFront.setHomeHostName [self value]
  (set self.homeHostName value))
(fn StoreFront.setHomeHostNamePath [self value]
  (set self.homeHostNamePath (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setHostName [self value]
  (set self.hostName value))
(fn StoreFront.setHostNamePath [self value]
  (set self.hostNamePath (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setTestHomeHostName [self value]
  (set self.testHomeHostName value))
(fn StoreFront.setTestHomeHostNamePath [self value]
  (set self.testHomeHostNamePath (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setTestHostName [self value]
  (set self.testHostName value))
(fn StoreFront.setTestHostNamePath [self value]
  (set self.testHostNamePath (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setImagePath [self value]
  (set self.imagePath (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setStaticPath [self value]
  (set self.staticPath (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setCategoryPath [self value]
  (set self.categoryPath (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setSubStores [self value]
  (set self.subStores value))
(fn StoreFront.setTagLocation [self value]
  (set self.tagLocation value))
(fn StoreFront.setPackageLocation [self value]
  (set self.packageLocation value))
(fn StoreFront.setInventoryControl [self value]
  (set self.inventoryControl value))
(fn StoreFront.getPackageLocation_j1 [self value]
  (set self.packageLocation value))
(fn StoreFront.getPackageLocation [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:getPackageLocation_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:getPackageLocation_j1 ...))
        (do
          (error (.. "No method getPackageLocation takes " (.. count " arguments")))
          (values))))))
(set StoreFront.getPackageLocation__jdispatcher StoreFront.getPackageLocation)
(fn StoreFront.setFtp [self value]
  (set self.ftp value))
(fn StoreFront.setFtpUserName [self value]
  (set self.ftpUserName value))
(fn StoreFront.setFtpPassword [self value]
  (set self.ftpPassword value))
(fn StoreFront.setTestFtp [self value]
  (set self.testFtp value))
(fn StoreFront.setTestFtpUserName [self value]
  (set self.testFtpUserName value))
(fn StoreFront.setTestFtpPassword [self value]
  (set self.testFtpPassword value))
(fn StoreFront.setTimeCreated [self value]
  (set self.timeCreated value))
(fn StoreFront.setLastModified [self value]
  (set self.lastModified value))
(fn StoreFront.setFtpPath [self value]
  (set self.ftpPath (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setTestFtpPath [self value]
  (set self.testFtpPath (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.createDirectories [self]
  (var storeAbPath (AbPath.new (+ (URLGLOBALS.getWebappPath) (self:getCurrentHomeHostNamePath)) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (if (not (pick-values 1 (self.directory:create storeAbPath)))
    (do
      false)
    (do
      (if (not (pick-values 1 (self.directory:create (AbPath.new (+ storeAbPath (self:getCategoryPath)) (. (StringUtil.getInstance) "EMPTY_STRING")))))
        (do
          false)
        (do
          (if (not (pick-values 1 (self.directory:create (AbPath.new (+ storeAbPath (self:getStaticPath)) (. (StringUtil.getInstance) "EMPTY_STRING")))))
            (do
              false)
            (do
              true)))))))
(fn StoreFront.install [self current total]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (pick-values 1 (self:createDirectories)))
        (do
          (error ((. (require "java.lang.Exception") "new") "Unable to create store directories") 0)))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append (URLGLOBALS.getMainPath))
      (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))
      (var viewPath (tostring stringBuffer))
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append viewPath)
      (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "INSTALLPATH"))
      (var fromDirectoryAbPath (AbPath.new (tostring stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append viewPath)
      (stringBuffer:append "special")
      (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
      (var fromSpecialDirectoryAbPath (AbPath.new (tostring stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append viewPath)
      (stringBuffer:append (self:getName))
      (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
      (var toDirectoryAbPath (AbPath.new (tostring stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
      (if (rawequal current 0)
        (do
          (if (not (pick-values 1 (self.directory:create toDirectoryAbPath)))
            (do
              (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Unable to create store view directory: ") ((. (require "allbinary_java") "to_string") (tostring toDirectoryAbPath)))) 0)))))
      (var viewTotal (java_idiv (* total 85) 100))
      (var installTotal (java_idiv (* total 93) 100))
      (if (< current viewTotal)
        (do
          (var file (AbFile.createAbFileFromAbPath fromSpecialDirectoryAbPath))
          (if (file:isDirectory)
            (do
              (var halfViewTotal (java_idiv viewTotal 2))
              (if (< current halfViewTotal)
                (do
                  (self:installViews fromSpecialDirectoryAbPath toDirectoryAbPath current halfViewTotal)) (< current viewTotal)
                (do
                  (self:installViews fromDirectoryAbPath toDirectoryAbPath (- current halfViewTotal) (- viewTotal halfViewTotal)))))
            (do
              (self:installViews fromDirectoryAbPath toDirectoryAbPath current viewTotal)))) (< current installTotal)
        (do
          (self:installResources fromDirectoryAbPath (- current viewTotal) (- installTotal viewTotal)))
        (do
          (self:installMedia fromDirectoryAbPath (- current installTotal) (- total installTotal)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "install()" e)))
      (error e 0))))
(fn StoreFront.installViews [self fromDirectoryAbPath toDirectoryAbPath current total]
  (: (FileUtil.getInstance) "copyDirectoryPortion" fromDirectoryAbPath toDirectoryAbPath true false current total)
  (values))
(fn StoreFront.installResources [self fromDirectoryAbPath current total]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (tostring fromDirectoryAbPath))
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (stringBuffer:append "Resources")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (var installCategoryAbPath (AbPath.new (tostring stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append (URLGLOBALS.getMainPath))
  (stringBuffer:append (self:getCurrentHomeHostNamePath))
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (stringBuffer:append (self:getCategoryPath))
  (var categoryAbPath (AbPath.new (tostring stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (: (FileUtil.getInstance) "copyDirectoryPortion" installCategoryAbPath categoryAbPath true false current total)
  (values))
(fn StoreFront.installMedia [self fromDirectoryAbPath current total]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (tostring fromDirectoryAbPath))
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "TEMPLATEPATH"))
  (stringBuffer:append "images")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (var viewStoreImagesDirectoryAbPath (AbPath.new (tostring stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (var storeAbPath (AbPath.new (+ (URLGLOBALS.getWebappPath) (self:getCurrentHomeHostNamePath)) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (: (FileUtil.getInstance) "copyDirectoryPortion" viewStoreImagesDirectoryAbPath storeAbPath true false current total)
  (values))
(fn StoreFront.toVector [self]
  (var dataVector (BasicArrayListD.new))
  (dataVector:add self.name_f)
  (dataVector:add self.homeHostName)
  (dataVector:add (tostring self.homeHostNamePath))
  (dataVector:add self.hostName)
  (dataVector:add (tostring self.hostNamePath))
  (dataVector:add self.testHomeHostName)
  (dataVector:add (tostring self.testHomeHostNamePath))
  (dataVector:add self.testHostName)
  (dataVector:add (tostring self.testHostNamePath))
  (dataVector:add (tostring self.imagePath))
  (dataVector:add (tostring self.staticPath))
  (dataVector:add (tostring self.categoryPath))
  (dataVector:add self.inventoryControl)
  (var contextConfigurationDomDocumentMapping (ContextConfigurationDomDocumentMapping.new (self:getContextConfigurationInterface)))
  (dataVector:add (contextConfigurationDomDocumentMapping:toDomDocumentString))
  (dataVector:add self.subStores)
  (dataVector:add self.tagLocation)
  (dataVector:add self.packageLocation)
  (dataVector:add self.ftp)
  (dataVector:add (tostring self.ftpPath))
  (dataVector:add self.ftpUserName)
  (dataVector:add self.ftpPassword)
  (dataVector:add self.testFtp)
  (dataVector:add (tostring self.testFtpPath))
  (dataVector:add self.testFtpUserName)
  (dataVector:add self.testFtpPassword)
  (var calendar (Calendar.getInstance))
  (var time (tostring (tostring (calendar:getTimeInMillis))))
  (dataVector:add time)
  (dataVector:add time)
  dataVector)
(fn StoreFront.toHashMap [self]
  (var storeFrontData (StoreFrontData.getInstance))
  (var dataHashMap (: (StdUtil.getInstance) "createHashMap"))
  (dataHashMap:put storeFrontData.NAME self.name_f)
  (dataHashMap:put storeFrontData.HOMEHOSTNAME self.homeHostName)
  (dataHashMap:put storeFrontData.HOMEHOSTNAMEPATH (tostring self.homeHostNamePath))
  (dataHashMap:put storeFrontData.HOSTNAME self.hostName)
  (dataHashMap:put storeFrontData.HOSTNAMEPATH (tostring self.hostNamePath))
  (dataHashMap:put storeFrontData.TESTHOMEHOSTNAME self.testHomeHostName)
  (dataHashMap:put storeFrontData.TESTHOMEHOSTNAMEPATH (tostring self.testHomeHostNamePath))
  (dataHashMap:put storeFrontData.TESTHOSTNAME self.testHostName)
  (dataHashMap:put storeFrontData.TESTHOSTNAMEPATH (tostring self.testHostNamePath))
  (dataHashMap:put storeFrontData.IMAGEPATH (tostring self.imagePath))
  (dataHashMap:put storeFrontData.STATICPATH (tostring self.staticPath))
  (dataHashMap:put storeFrontData.CATEGORYPATH (tostring self.categoryPath))
  (dataHashMap:put storeFrontData.INVENTORYCONTROL self.inventoryControl)
  (var contextConfigurationDomDocumentMapping (ContextConfigurationDomDocumentMapping.new (self:getContextConfigurationInterface)))
  (dataHashMap:put storeFrontData.CONFIGURATION (contextConfigurationDomDocumentMapping:toDomDocumentString))
  (dataHashMap:put storeFrontData.SUBSTORES self.subStores)
  (dataHashMap:put storeFrontData.TAGLOCATION self.tagLocation)
  (dataHashMap:put storeFrontData.PACKAGELOCATION self.packageLocation)
  (dataHashMap:put storeFrontData.FTP self.ftp)
  (dataHashMap:put storeFrontData.FTPPATH (tostring self.ftpPath))
  (dataHashMap:put storeFrontData.FTPUSERNAME self.ftpUserName)
  (dataHashMap:put storeFrontData.FTPPASSWORD self.ftpPassword)
  (dataHashMap:put storeFrontData.TESTFTP self.testFtp)
  (dataHashMap:put storeFrontData.TESTFTPPATH (tostring self.testFtpPath))
  (dataHashMap:put storeFrontData.TESTFTPUSERNAME self.testFtpUserName)
  (dataHashMap:put storeFrontData.TESTFTPPASSWORD self.testFtpPassword)
  (var calendar (Calendar.getInstance))
  (var time (tostring (tostring (calendar:getTimeInMillis))))
  (dataHashMap:put (. (EntryData.getInstance) "LASTMODIFIED") time)
  dataHashMap)
(fn StoreFront.getKey [self]
  (self:getName))
(fn StoreFront.getContextConfigurationInterface [self]
  self.contextConfigurationInterface)
(fn StoreFront.setContextConfigurationInterface [self contextConfigurationInterface]
  (set self.contextConfigurationInterface contextConfigurationInterface))
(set StoreFront.RESOURCES (.. ((. (require "allbinary_java") "to_string") " Resources") ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR"))))
StoreFront

