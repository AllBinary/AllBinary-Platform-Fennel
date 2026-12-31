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
;; package org.allbinary.data.tables.transform.info
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TransformInfoEntity {})
(tset package.loaded "org.allbinary.data.tables.transform.info.TransformInfoEntity" TransformInfoEntity)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var UserDbInitInfo (java_lazy "org.allbinary.business.init.db.UserDbInitInfo"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlBean (require "org.allbinary.logic.communication.sql.AbSqlBean"))
(var Encoder (java_lazy "org.allbinary.logic.control.crypt.Encoder"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var ServiceClientInformationInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory"))
(var TransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoData"))
(var TransformInfoFactoryInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoFactoryInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TransformInfoObjectConfigAndManipulatorFactoryBase (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryBase"))
(var TransformInfoObjectConfigGeneratorFactoryInterface (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactoryInterface"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformInfoEntityInterface (require "org.allbinary.data.tables.transform.info.TransformInfoEntityInterface"))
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
(fn java_super_init [base self ...]
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set TransformInfoEntity.__index TransformInfoEntity)
(set TransformInfoEntity.className "TransformInfoEntity")
(set TransformInfoEntity.javaClassName "org.allbinary.data.tables.transform.info.TransformInfoEntity")
(setmetatable TransformInfoEntity {"__index" AbSqlBean})
(set TransformInfoEntity.java_implements " TransformInfoEntityInterface ")
(do
  (set TransformInfoEntity.java_interfaces (fn []
      [TransformInfoEntityInterface])))
(fn TransformInfoEntity._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.tableName "transforminfo")
  (set self.abeClientInformation_pTransformInfoEntity (ServiceClientInformationInterfaceFactory.getInstance))
  (if (= self.transformInfoFactoryInterface_pTransformInfoEntity nil)
    (do
      (set self.transformInfoFactoryInterface_pTransformInfoEntity nil)))
  (if (= self.transformInfoObjectConfigAndManipulatorFactoryInterface_pTransformInfoEntity nil)
    (do
      (set self.transformInfoObjectConfigAndManipulatorFactoryInterface_pTransformInfoEntity nil)))
  (if (= self.transformInfoObjectConfigGeneratorFactoryInterface_pTransformInfoEntity nil)
    (do
      (set self.transformInfoObjectConfigGeneratorFactoryInterface_pTransformInfoEntity nil))))
(fn TransformInfoEntity._jinit [self transformInfoObjectConfigGeneratorFactoryInterface transformInfoObjectConfigAndManipulatorFactoryInterface transformInfoFactoryInterface]
  (java_super_init AbSqlBean self (UserDbInitInfo.new))
  (TransformInfoEntity._init_fields self)
  (self:setTableName self.tableName)
  (set self.transformInfoObjectConfigGeneratorFactoryInterface_pTransformInfoEntity transformInfoObjectConfigGeneratorFactoryInterface)
  (set self.transformInfoObjectConfigAndManipulatorFactoryInterface_pTransformInfoEntity transformInfoObjectConfigAndManipulatorFactoryInterface)
  (set self.transformInfoFactoryInterface_pTransformInfoEntity transformInfoFactoryInterface)
  self)
(fn TransformInfoEntity.new [...]
  (var self (setmetatable {} TransformInfoEntity))
  (TransformInfoEntity._jinit self ...)
  self)
(fn TransformInfoEntity.insert [self values_jf]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super AbSqlBean "insert" 1) self values_jf)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF self.commonStrings.SUCCESS self self.INSERT))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:put self.commonStrings.FAILURE self self.INSERT e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload TransformInfoEntity "insert" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList")))) "ClassOrInterfaceType:BasicArrayList"))
(fn TransformInfoEntity.delete [self value]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super AbSqlBean "deleteWhere" 2) self (. (TransformInfoData.getInstance) "NAME") value)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF self.commonStrings.SUCCESS self self.commonStrings.delete))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.delete e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload TransformInfoEntity "delete" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn TransformInfoEntity.get [self name propertiesHashMap pageContext]
  (var transformInfoData (TransformInfoData.getInstance))
  (var keysAndValues (: (StdUtil.getInstance) "createHashMap"))
  (keysAndValues:put transformInfoData.NAME name)
  (var hashMap ((java_super AbSqlBean "getRow" 1) self keysAndValues))
  (if (not (rawequal hashMap nil))
    (do
      (var anyType (hashMap:get transformInfoData.OBJECTCONFIG))
      (if (not (rawequal anyType nil))
        (do
          (var string_ anyType)
          (hashMap:put transformInfoData.OBJECTCONFIG ((. (require "allbinary_java") "new_string") (Encoder.decode string_)))))
      (var objectData (hashMap:get transformInfoData.DATA))
      (if (not (rawequal objectData nil))
        (do
          (var string_ objectData)
          (hashMap:put transformInfoData.DATA ((. (require "allbinary_java") "new_string") (Encoder.decode string_)))))
      (self.transformInfoFactoryInterface_pTransformInfoEntity:getInstance hashMap propertiesHashMap pageContext))
    (do
      nil)))
