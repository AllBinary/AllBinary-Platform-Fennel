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
(set User.__index User)
(set User.className "User")
(set User.javaClassName "org.allbinary.business.user.modules.User")
(set User.java_implements " UserInterface ")
(do
  (set User.java_interfaces (fn []
      [UserInterface])))
(fn User._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.userName nil)
    (do
      (set self.userName nil)))
  (if (= self.prefixName nil)
    (do
      (set self.prefixName nil)))
  (if (= self.firstName nil)
    (do
      (set self.firstName nil)))
  (if (= self.lastName nil)
    (do
      (set self.lastName nil)))
  (if (= self.middleName nil)
    (do
      (set self.middleName nil)))
  (if (= self.suffixName nil)
    (do
      (set self.suffixName nil)))
  (if (= self.company nil)
    (do
      (set self.company nil)))
  (if (= self.positionAtCompany nil)
    (do
      (set self.positionAtCompany nil)))
  (if (= self.mainEmail nil)
    (do
      (set self.mainEmail nil)))
  (if (= self.secondaryEmail nil)
    (do
      (set self.secondaryEmail nil)))
  (if (= self.homePhone nil)
    (do
      (set self.homePhone nil)))
  (if (= self.cellPhone nil)
    (do
      (set self.cellPhone nil)))
  (if (= self.workPhone nil)
    (do
      (set self.workPhone nil)))
  (if (= self.otherContact nil)
    (do
      (set self.otherContact nil)))
  (if (= self.electronicDevice nil)
    (do
      (set self.electronicDevice nil)))
  (if (= self.fax nil)
    (do
      (set self.fax nil)))
  (if (= self.role nil)
    (do
      (set self.role nil)))
  (if (= self.encryption nil)
    (do
      (set self.encryption nil)))
  (if (= self.secret nil)
    (do
      (set self.secret nil)))
  (if (= self.password nil)
    (do
      (set self.password nil)))
  (if (= self.enable_f nil)
    (do
      (set self.enable_f nil)))
  (if (= self.permissions nil)
    (do
      (set self.permissions nil)))
  (if (= self.userConfigurationInterface nil)
    (do
      (set self.userConfigurationInterface nil))))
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
  (set self.userConfigurationInterface (UserConfigurationInterfaceFactory.getInstance))
  (set self.password (Password.new (. (StringUtil.getInstance) "EMPTY_STRING")))
  self)
(fn User._new1_1 [self request]
  (User._init_fields self)
  (self:getFormData (: (RequestParams.new request) "toHashMap"))
  (set self.userConfigurationInterface (UserConfigurationInterfaceFactory.getInstance (self:getRole)))
  self)
(fn User._new1_2 [self userHashMap]
  (User._init_fields self)
  (self:getFormData userHashMap)
  (set self.userConfigurationInterface (UserConfigurationInterfaceFactory.getInstance (self:getRole)))
  self)
(fn User.getFormData [self userHashMap]
  (set self.userName (: (UserName.new userHashMap) "get"))
  (var stringUtil (StringUtil.getInstance))
  (var passwordString (stringUtil:getNonNull (userHashMap:get UserData.PASSWORD)))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (and (stringValidationUtil:isEmpty self.userName) (stringValidationUtil:isEmpty passwordString))
    (do
      (set self.userName (stringUtil:getNonNull (userHashMap:get WeblisketSessionData.REMOVABLEUSERNAME)))
      (set passwordString (stringUtil:getNonNull (userHashMap:get WeblisketSessionData.REMOVABLEPASSWORD)))))
  (var encryption (stringUtil:getNonNull (userHashMap:get (. (EntryData.getInstance) "ENCRYPTION"))))
  (var secret (stringUtil:getNonNull (userHashMap:get UserData.SECRET)))
  (set self.password (Password.new passwordString))
  (set self.prefixName (stringUtil:getNonNull (userHashMap:get UserData.PREFIXNAME)))
  (set self.firstName (stringUtil:getNonNull (userHashMap:get UserData.FIRSTNAME)))
  (set self.lastName (stringUtil:getNonNull (userHashMap:get UserData.LASTNAME)))
  (set self.middleName (stringUtil:getNonNull (userHashMap:get UserData.MIDDLENAME)))
  (set self.suffixName (stringUtil:getNonNull (userHashMap:get UserData.SUFFIXNAME)))
  (set self.company (stringUtil:getNonNull (userHashMap:get UserData.COMPANY)))
  (set self.positionAtCompany (stringUtil:getNonNull (userHashMap:get UserData.POSITIONATCOMPANY)))
  (set self.mainEmail (stringUtil:getNonNull (userHashMap:get UserData.MAINEMAIL)))
  (set self.secondaryEmail (stringUtil:getNonNull (userHashMap:get UserData.SECONDARYEMAIL)))
  (set self.homePhone (stringUtil:getNonNull (userHashMap:get UserData.HOMEPHONE)))
  (set self.cellPhone (stringUtil:getNonNull (userHashMap:get UserData.CELLPHONE)))
  (set self.workPhone (stringUtil:getNonNull (userHashMap:get UserData.WORKPHONE)))
  (set self.otherContact (stringUtil:getNonNull (userHashMap:get UserData.OTHERCONTACT)))
  (set self.electronicDevice (stringUtil:getNonNull (userHashMap:get UserData.ELECTRONICDEVICE)))
  (set self.fax (stringUtil:getNonNull (userHashMap:get UserData.FAX)))
  (set self.role (UserRoleB.getRole (userHashMap:get (tostring UserRoleData.NAME))))
  (set self.permissions (stringUtil:getNonNull (userHashMap:get UserData.PERMISSIONS)))
  (if (and (not (pick-values 1 (stringValidationUtil:isEmpty self.permissions))) (rawequal (or (or (and (< self.permissions (. (StoreFrontData.getInstance) "NAME")) (- 1)) (and (> self.permissions (. (StoreFrontData.getInstance) "NAME")) 1)) 0) 0))
    (do
      (set self.permissions (stringUtil:getNonNull (userHashMap:get (. (StoreFrontData.getInstance) "NAME"))))) (rawequal self.permissions nil)
    (do
      (set self.permissions "No Permissions")))
  (set self.enable_f (stringUtil:getNonNull (userHashMap:get (. (EntryData.getInstance) "ENABLE")))))
