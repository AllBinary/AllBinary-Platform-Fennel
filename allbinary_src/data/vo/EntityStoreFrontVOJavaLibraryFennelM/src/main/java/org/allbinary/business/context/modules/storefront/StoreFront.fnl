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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_15 false)
  (var jf_val_15 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_15]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_15 true) (set jf_val_15 true))))))
          (if jf_ret_15 jf_val_15
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var class class)
  (while (and (not jf_ret_17) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_17 true) (set jf_val_17 true)))
    (when (not jf_ret_17)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_17 true) (set jf_val_17 true)))
      (when (not jf_ret_17)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_17]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_17 true) (set jf_val_17 true))))))
        (when (not jf_ret_17)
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
  (if jf_ret_17 jf_val_17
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
  (set self.directory_pStoreFront (Directory.getInstance))
  (set self.stringUtil_pStoreFront (StringUtil.getInstance))
  (set self.abPathUtil_pStoreFront (AbPathUtil.getInstance))
  (set self.name_f_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.basketName_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.homeHostName_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.homeHostNamePath_pStoreFront self.abPathUtil_pStoreFront.NO_ABPATH)
  (set self.hostName_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.hostNamePath_pStoreFront self.abPathUtil_pStoreFront.NO_ABPATH)
  (set self.testHomeHostName_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.testHomeHostNamePath_pStoreFront self.abPathUtil_pStoreFront.NO_ABPATH)
  (set self.testHostName_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.testHostNamePath_pStoreFront self.abPathUtil_pStoreFront.NO_ABPATH)
  (set self.imagePath_pStoreFront self.abPathUtil_pStoreFront.NO_ABPATH)
  (set self.staticPath_pStoreFront self.abPathUtil_pStoreFront.NO_ABPATH)
  (set self.categoryPath_pStoreFront self.abPathUtil_pStoreFront.NO_ABPATH)
  (set self.inventoryControl_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (if (= self.contextConfigurationInterface_pStoreFront nil)
    (do
      (set self.contextConfigurationInterface_pStoreFront nil)))
  (set self.subStores_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.tagLocation_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.packageLocation_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.ftp_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.ftpPath_pStoreFront self.abPathUtil_pStoreFront.NO_ABPATH)
  (set self.ftpUserName_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.ftpPassword_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.testFtp_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.testFtpPath_pStoreFront self.abPathUtil_pStoreFront.NO_ABPATH)
  (set self.testFtpUserName_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.testFtpPassword_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.timeCreated_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.lastModified_pStoreFront self.stringUtil_pStoreFront.EMPTY_STRING)
  (set self.MINCHAR_pStoreFront 0)
  (set self.MINSTORENAMELENGTH_pStoreFront 1)
  (set self.MAXCHAR_pStoreFront 255)
  (set self.EMPTY_STRING_pStoreFront (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.ONE_EMPTY_STRING_ARRAY_pStoreFront (. (StringUtil.getInstance) "ONE_EMPTY_STRING_ARRAY")))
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
  (set self.contextConfigurationInterface_pStoreFront (ContextConfiguration.new))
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
  (AbPath.new (self:create self.EMPTY_STRING_pStoreFront key hashMap) (. (StringUtil.getInstance) "EMPTY_STRING")))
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
  (self:create self.EMPTY_STRING_pStoreFront key hashMap))
(fn StoreFront.create [self append key hashMap]
  (var path (hashMap:get key))
  (if (: (StringValidationUtil.getInstance) "isEmpty" path)
    (do
      self.EMPTY_STRING_pStoreFront)
    (do
      (if (self:isColumn path)
        (do
          (.. ((. (require "allbinary_java") "to_string") (hashMap:get path)) ((. (require "allbinary_java") "to_string") append)))
        (do
          path)))))
(fn StoreFront.getFormData [self storeHashMap]
  (var storeFrontData (StoreFrontData.getInstance))
  (set self.name_f_pStoreFront (storeHashMap:get storeFrontData.NAME))
  (set self.basketName_pStoreFront (storeHashMap:get storeFrontData.NAME))
  (set self.homeHostName_pStoreFront (storeHashMap:get storeFrontData.HOMEHOSTNAME))
  (set self.homeHostNamePath_pStoreFront (self:createPath storeFrontData.HOMEHOSTNAMEPATH storeHashMap))
  (set self.hostName_pStoreFront (storeHashMap:get storeFrontData.HOSTNAME))
  (set self.hostNamePath_pStoreFront (self:createPath storeFrontData.HOSTNAMEPATH storeHashMap))
  (set self.testHomeHostName_pStoreFront (storeHashMap:get storeFrontData.TESTHOMEHOSTNAME))
  (set self.testHomeHostNamePath_pStoreFront (self:createPath storeFrontData.TESTHOMEHOSTNAMEPATH storeHashMap))
  (set self.testHostName_pStoreFront (storeHashMap:get storeFrontData.TESTHOSTNAME))
  (set self.testHostNamePath_pStoreFront (self:createPath storeFrontData.TESTHOSTNAMEPATH storeHashMap))
  (set self.imagePath_pStoreFront (self:createPath StoreFront.RESOURCES storeFrontData.IMAGEPATH storeHashMap))
  (set self.staticPath_pStoreFront (self:createPath (.. " Products" ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR"))) storeFrontData.STATICPATH storeHashMap))
  (set self.categoryPath_pStoreFront (self:createPath StoreFront.RESOURCES storeFrontData.CATEGORYPATH storeHashMap))
  (set self.inventoryControl_pStoreFront (storeHashMap:get storeFrontData.INVENTORYCONTROL))
  (set self.subStores_pStoreFront (storeHashMap:get storeFrontData.SUBSTORES))
  (set self.tagLocation_pStoreFront (storeHashMap:get storeFrontData.TAGLOCATION))
  (set self.packageLocation_pStoreFront (storeHashMap:get storeFrontData.PACKAGELOCATION))
  (set self.ftp_pStoreFront (storeHashMap:get storeFrontData.FTP))
  (set self.ftpPath_pStoreFront (self:createPath storeFrontData.FTPPATH storeHashMap))
  (set self.ftpUserName_pStoreFront (storeHashMap:get storeFrontData.FTPUSERNAME))
  (set self.ftpPassword_pStoreFront (storeHashMap:get storeFrontData.FTPPASSWORD))
  (set self.testFtp_pStoreFront (storeHashMap:get storeFrontData.TESTFTP))
  (set self.testFtpPath_pStoreFront (self:createPath storeFrontData.TESTFTPPATH storeHashMap))
  (set self.testFtpUserName_pStoreFront (storeHashMap:get storeFrontData.TESTFTPUSERNAME))
  (set self.testFtpPassword_pStoreFront (storeHashMap:get storeFrontData.TESTFTPPASSWORD))
  (set self.timeCreated_pStoreFront (storeHashMap:get (. (EntryData.getInstance) "TIMECREATED")))
  (set self.lastModified_pStoreFront (storeHashMap:get (. (EntryData.getInstance) "LASTMODIFIED"))))
(fn StoreFront.isNameValid [self]
  (var jf_ret_46 false)
  (var jf_val_46 nil)
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" self.name_f_pStoreFront self.MINSTORENAMELENGTH_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set jf_ret_46 true) (set jf_val_46 false))
    (do
      (var isEscapedCharactersContained false)
      (var storeNameEscaped (StringEscapeUtils.escapeHtml3 self.name_f_pStoreFront))
      (if (not (rawequal (or (or (and (< self.name_f_pStoreFront storeNameEscaped) (- 1)) (and (> self.name_f_pStoreFront storeNameEscaped) 1)) 0) 0))
        (do
          (set isEscapedCharactersContained true)))
      (var stringValidationUtil (StringValidationUtil.getInstance))
      (var isSpacesContained false)
      (if (stringValidationUtil:containsSpaces self.name_f_pStoreFront)
        (do
          (set isSpacesContained true)))
      (if (or isSpacesContained isEscapedCharactersContained)
        (do
          (var hashMap (SpecialCharacterUtil.getHashMap))
          (hashMap:put [(. (CommonSeps.getInstance) "SPACE")] self.ONE_EMPTY_STRING_ARRAY_pStoreFront)
          (set self.name_f_pStoreFront (: (Replace.new hashMap) "all" self.name_f_pStoreFront))))))
  (if jf_ret_46 jf_val_46
    (do
    true)))
(fn StoreFront.isValid [self]
  (var valid true)
  (set valid (self:isNameValid))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.basketName_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.homeHostName_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired ((. (require "allbinary_java") "to_string") self.homeHostNamePath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.hostName_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired ((. (require "allbinary_java") "to_string") self.hostNamePath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testHomeHostName_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired ((. (require "allbinary_java") "to_string") self.testHomeHostNamePath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testHostName_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired ((. (require "allbinary_java") "to_string") self.testHostNamePath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired ((. (require "allbinary_java") "to_string") self.imagePath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired ((. (require "allbinary_java") "to_string") self.staticPath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired ((. (require "allbinary_java") "to_string") self.categoryPath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.inventoryControl_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.subStores_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.tagLocation_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.packageLocation_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.ftp_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired ((. (require "allbinary_java") "to_string") self.ftpPath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.ftpUserName_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.ftpPassword_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testFtp_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired ((. (require "allbinary_java") "to_string") self.testFtpPath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testFtpUserName_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testFtpPassword_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (set valid false)))
  (if (rawequal valid true)
    (do
      true)
    (do
      false)))
(fn StoreFront.nameValidationInfo [self]
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.name_f_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Name is invalid. Must be < ")
      (stringBuffer:appendint self.MAXCHAR_pStoreFront)
      (stringBuffer:append " and > 0 characters.<br>")
      ((. (require "allbinary_java") "to_string") stringBuffer))
    (do
      self.EMPTY_STRING_pStoreFront)))
(fn StoreFront.validationInfo [self]
  (var jf_ret_49 false)
  (var jf_val_49 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringValidationUtil (StringValidationUtil.getInstance))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (self:nameValidationInfo))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.basketName_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append "Basket name is invalid. Must be < ")
          (stringBuffer:appendint self.MAXCHAR_pStoreFront)
          (stringBuffer:append " and > 0 characters.<br>")))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.homeHostName_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append "Home host name is invalid. Must be < ")
          (stringBuffer:appendint self.MAXCHAR_pStoreFront)
          (stringBuffer:append " and > 0 characters.<br>")))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired ((. (require "allbinary_java") "to_string") self.homeHostNamePath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append "Home host name path is invalid. Must be < ")
          (stringBuffer:appendint self.MAXCHAR_pStoreFront)
          (stringBuffer:append " and > 0 characters.<br>")))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.hostName_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append "Host name is invalid. Must be < ")
          (stringBuffer:appendint self.MAXCHAR_pStoreFront)
          (stringBuffer:append " and > 0 characters.<br>")))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired ((. (require "allbinary_java") "to_string") self.hostNamePath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append "Host name path is invalid. Must be < ")
          (stringBuffer:appendint self.MAXCHAR_pStoreFront)
          (stringBuffer:append " and > 0 characters.<br>")))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testHomeHostName_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Test home host name is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired ((. (require "allbinary_java") "to_string") self.testHomeHostNamePath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Test home host name path is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testHostName_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Test host name is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired ((. (require "allbinary_java") "to_string") self.testHostNamePath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Test host name path is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired ((. (require "allbinary_java") "to_string") self.imagePath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Image path is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired ((. (require "allbinary_java") "to_string") self.staticPath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Static path is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired ((. (require "allbinary_java") "to_string") self.categoryPath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Category path is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.inventoryControl_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Inventory control is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.subStores_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Sub stores is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.tagLocation_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Tag location is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.packageLocation_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Package location is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.ftp_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Ftp is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired ((. (require "allbinary_java") "to_string") self.ftpPath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Ftp path is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.ftpUserName_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Ftp username is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.ftpPassword_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Ftp password is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testFtp_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Test ftp is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired ((. (require "allbinary_java") "to_string") self.testFtpPath_pStoreFront) self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Test ftp Path is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testFtpUserName_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Test ftp username is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.testFtpPassword_pStoreFront self.MINCHAR_pStoreFront self.MAXCHAR_pStoreFront)))
        (do
          (stringBuffer:append (.. "Test ftp password is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXCHAR_pStoreFront) " and > 0 characters.<br>")))))
      (do
        (values "__jreturn" ((. (require "allbinary_java") "to_string") stringBuffer))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put "Failed to generate validation error info" self "validationInfo()" e)))
          (set jf_ret_49 true) (set jf_val_49 "Error Validating Form")))))
  (if jf_ret_49 jf_val_49
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn StoreFront.getTestHtmlPath [self]
  (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getTestHtmlPath)) ((. (require "allbinary_java") "to_string") (self:getCurrentHostNamePath))))
