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
;; package org.allbinary.business.user.modules
(var User {})
(tset package.loaded "org.allbinary.business.user.modules.User" User)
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
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var UserInterface (java_lazy "org.allbinary.business.user.UserInterface"))
(var UserConfigurationDomDocumentMapping (java_lazy "org.allbinary.business.user.modules.configuration.UserConfigurationDomDocumentMapping"))
(var UserConfigurationInterface (java_lazy "org.allbinary.business.user.modules.configuration.UserConfigurationInterface"))
(var UserConfigurationInterfaceFactory (java_lazy "org.allbinary.business.user.modules.configuration.UserConfigurationInterfaceFactory"))
(var Password (java_lazy "org.allbinary.business.user.password.Password"))
(var UserRole (java_lazy "org.allbinary.business.user.role.UserRole"))
(var UserRoleB (java_lazy "org.allbinary.business.user.role.UserRoleB"))
(var UserRoleData (java_lazy "org.allbinary.business.user.role.UserRoleData"))
(var UserName (java_lazy "org.allbinary.business.user.username.UserName"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var RequestParams (java_lazy "org.allbinary.logic.communication.http.request.RequestParams"))
(var WeblisketSessionData (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSessionData"))
(var WeblisketSessionInterface (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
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
(set User.__index User)
(set User.className "User")
(set User.javaClassName "org.allbinary.business.user.modules.User")
(set User.java_implements " UserInterface ")
(do
  (set User.java_interfaces (fn []
      [UserInterface])))
(fn User._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.userName_pUser nil)
    (do
      (set self.userName_pUser nil)))
  (if (= self.prefixName_pUser nil)
    (do
      (set self.prefixName_pUser nil)))
  (if (= self.firstName_pUser nil)
    (do
      (set self.firstName_pUser nil)))
  (if (= self.lastName_pUser nil)
    (do
      (set self.lastName_pUser nil)))
  (if (= self.middleName_pUser nil)
    (do
      (set self.middleName_pUser nil)))
  (if (= self.suffixName_pUser nil)
    (do
      (set self.suffixName_pUser nil)))
  (if (= self.company_pUser nil)
    (do
      (set self.company_pUser nil)))
  (if (= self.positionAtCompany_pUser nil)
    (do
      (set self.positionAtCompany_pUser nil)))
  (if (= self.mainEmail_pUser nil)
    (do
      (set self.mainEmail_pUser nil)))
  (if (= self.secondaryEmail_pUser nil)
    (do
      (set self.secondaryEmail_pUser nil)))
  (if (= self.homePhone_pUser nil)
    (do
      (set self.homePhone_pUser nil)))
  (if (= self.cellPhone_pUser nil)
    (do
      (set self.cellPhone_pUser nil)))
  (if (= self.workPhone_pUser nil)
    (do
      (set self.workPhone_pUser nil)))
  (if (= self.otherContact_pUser nil)
    (do
      (set self.otherContact_pUser nil)))
  (if (= self.electronicDevice_pUser nil)
    (do
      (set self.electronicDevice_pUser nil)))
  (if (= self.fax_pUser nil)
    (do
      (set self.fax_pUser nil)))
  (if (= self.role_pUser nil)
    (do
      (set self.role_pUser nil)))
  (if (= self.encryption_pUser nil)
    (do
      (set self.encryption_pUser nil)))
  (if (= self.secret_pUser nil)
    (do
      (set self.secret_pUser nil)))
  (if (= self.password_pUser nil)
    (do
      (set self.password_pUser nil)))
  (if (= self.enable_f_pUser nil)
    (do
      (set self.enable_f_pUser nil)))
  (if (= self.permissions_pUser nil)
    (do
      (set self.permissions_pUser nil)))
  (if (= self.userConfigurationInterface_pUser nil)
    (do
      (set self.userConfigurationInterface_pUser nil))))
(fn User._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (User._new0 self ...)) (= count 1)
    (do
      (User._new1 self ...))
    (do
      (error (.. "No constructor of User takes " (.. count " arguments")))
      (values))))
(fn User.new [...]
  (var self (setmetatable {} User))
  (User._jinit self ...)
  self)
(fn User._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "HttpServletRequest")))
    (do
      (User._new1_1 self ...))
    (do
      (User._new1_2 self ...))))
(fn User._new0 [self]
  (User._init_fields self)
  (set self.userConfigurationInterface_pUser (UserConfigurationInterfaceFactory.getInstance))
  (set self.password_pUser (Password.new (. (StringUtil.getInstance) "EMPTY_STRING")))
  self)
(fn User._new1_1 [self request]
  (User._init_fields self)
  (self:getFormData (: (RequestParams.new request) "toHashMap"))
  (set self.userConfigurationInterface_pUser (UserConfigurationInterfaceFactory.getInstance (self:getRole)))
  self)