(do
  (java_overload TransformInfoEntity "get" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (java_is java_a2 "HashMap"))) (or (= java_a3 nil) (java_is java_a3 "PageContext")))) "ClassOrInterfaceType:String,ClassOrInterfaceType:HashMap,ClassOrInterfaceType:PageContext"))
(fn TransformInfoEntity.getObjectConfigs [self storeName]
  (var objectConfigVector (BasicArrayListD.new))
  (var objectConfigColumnVector (self:getColumnWhere (. (TransformInfoData.getInstance) "OBJECTCONFIG") (. (StoreFrontData.getInstance) "NAME") storeName))
  (var size (objectConfigColumnVector:size))
  (for [i 0 (- size 1)]
    (var objectConfigString (objectConfigColumnVector:get i))
    (set objectConfigString ((. (require "allbinary_java") "new_string") (Encoder.decode objectConfigString)))
    (objectConfigVector:add (self.transformInfoObjectConfigAndManipulatorFactoryInterface_pTransformInfoEntity:getInstance self.abeClientInformation_pTransformInfoEntity self (DomDocumentHelper.create objectConfigString))))
  objectConfigVector)
(do
  (java_overload TransformInfoEntity "getObjectConfigs" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn TransformInfoEntity.getNames [self storeName]
  (var viewNameVector (BasicArrayListD.new))
  (var columnVector (self:getColumnWhere (. (TransformInfoData.getInstance) "NAME") (. (StoreFrontData.getInstance) "NAME") storeName))
  (var size (columnVector:size))
  (for [i 0 (- size 1)]
    (var viewNameString (columnVector:get i))
    (viewNameVector:add viewNameString))
  viewNameVector)
(do
  (java_overload TransformInfoEntity "getNames" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn TransformInfoEntity.createTableStatement [self]
  (var transformInfoData (TransformInfoData.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.CREATE_TABLE)
  (stringBuffer:append self.tableName)
  (stringBuffer:append self.sqlStrings.START)
  (stringBuffer:append transformInfoData.NAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (. (StoreFrontData.getInstance) "NAME"))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append transformInfoData.OBJECTFILENAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append transformInfoData.OBJECT)
  (stringBuffer:append self.sqlTypeStrings.BLOB_NOT_NULL)
  (stringBuffer:append transformInfoData.OBJECTCONFIGFILENAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append transformInfoData.OBJECTCONFIG)
  (stringBuffer:append self.sqlTypeStrings.BLOB_NOT_NULL)
  (stringBuffer:append transformInfoData.TEMPLATEFILENAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append transformInfoData.TEMPLATE)
  (stringBuffer:append self.sqlTypeStrings.BLOB_NOT_NULL)
  (stringBuffer:append transformInfoData.DATAFILENAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append transformInfoData.DATA)
  (stringBuffer:append self.sqlTypeStrings.BLOB_NOT_NULL)
  (stringBuffer:append (. (EntryData.getInstance) "LASTMODIFIED"))
  (stringBuffer:append (. (EntryData.getInstance) "TIMECREATED"))
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append self.sqlStrings.PRIMARY_KEY)
  (stringBuffer:append transformInfoData.NAME)
  (stringBuffer:append self.sqlStrings.END)
  ((. (require "allbinary_java") "to_string") stringBuffer))
(java_overload TransformInfoEntity "createTableStatement" 0 nil "")
(fn TransformInfoEntity.createTable [self]
  ((java_super AbSqlBean "createTable" 1) self (self:createTableStatement)))
(java_overload TransformInfoEntity "createTable" 0 nil "")
(fn TransformInfoEntity.update [self updatedValues]
  ((java_super AbSqlBean "updateWhere" 3) self (. (TransformInfoData.getInstance) "NAME") (updatedValues:get (. (TransformInfoData.getInstance) "NAME")) updatedValues)
  (values))
(do
  (java_overload TransformInfoEntity "update" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap")))) "ClassOrInterfaceType:HashMap"))
(fn TransformInfoEntity.dropTable [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload TransformInfoEntity "dropTable" 0 nil "")
TransformInfoEntity