(fn StoreFront.getCurrentHostName [self]
  (var location self.EMPTY_STRING_pStoreFront)
  (if (URLGLOBALS.isTestingMode)
    (do
      (set location (self:getTestHostName)))
    (do
      (set location (self:getHostName))))
  location)
(fn StoreFront.getCurrentHostNamePath [self]
  (var location self.EMPTY_STRING_pStoreFront)
  (if (URLGLOBALS.isTestingMode)
    (do
      (set location (self:getTestHostNamePath)))
    (do
      (set location (self:getHostNamePath))))
  location)
(fn StoreFront.getCurrentHomeHostName [self]
  (var location self.EMPTY_STRING_pStoreFront)
  (if (URLGLOBALS.isTestingMode)
    (do
      (set location (self:getTestHomeHostName)))
    (do
      (set location (self:getHomeHostName))))
  location)
(fn StoreFront.getCurrentHomeHostNamePath [self]
  (var location self.EMPTY_STRING_pStoreFront)
  (if (URLGLOBALS.isTestingMode)
    (do
      (set location (self:getTestHomeHostNamePath)))
    (do
      (set location (self:getHomeHostNamePath))))
  location)
(fn StoreFront.getName [self]
  self.name_f_pStoreFront)
(fn StoreFront.getBasketName [self]
  self.basketName_pStoreFront)