(fn User._new1_2 [self userHashMap]
  (User._init_fields self)
  (self:getFormData userHashMap)
  (set self.userConfigurationInterface_pUser (UserConfigurationInterfaceFactory.getInstance (self:getRole)))
  self)
(fn User.getFormData [self userHashMap]
  (set self.userName_pUser (: (UserName.new userHashMap) "get"))
  (var stringUtil (StringUtil.getInstance))
  (var passwordString (stringUtil:getNonNull (userHashMap:get UserData.PASSWORD)))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (and (stringValidationUtil:isEmpty self.userName_pUser) (stringValidationUtil:isEmpty passwordString))
    (do
      (set self.userName_pUser (stringUtil:getNonNull (userHashMap:get WeblisketSessionData.REMOVABLEUSERNAME)))
      (set passwordString (stringUtil:getNonNull (userHashMap:get WeblisketSessionData.REMOVABLEPASSWORD)))))
  (var encryption (stringUtil:getNonNull (userHashMap:get (. (EntryData.getInstance) "ENCRYPTION"))))
  (var secret (stringUtil:getNonNull (userHashMap:get UserData.SECRET)))
  (set self.password_pUser (Password.new passwordString))
  (set self.prefixName_pUser (stringUtil:getNonNull (userHashMap:get UserData.PREFIXNAME)))
  (set self.firstName_pUser (stringUtil:getNonNull (userHashMap:get UserData.FIRSTNAME)))
  (set self.lastName_pUser (stringUtil:getNonNull (userHashMap:get UserData.LASTNAME)))
  (set self.middleName_pUser (stringUtil:getNonNull (userHashMap:get UserData.MIDDLENAME)))
  (set self.suffixName_pUser (stringUtil:getNonNull (userHashMap:get UserData.SUFFIXNAME)))
  (set self.company_pUser (stringUtil:getNonNull (userHashMap:get UserData.COMPANY)))
  (set self.positionAtCompany_pUser (stringUtil:getNonNull (userHashMap:get UserData.POSITIONATCOMPANY)))
  (set self.mainEmail_pUser (stringUtil:getNonNull (userHashMap:get UserData.MAINEMAIL)))
  (set self.secondaryEmail_pUser (stringUtil:getNonNull (userHashMap:get UserData.SECONDARYEMAIL)))
  (set self.homePhone_pUser (stringUtil:getNonNull (userHashMap:get UserData.HOMEPHONE)))
  (set self.cellPhone_pUser (stringUtil:getNonNull (userHashMap:get UserData.CELLPHONE)))
  (set self.workPhone_pUser (stringUtil:getNonNull (userHashMap:get UserData.WORKPHONE)))
  (set self.otherContact_pUser (stringUtil:getNonNull (userHashMap:get UserData.OTHERCONTACT)))
  (set self.electronicDevice_pUser (stringUtil:getNonNull (userHashMap:get UserData.ELECTRONICDEVICE)))
  (set self.fax_pUser (stringUtil:getNonNull (userHashMap:get UserData.FAX)))
  (set self.role_pUser (UserRoleB.getRole (userHashMap:get UserRoleData.NAME)))
  (set self.permissions_pUser (stringUtil:getNonNull (userHashMap:get UserData.PERMISSIONS)))
  (if (and (not (pick-values 1 (stringValidationUtil:isEmpty self.permissions_pUser))) (rawequal (or (or (and (< self.permissions_pUser (. (StoreFrontData.getInstance) "NAME")) (- 1)) (and (> self.permissions_pUser (. (StoreFrontData.getInstance) "NAME")) 1)) 0) 0))
    (do
      (set self.permissions_pUser (stringUtil:getNonNull (userHashMap:get (. (StoreFrontData.getInstance) "NAME"))))) (rawequal self.permissions_pUser nil)
    (do
      (set self.permissions_pUser "No Permissions")))
  (set self.enable_f_pUser (stringUtil:getNonNull (userHashMap:get (. (EntryData.getInstance) "ENABLE")))))