(fn User.isValid [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var valid true)
      (if (not (pick-values 1 (: (UserName.getInstance) "isValid" self.userName)))
        (do
          (set valid false)))
      (if (not (pick-values 1 (self.password:isValid)))
        (do
          (set valid false)))
      (var stringValidationUtil (StringValidationUtil.getInstance))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.firstName 1 UserData.MAXLEN)))
        (do
          (set valid false)))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.lastName 1 UserData.MAXLEN)))
        (do
          (set valid false)))
      (if (or (not (pick-values 1 (stringValidationUtil:isValidRequired self.mainEmail 1 UserData.MAXLEN))) (rawequal (- (or (string.find self.mainEmail "@" 1 true) 0) 1) (- 1)))
        (do
          (set valid false)))
      (do
        (values "__jreturn" valid)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VALIDATIONERROR"))
        (do
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put "Failed to validate form" self commonStrings.IS_VALID e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn User.validationInfo [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringValidationUtil (StringValidationUtil.getInstance))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (UserName.getValidationInfo self.userName))
      (stringBuffer:append (self.password:getValidationInfo))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.firstName 1 UserData.MAXLEN)))
        (do
          (stringBuffer:append "Please enter a valid First Name.<br />")))
      (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.lastName 1 UserData.MAXLEN)))
        (do
          (stringBuffer:append "Please enter a valid Last Name.<br />")))
      (if (or (not (pick-values 1 (stringValidationUtil:isValidRequired self.mainEmail 1 UserData.MAXLEN))) (rawequal (- (or (string.find self.mainEmail "@" 1 true) 0) 1) (- 1)))
        (do
          (stringBuffer:append "Please enter a valid email address.<br />")))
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
(fn User.setUserName [self value]
  (set self.userName value))
(fn User.setPrefixName [self value]
  (set self.prefixName value))
(fn User.setFirstName [self value]
  (set self.firstName value))
(fn User.setLastName [self value]
  (set self.lastName value))
(fn User.setMiddleName [self value]
  (set self.middleName value))
(fn User.setSuffixName [self value]
  (set self.suffixName value))
(fn User.setCompany [self value]
  (set self.company value))
(fn User.setPositionAtCompany [self value]
  (set self.positionAtCompany value))
(fn User.setMainEmail [self value]
  (set self.mainEmail value))
(fn User.setSecondaryEmail [self value]
  (set self.secondaryEmail value))
(fn User.setHomePhone [self value]
  (set self.homePhone value))
(fn User.setCellPhone [self value]
  (set self.cellPhone value))
(fn User.setWorkPhone [self value]
  (set self.workPhone value))
(fn User.setOtherContact [self value]
  (set self.otherContact value))
(fn User.setElectronicContact [self value]
  (set self.electronicDevice value))
(fn User.setFax [self value]
  (set self.fax value))
(fn User.setRole [self role]
  (set self.role role))
(fn User.setPermissions [self value]
  (set self.permissions value))
(fn User.setEncryption [self value]
  (set self.encryption value))
(fn User.setSecret [self value]
  (set self.secret value))
(fn User.setPassword [self value]
  (: self.password "set" value)
  (values))
(fn User.enable [self]
  (self:setEnable "Yes")
  (values))
(fn User.disable [self]
  (self:setEnable "No")
  (values))
(fn User.setEnable [self enable]
  (set self.enable_f enable))
(fn User.getUserName [self]
  self.userName)
(fn User.getPrefixName [self]
  self.prefixName)
(fn User.getFirstName [self]
  self.firstName)
(fn User.getLastName [self]
  self.lastName)
(fn User.getMiddleName [self]
  self.middleName)
(fn User.getSuffixName [self]
  self.suffixName)
(fn User.getCompany [self]
  self.company)