(fn StoreFront.getHomeHostName [self]
  self.homeHostName_pStoreFront)
(fn StoreFront.getHomeHostNamePath [self]
  ((. (require "allbinary_java") "to_string") self.homeHostNamePath_pStoreFront))
(fn StoreFront.getHostName [self]
  self.hostName_pStoreFront)
(fn StoreFront.getHostNamePath [self]
  ((. (require "allbinary_java") "to_string") self.hostNamePath_pStoreFront))
(fn StoreFront.getTestHomeHostName [self]
  self.testHomeHostName_pStoreFront)
(fn StoreFront.getTestHomeHostNamePath [self]
  ((. (require "allbinary_java") "to_string") self.testHomeHostNamePath_pStoreFront))
(fn StoreFront.getTestHostName [self]
  self.testHostName_pStoreFront)
(fn StoreFront.getTestHostNamePath [self]
  ((. (require "allbinary_java") "to_string") self.testHostNamePath_pStoreFront))
(fn StoreFront.getStaticPath [self]
  ((. (require "allbinary_java") "to_string") self.staticPath_pStoreFront))
(fn StoreFront.getCategoryPath [self]
  ((. (require "allbinary_java") "to_string") self.categoryPath_pStoreFront))
(fn StoreFront.getInventoryControl [self]
  self.inventoryControl_pStoreFront)