(fn User.isValid [self]
  (var jf_ret_31 false)
  (var jf_val_31 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var valid true)
      (if (not (pick-values 1 (: (UserName.getInstance) "isValid" self.userName_pUser)))
        (do
          (set valid false)))
      (if (not (pick-values 1 (self.password_pUser:isValid)))
        (do
          (set valid false)))
      (var stringValidationUtil (StringValidationUtil.getInstance))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.firstName_pUser 1 UserData.MAXLEN)))
        (do
          (set valid false)))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.lastName_pUser 1 UserData.MAXLEN)))
        (do
          (set valid false)))
      (if (or (not (pick-values 1 (stringValidationUtil:isValidRequired self.mainEmail_pUser 1 UserData.MAXLEN))) (rawequal (- (or (string.find self.mainEmail_pUser "@" 1 true) 0) 1) (- 1)))
        (do
          (set valid false)))
      (do
        (values "__jreturn" valid)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VALIDATIONERROR"))
            (do
              (var commonStrings (CommonStrings.getInstance))
              (self.logUtil:put "Failed to validate form" self commonStrings.IS_VALID e)))
          (set jf_ret_31 true) (set jf_val_31 false)))))
  (if jf_ret_31 jf_val_31
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn User.validationInfo [self]
  (var jf_ret_33 false)
  (var jf_val_33 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringValidationUtil (StringValidationUtil.getInstance))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (UserName.getValidationInfo self.userName_pUser))
      (stringBuffer:append (self.password_pUser:getValidationInfo))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.firstName_pUser 1 UserData.MAXLEN)))
        (do
          (stringBuffer:append "Please enter a valid First Name.<br />")))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.lastName_pUser 1 UserData.MAXLEN)))
        (do
          (stringBuffer:append "Please enter a valid Last Name.<br />")))
      (if (or (not (pick-values 1 (stringValidationUtil:isValidRequired self.mainEmail_pUser 1 UserData.MAXLEN))) (rawequal (- (or (string.find self.mainEmail_pUser "@" 1 true) 0) 1) (- 1)))
        (do
          (stringBuffer:append "Please enter a valid email address.<br />")))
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
          (set jf_ret_33 true) (set jf_val_33 "Error Validating Form")))))
  (if jf_ret_33 jf_val_33
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn User.setUserName [self value]
  (set self.userName_pUser value))
(fn User.setPrefixName [self value]
  (set self.prefixName_pUser value))
(fn User.setFirstName [self value]
  (set self.firstName_pUser value))
(fn User.setLastName [self value]
  (set self.lastName_pUser value))
(fn User.setMiddleName [self value]
  (set self.middleName_pUser value))
(fn User.setSuffixName [self value]
  (set self.suffixName_pUser value))
(fn User.setCompany [self value]
  (set self.company_pUser value))
(fn User.setPositionAtCompany [self value]
  (set self.positionAtCompany_pUser value))
(fn User.setMainEmail [self value]
  (set self.mainEmail_pUser value))
(fn User.setSecondaryEmail [self value]
  (set self.secondaryEmail_pUser value))
(fn User.setHomePhone [self value]
  (set self.homePhone_pUser value))
(fn User.setCellPhone [self value]
  (set self.cellPhone_pUser value))
(fn User.setWorkPhone [self value]
  (set self.workPhone_pUser value))
(fn User.setOtherContact [self value]
  (set self.otherContact_pUser value))
(fn User.setElectronicContact [self value]
  (set self.electronicDevice_pUser value))
(fn User.setFax [self value]
  (set self.fax_pUser value))
(fn User.setRole [self role]
  (set self.role_pUser role))
(fn User.setPermissions [self value]
  (set self.permissions_pUser value))
(fn User.setEncryption [self value]
  (set self.encryption_pUser value))
(fn User.setSecret [self value]
  (set self.secret_pUser value))
(fn User.setPassword [self value]
  (: self.password_pUser "set" value)
  (values))
(fn User.enable [self]
  (self:setEnable "Yes")
  (values))
(fn User.disable [self]
  (self:setEnable "No")
  (values))
(fn User.setEnable [self enable]
  (set self.enable_f_pUser enable))
(fn User.getUserName [self]
  self.userName_pUser)
(fn User.getPrefixName [self]
  self.prefixName_pUser)
(fn User.getFirstName [self]
  self.firstName_pUser)
(fn User.getLastName [self]
  self.lastName_pUser)
(fn User.getMiddleName [self]
  self.middleName_pUser)
(fn User.getSuffixName [self]
  self.suffixName_pUser)
(fn User.getCompany [self]
  self.company_pUser)
(fn User.getPositionAtCompany [self]
  self.positionAtCompany_pUser)
(fn User.getMainEmail [self]
  self.mainEmail_pUser)
(fn User.getSecondaryEmail [self]
  self.secondaryEmail_pUser)
(fn User.getHomePhone [self]
  self.homePhone_pUser)
(fn User.getCellPhone [self]
  self.cellPhone_pUser)
(fn User.getWorkPhone [self]
  self.workPhone_pUser)
(fn User.getOtherContact [self]
  self.otherContact_pUser)
(fn User.getElectronicContact [self]
  self.electronicDevice_pUser)
(fn User.getFax [self]
  self.fax_pUser)
(fn User.getRole [self]
  self.role_pUser)
(fn User.getPermissions [self]
  self.permissions_pUser)
(fn User.getEncryption [self]
  self.encryption_pUser)
(fn User.getSecret [self]
  self.secret_pUser)
(fn User.getPassword [self]
  (self.password_pUser:get))