(fn User.getPositionAtCompany [self]
  self.positionAtCompany)
(fn User.getMainEmail [self]
  self.mainEmail)
(fn User.getSecondaryEmail [self]
  self.secondaryEmail)
(fn User.getHomePhone [self]
  self.homePhone)
(fn User.getCellPhone [self]
  self.cellPhone)
(fn User.getWorkPhone [self]
  self.workPhone)
(fn User.getOtherContact [self]
  self.otherContact)
(fn User.getElectronicContact [self]
  self.electronicDevice)
(fn User.getFax [self]
  self.fax)
(fn User.getRole [self]
  self.role)
(fn User.getPermissions [self]
  self.permissions)
(fn User.getEncryption [self]
  self.encryption)
(fn User.getSecret [self]
  self.secret)
(fn User.getPassword [self]
  (self.password:get))
(fn User.toVector [self]
  (var values_jf (BasicArrayListD.new))
  (values_jf:add self.userName)
  (values_jf:add self.prefixName)
  (values_jf:add self.firstName)
  (values_jf:add self.lastName)
  (values_jf:add self.middleName)
  (values_jf:add self.suffixName)
  (values_jf:add self.company)
  (values_jf:add self.positionAtCompany)
  (values_jf:add self.mainEmail)
  (values_jf:add self.secondaryEmail)
  (values_jf:add self.homePhone)
  (values_jf:add self.cellPhone)
  (values_jf:add self.workPhone)
  (values_jf:add self.otherContact)
  (values_jf:add self.electronicDevice)
  (values_jf:add self.fax)
  (values_jf:add (tostring (self:getRole)))
  (var userConfigurationDomDocumentMapping (UserConfigurationDomDocumentMapping.new (self:getUserConfigurationInterface)))
  (values_jf:add (userConfigurationDomDocumentMapping:toDomDocumentString))
  (values_jf:add self.permissions)
  (values_jf:addAllList (self.password:toVector self.secret))
  (values_jf:add self.enable_f)
  (var calendar (Calendar.getInstance))
  (var time (tostring (tostring (calendar:getTimeInMillis))))
  (values_jf:add time)
  (values_jf:add time)
  values_jf)
(fn User.toHashMap [self]
  (var values_jf (: (StdUtil.getInstance) "createHashMap"))
  (values_jf:put UserData.USERNAME self.userName)
  (values_jf:put UserData.PREFIXNAME self.prefixName)
  (values_jf:put UserData.FIRSTNAME self.firstName)
  (values_jf:put UserData.LASTNAME self.lastName)
  (values_jf:put UserData.MIDDLENAME self.middleName)
  (values_jf:put UserData.SUFFIXNAME self.suffixName)
  (values_jf:put UserData.COMPANY self.company)
  (values_jf:put UserData.POSITIONATCOMPANY self.positionAtCompany)
  (values_jf:put UserData.MAINEMAIL self.mainEmail)
  (values_jf:put UserData.SECONDARYEMAIL self.secondaryEmail)
  (values_jf:put UserData.HOMEPHONE self.homePhone)
  (values_jf:put UserData.CELLPHONE self.cellPhone)
  (values_jf:put UserData.WORKPHONE self.workPhone)
  (values_jf:put UserData.OTHERCONTACT self.otherContact)
  (values_jf:put UserData.ELECTRONICDEVICE self.electronicDevice)
  (values_jf:put UserData.FAX self.fax)
  (if (not (rawequal (self:getRole) nil))
    (do
      (values_jf:put (tostring UserRoleData.NAME) (tostring (self:getRole)))))
  (var userConfigurationDomDocumentMapping (UserConfigurationDomDocumentMapping.new (self:getUserConfigurationInterface)))
  (values_jf:put UserData.CONFIGURATION (userConfigurationDomDocumentMapping:toDomDocumentString))
  (values_jf:put UserData.PERMISSIONS self.permissions)
  (values_jf:putAll (self.password:toHashMap self.secret))
  (values_jf:put (. (EntryData.getInstance) "ENABLE") self.enable_f)
  (var calendar (Calendar.getInstance))
  (var time (tostring (tostring (calendar:getTimeInMillis))))
  (values_jf:put (. (EntryData.getInstance) "LASTMODIFIED") time)
  values_jf)
(fn User.toPasswordHashMap [self]
  (self.password:toHashMap self.secret))
(fn User.validateSession [self weblisketSession]
  (weblisketSession:setAuthenticated)
  (weblisketSession:setRole (self:getRole))
  (weblisketSession:setUserName (self:getUserName))
  (values))
(fn User.updateSession [self weblisketSession] nil)
(fn User.isSessionValid [self]
  true)
(fn User.getKey [self]
  self.userName)
(fn User.toValidationInfoDoc [self]
  nil)
(fn User.toValidationInfoNode [self document]
  nil)
(fn User.getUserConfigurationInterface [self]
  self.userConfigurationInterface)
(fn User.setUserConfigurationInterface [self userConfigurationInterface]
  (set self.userConfigurationInterface userConfigurationInterface))
User