(fn StoreFront.getSubStores [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var tokenizer (Tokenizer.new (. (CommonSeps.getInstance) "SEMICOLON")))
      (var subStoreVector (tokenizer:getTokensFromString self.subStores_pStoreFront (BasicArrayListD.new)))
      (do
        (values "__jreturn" subStoreVector)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn StoreFront.getTagLocation [self]
  self.tagLocation_pStoreFront)
(fn StoreFront.getPackageLocation_j0 [self]
  self.packageLocation_pStoreFront)
(fn StoreFront.getFtp [self]
  self.ftp_pStoreFront)
(fn StoreFront.getFtpUserName [self]
  self.ftpUserName_pStoreFront)
(fn StoreFront.getFtpPassword [self]
  self.ftpPassword_pStoreFront)
(fn StoreFront.getTestFtp [self]
  self.testFtp_pStoreFront)
(fn StoreFront.getTestFtpUserName [self]
  self.testFtpUserName_pStoreFront)
(fn StoreFront.getTestFtpPassword [self]
  self.testFtpPassword_pStoreFront)
(fn StoreFront.getFtpPath [self]
  ((. (require "allbinary_java") "to_string") self.ftpPath_pStoreFront))
(fn StoreFront.getTestFtpPath [self]
  ((. (require "allbinary_java") "to_string") self.testFtpPath_pStoreFront))
(fn StoreFront.getTimeCreated [self]
  self.timeCreated_pStoreFront)
(fn StoreFront.getLastModified [self]
  self.lastModified_pStoreFront)
(fn StoreFront.setName [self value]
  (set self.name_f_pStoreFront value))
(fn StoreFront.setBasketName [self value]
  (set self.basketName_pStoreFront value))
(fn StoreFront.setHomeHostName [self value]
  (set self.homeHostName_pStoreFront value))
(fn StoreFront.setHomeHostNamePath [self value]
  (set self.homeHostNamePath_pStoreFront (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setHostName [self value]
  (set self.hostName_pStoreFront value))
(fn StoreFront.setHostNamePath [self value]
  (set self.hostNamePath_pStoreFront (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setTestHomeHostName [self value]
  (set self.testHomeHostName_pStoreFront value))
(fn StoreFront.setTestHomeHostNamePath [self value]
  (set self.testHomeHostNamePath_pStoreFront (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setTestHostName [self value]
  (set self.testHostName_pStoreFront value))
(fn StoreFront.setTestHostNamePath [self value]
  (set self.testHostNamePath_pStoreFront (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setImagePath [self value]
  (set self.imagePath_pStoreFront (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setStaticPath [self value]
  (set self.staticPath_pStoreFront (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setCategoryPath [self value]
  (set self.categoryPath_pStoreFront (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setSubStores [self value]
  (set self.subStores_pStoreFront value))
(fn StoreFront.setTagLocation [self value]
  (set self.tagLocation_pStoreFront value))
(fn StoreFront.setPackageLocation [self value]
  (set self.packageLocation_pStoreFront value))
(fn StoreFront.setInventoryControl [self value]
  (set self.inventoryControl_pStoreFront value))
(fn StoreFront.getPackageLocation_j1 [self value]
  (set self.packageLocation_pStoreFront value))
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
  (set self.ftp_pStoreFront value))
(fn StoreFront.setFtpUserName [self value]
  (set self.ftpUserName_pStoreFront value))
(fn StoreFront.setFtpPassword [self value]
  (set self.ftpPassword_pStoreFront value))
(fn StoreFront.setTestFtp [self value]
  (set self.testFtp_pStoreFront value))
(fn StoreFront.setTestFtpUserName [self value]
  (set self.testFtpUserName_pStoreFront value))
(fn StoreFront.setTestFtpPassword [self value]
  (set self.testFtpPassword_pStoreFront value))
(fn StoreFront.setTimeCreated [self value]
  (set self.timeCreated_pStoreFront value))
(fn StoreFront.setLastModified [self value]
  (set self.lastModified_pStoreFront value))
(fn StoreFront.setFtpPath [self value]
  (set self.ftpPath_pStoreFront (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.setTestFtpPath [self value]
  (set self.testFtpPath_pStoreFront (AbPath.new value (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn StoreFront.createDirectories [self]
  (var storeAbPath (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath)) ((. (require "allbinary_java") "to_string") (self:getCurrentHomeHostNamePath))) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (if (not (pick-values 1 (self.directory_pStoreFront:create storeAbPath)))
    (do
      false)
    (do
      (if (not (pick-values 1 (self.directory_pStoreFront:create (AbPath.new (.. ((. (require "allbinary_java") "to_string") storeAbPath) ((. (require "allbinary_java") "to_string") (self:getCategoryPath))) (. (StringUtil.getInstance) "EMPTY_STRING")))))
        (do
          false)
        (do
          (if (not (pick-values 1 (self.directory_pStoreFront:create (AbPath.new (.. ((. (require "allbinary_java") "to_string") storeAbPath) ((. (require "allbinary_java") "to_string") (self:getStaticPath))) (. (StringUtil.getInstance) "EMPTY_STRING")))))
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
      (var viewPath ((. (require "allbinary_java") "to_string") stringBuffer))
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append viewPath)
      (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "INSTALLPATH"))
      (var fromDirectoryAbPath (AbPath.new ((. (require "allbinary_java") "to_string") stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append viewPath)
      (stringBuffer:append "special")
      (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
      (var fromSpecialDirectoryAbPath (AbPath.new ((. (require "allbinary_java") "to_string") stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append viewPath)
      (stringBuffer:append (self:getName))
      (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
      (var toDirectoryAbPath (AbPath.new ((. (require "allbinary_java") "to_string") stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
      (if (rawequal current 0)
        (do
          (if (not (pick-values 1 (self.directory_pStoreFront:create toDirectoryAbPath)))
            (do
              (error ((. (require "java.lang.Exception") "new") (.. "Unable to create store view directory: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") toDirectoryAbPath)))) 0)))))
      (var viewTotal (java_idiv (- (band (+ (* total 85) 0x80000000) 0xFFFFFFFF) 0x80000000) 100))
      (var installTotal (java_idiv (- (band (+ (* total 93) 0x80000000) 0xFFFFFFFF) 0x80000000) 100))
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
                  (self:installViews fromDirectoryAbPath toDirectoryAbPath (- (band (+ (- current halfViewTotal) 0x80000000) 0xFFFFFFFF) 0x80000000) (- viewTotal halfViewTotal)))))
            (do
              (self:installViews fromDirectoryAbPath toDirectoryAbPath current viewTotal)))) (< current installTotal)
        (do
          (self:installResources fromDirectoryAbPath (- (band (+ (- current viewTotal) 0x80000000) 0xFFFFFFFF) 0x80000000) (- installTotal viewTotal)))
        (do
          (self:installMedia fromDirectoryAbPath (- (band (+ (- current installTotal) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- total installTotal) 0x80000000) 0xFFFFFFFF) 0x80000000)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "install()" e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn StoreFront.installViews [self fromDirectoryAbPath toDirectoryAbPath current total]
  (: (FileUtil.getInstance) "copyDirectoryPortion" fromDirectoryAbPath toDirectoryAbPath true false current total)
  (values))
(fn StoreFront.installResources [self fromDirectoryAbPath current total]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append ((. (require "allbinary_java") "to_string") fromDirectoryAbPath))
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (stringBuffer:append "Resources")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (var installCategoryAbPath (AbPath.new ((. (require "allbinary_java") "to_string") stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append (URLGLOBALS.getMainPath))
  (stringBuffer:append (self:getCurrentHomeHostNamePath))
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (stringBuffer:append (self:getCategoryPath))
  (var categoryAbPath (AbPath.new ((. (require "allbinary_java") "to_string") stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (: (FileUtil.getInstance) "copyDirectoryPortion" installCategoryAbPath categoryAbPath true false current total)
  (values))
(fn StoreFront.installMedia [self fromDirectoryAbPath current total]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append ((. (require "allbinary_java") "to_string") fromDirectoryAbPath))
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "TEMPLATEPATH"))
  (stringBuffer:append "images")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (var viewStoreImagesDirectoryAbPath (AbPath.new ((. (require "allbinary_java") "to_string") stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (var storeAbPath (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath)) ((. (require "allbinary_java") "to_string") (self:getCurrentHomeHostNamePath))) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (: (FileUtil.getInstance) "copyDirectoryPortion" viewStoreImagesDirectoryAbPath storeAbPath true false current total)
  (values))
(fn StoreFront.toVector [self]
  (var dataVector (BasicArrayListD.new))
  (dataVector:add self.name_f_pStoreFront)
  (dataVector:add self.homeHostName_pStoreFront)
  (dataVector:add ((. (require "allbinary_java") "to_string") self.homeHostNamePath_pStoreFront))
  (dataVector:add self.hostName_pStoreFront)
  (dataVector:add ((. (require "allbinary_java") "to_string") self.hostNamePath_pStoreFront))
  (dataVector:add self.testHomeHostName_pStoreFront)
  (dataVector:add ((. (require "allbinary_java") "to_string") self.testHomeHostNamePath_pStoreFront))
  (dataVector:add self.testHostName_pStoreFront)
  (dataVector:add ((. (require "allbinary_java") "to_string") self.testHostNamePath_pStoreFront))
  (dataVector:add ((. (require "allbinary_java") "to_string") self.imagePath_pStoreFront))
  (dataVector:add ((. (require "allbinary_java") "to_string") self.staticPath_pStoreFront))
  (dataVector:add ((. (require "allbinary_java") "to_string") self.categoryPath_pStoreFront))
  (dataVector:add self.inventoryControl_pStoreFront)
  (var contextConfigurationDomDocumentMapping (ContextConfigurationDomDocumentMapping.new (self:getContextConfigurationInterface)))
  (dataVector:add (contextConfigurationDomDocumentMapping:toDomDocumentString))
  (dataVector:add self.subStores_pStoreFront)
  (dataVector:add self.tagLocation_pStoreFront)
  (dataVector:add self.packageLocation_pStoreFront)
  (dataVector:add self.ftp_pStoreFront)
  (dataVector:add ((. (require "allbinary_java") "to_string") self.ftpPath_pStoreFront))
  (dataVector:add self.ftpUserName_pStoreFront)
  (dataVector:add self.ftpPassword_pStoreFront)
  (dataVector:add self.testFtp_pStoreFront)
  (dataVector:add ((. (require "allbinary_java") "to_string") self.testFtpPath_pStoreFront))
  (dataVector:add self.testFtpUserName_pStoreFront)
  (dataVector:add self.testFtpPassword_pStoreFront)
  (var calendar (Calendar.getInstance))
  (var time ((. (require "allbinary_java") "new_string") ((. (require "allbinary_java") "to_string") (calendar:getTimeInMillis))))
  (dataVector:add time)
  (dataVector:add time)
  dataVector)
(fn StoreFront.toHashMap [self]
  (var storeFrontData (StoreFrontData.getInstance))
  (var dataHashMap (: (StdUtil.getInstance) "createHashMap"))
  (dataHashMap:put storeFrontData.NAME self.name_f_pStoreFront)
  (dataHashMap:put storeFrontData.HOMEHOSTNAME self.homeHostName_pStoreFront)
  (dataHashMap:put storeFrontData.HOMEHOSTNAMEPATH ((. (require "allbinary_java") "to_string") self.homeHostNamePath_pStoreFront))
  (dataHashMap:put storeFrontData.HOSTNAME self.hostName_pStoreFront)
  (dataHashMap:put storeFrontData.HOSTNAMEPATH ((. (require "allbinary_java") "to_string") self.hostNamePath_pStoreFront))
  (dataHashMap:put storeFrontData.TESTHOMEHOSTNAME self.testHomeHostName_pStoreFront)
  (dataHashMap:put storeFrontData.TESTHOMEHOSTNAMEPATH ((. (require "allbinary_java") "to_string") self.testHomeHostNamePath_pStoreFront))
  (dataHashMap:put storeFrontData.TESTHOSTNAME self.testHostName_pStoreFront)
  (dataHashMap:put storeFrontData.TESTHOSTNAMEPATH ((. (require "allbinary_java") "to_string") self.testHostNamePath_pStoreFront))
  (dataHashMap:put storeFrontData.IMAGEPATH ((. (require "allbinary_java") "to_string") self.imagePath_pStoreFront))
  (dataHashMap:put storeFrontData.STATICPATH ((. (require "allbinary_java") "to_string") self.staticPath_pStoreFront))
  (dataHashMap:put storeFrontData.CATEGORYPATH ((. (require "allbinary_java") "to_string") self.categoryPath_pStoreFront))
  (dataHashMap:put storeFrontData.INVENTORYCONTROL self.inventoryControl_pStoreFront)
  (var contextConfigurationDomDocumentMapping (ContextConfigurationDomDocumentMapping.new (self:getContextConfigurationInterface)))
  (dataHashMap:put storeFrontData.CONFIGURATION (contextConfigurationDomDocumentMapping:toDomDocumentString))
  (dataHashMap:put storeFrontData.SUBSTORES self.subStores_pStoreFront)
  (dataHashMap:put storeFrontData.TAGLOCATION self.tagLocation_pStoreFront)
  (dataHashMap:put storeFrontData.PACKAGELOCATION self.packageLocation_pStoreFront)
  (dataHashMap:put storeFrontData.FTP self.ftp_pStoreFront)
  (dataHashMap:put storeFrontData.FTPPATH ((. (require "allbinary_java") "to_string") self.ftpPath_pStoreFront))
  (dataHashMap:put storeFrontData.FTPUSERNAME self.ftpUserName_pStoreFront)
  (dataHashMap:put storeFrontData.FTPPASSWORD self.ftpPassword_pStoreFront)
  (dataHashMap:put storeFrontData.TESTFTP self.testFtp_pStoreFront)
  (dataHashMap:put storeFrontData.TESTFTPPATH ((. (require "allbinary_java") "to_string") self.testFtpPath_pStoreFront))
  (dataHashMap:put storeFrontData.TESTFTPUSERNAME self.testFtpUserName_pStoreFront)
  (dataHashMap:put storeFrontData.TESTFTPPASSWORD self.testFtpPassword_pStoreFront)
  (var calendar (Calendar.getInstance))
  (var time ((. (require "allbinary_java") "new_string") ((. (require "allbinary_java") "to_string") (calendar:getTimeInMillis))))
  (dataHashMap:put (. (EntryData.getInstance) "LASTMODIFIED") time)
  dataHashMap)
(fn StoreFront.getKey [self]
  (self:getName))
(fn StoreFront.getContextConfigurationInterface [self]
  self.contextConfigurationInterface_pStoreFront)
(fn StoreFront.setContextConfigurationInterface [self contextConfigurationInterface]
  (set self.contextConfigurationInterface_pStoreFront contextConfigurationInterface))
(set StoreFront.RESOURCES (.. " Resources" ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR"))))
StoreFront