(fn User.toVector [self]
  (var values_jf (BasicArrayListD.new))
  (values_jf:add self.userName_pUser)
  (values_jf:add self.prefixName_pUser)
  (values_jf:add self.firstName_pUser)
  (values_jf:add self.lastName_pUser)
  (values_jf:add self.middleName_pUser)
  (values_jf:add self.suffixName_pUser)
  (values_jf:add self.company_pUser)
  (values_jf:add self.positionAtCompany_pUser)
  (values_jf:add self.mainEmail_pUser)
  (values_jf:add self.secondaryEmail_pUser)
  (values_jf:add self.homePhone_pUser)
  (values_jf:add self.cellPhone_pUser)
  (values_jf:add self.workPhone_pUser)
  (values_jf:add self.otherContact_pUser)
  (values_jf:add self.electronicDevice_pUser)
  (values_jf:add self.fax_pUser)
  (values_jf:add ((. (require "allbinary_java") "to_string") (self:getRole)))
  (var userConfigurationDomDocumentMapping (UserConfigurationDomDocumentMapping.new (self:getUserConfigurationInterface)))
  (values_jf:add (userConfigurationDomDocumentMapping:toDomDocumentString))
  (values_jf:add self.permissions_pUser)
  (values_jf:addAllList (self.password_pUser:toVector self.secret_pUser))
  (values_jf:add self.enable_f_pUser)
  (var calendar (Calendar.getInstance))
  (var time ((. (require "allbinary_java") "new_string") ((. (require "allbinary_java") "to_string") (calendar:getTimeInMillis))))
  (values_jf:add time)
  (values_jf:add time)
  values_jf)
(fn User.toHashMap [self]
  (var values_jf (: (StdUtil.getInstance) "createHashMap"))
  (values_jf:put UserData.USERNAME self.userName_pUser)
  (values_jf:put UserData.PREFIXNAME self.prefixName_pUser)
  (values_jf:put UserData.FIRSTNAME self.firstName_pUser)
  (values_jf:put UserData.LASTNAME self.lastName_pUser)
  (values_jf:put UserData.MIDDLENAME self.middleName_pUser)
  (values_jf:put UserData.SUFFIXNAME self.suffixName_pUser)
  (values_jf:put UserData.COMPANY self.company_pUser)
  (values_jf:put UserData.POSITIONATCOMPANY self.positionAtCompany_pUser)
  (values_jf:put UserData.MAINEMAIL self.mainEmail_pUser)
  (values_jf:put UserData.SECONDARYEMAIL self.secondaryEmail_pUser)
  (values_jf:put UserData.HOMEPHONE self.homePhone_pUser)
  (values_jf:put UserData.CELLPHONE self.cellPhone_pUser)
  (values_jf:put UserData.WORKPHONE self.workPhone_pUser)
  (values_jf:put UserData.OTHERCONTACT self.otherContact_pUser)
  (values_jf:put UserData.ELECTRONICDEVICE self.electronicDevice_pUser)
  (values_jf:put UserData.FAX self.fax_pUser)
  (if (not (rawequal (self:getRole) nil))
    (do
      (values_jf:put UserRoleData.NAME ((. (require "allbinary_java") "to_string") (self:getRole)))))
  (var userConfigurationDomDocumentMapping (UserConfigurationDomDocumentMapping.new (self:getUserConfigurationInterface)))
  (values_jf:put UserData.CONFIGURATION (userConfigurationDomDocumentMapping:toDomDocumentString))
  (values_jf:put UserData.PERMISSIONS self.permissions_pUser)
  (values_jf:putAll (self.password_pUser:toHashMap self.secret_pUser))
  (values_jf:put (. (EntryData.getInstance) "ENABLE") self.enable_f_pUser)
  (var calendar (Calendar.getInstance))
  (var time ((. (require "allbinary_java") "new_string") ((. (require "allbinary_java") "to_string") (calendar:getTimeInMillis))))
  (values_jf:put (. (EntryData.getInstance) "LASTMODIFIED") time)
  values_jf)
(fn User.toPasswordHashMap [self]
  (self.password_pUser:toHashMap self.secret_pUser))
(fn User.validateSession [self weblisketSession]
  (weblisketSession:setAuthenticated)
  (weblisketSession:setRole (self:getRole))
  (weblisketSession:setUserName (self:getUserName))
  (values))
(fn User.updateSession [self weblisketSession] nil)
(fn User.isSessionValid [self]
  true)
(fn User.getKey [self]
  self.userName_pUser)
(fn User.toValidationInfoDoc [self]
  nil)
(fn User.toValidationInfoNode [self document]
  nil)
(fn User.getUserConfigurationInterface [self]
  self.userConfigurationInterface_pUser)
(fn User.setUserConfigurationInterface [self userConfigurationInterface]
  (set self.userConfigurationInterface_pUser userConfigurationInterface))
User

