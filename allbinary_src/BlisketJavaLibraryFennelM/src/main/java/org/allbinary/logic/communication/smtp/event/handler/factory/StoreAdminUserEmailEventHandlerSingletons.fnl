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
;; package org.allbinary.logic.communication.smtp.event.handler.factory
(var StoreAdminUserEmailEventHandlerSingletons {})
(tset package.loaded "org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons" StoreAdminUserEmailEventHandlerSingletons)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var UserEntityFactory (java_lazy "org.allbinary.data.tables.user.UserEntityFactory"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var UserEmailEventNameData (java_lazy "org.allbinary.logic.communication.smtp.event.UserEmailEventNameData"))
(var EmailEventHandlerUtil (java_lazy "org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil"))
(var UserEmailEventHandler (java_lazy "org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set StoreAdminUserEmailEventHandlerSingletons.__index StoreAdminUserEmailEventHandlerSingletons)
(set StoreAdminUserEmailEventHandlerSingletons.className "StoreAdminUserEmailEventHandlerSingletons")
(set StoreAdminUserEmailEventHandlerSingletons.javaClassName "org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons")
(fn StoreAdminUserEmailEventHandlerSingletons._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.userEmailEventHandlerHashMap (: (StdUtil.getInstance) "createHashMap")))
(fn StoreAdminUserEmailEventHandlerSingletons.getInstance []
  StoreAdminUserEmailEventHandlerSingletons.instance_f)
(set StoreAdminUserEmailEventHandlerSingletons.getInstance__static StoreAdminUserEmailEventHandlerSingletons.getInstance)
(fn StoreAdminUserEmailEventHandlerSingletons._jinit [self]
  (StoreAdminUserEmailEventHandlerSingletons._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
    (do
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)))
  self)
(fn StoreAdminUserEmailEventHandlerSingletons.new [...]
  (var self (setmetatable {} StoreAdminUserEmailEventHandlerSingletons))
  (StoreAdminUserEmailEventHandlerSingletons._jinit self ...)
  self)
(fn StoreAdminUserEmailEventHandlerSingletons.getInstance [self userEmailEventNameData abeClientInformation storeFrontInterface]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
    (do
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.GET_INSTANCE)))
  (var userEmailEventHandler (self.userEmailEventHandlerHashMap:get userEmailEventNameData))
  (if (rawequal userEmailEventHandler nil)
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
        (do
          (self.logUtil:putF "Creating New Named UserEmailEventHandler" self self.commonStrings.GET_INSTANCE)))
      (var userVector (: (UserEntityFactory.getInstance) "getStoreManagers" storeFrontInterface))
      (var newUserEmailEventHandler (: (EmailEventHandlerUtil.getInstance) "getEventHandler" abeClientInformation userEmailEventNameData userVector))
      (self.userEmailEventHandlerHashMap:put userEmailEventNameData newUserEmailEventHandler)
      newUserEmailEventHandler)
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
        (do
          (self.logUtil:putF "Returning existing UserEmailEventHandler" self self.commonStrings.GET_INSTANCE)))
      userEmailEventHandler)))
(set StoreAdminUserEmailEventHandlerSingletons.getInstance__instance StoreAdminUserEmailEventHandlerSingletons.getInstance)
(fn StoreAdminUserEmailEventHandlerSingletons.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (StoreAdminUserEmailEventHandlerSingletons.getInstance__static))
    (do
      (StoreAdminUserEmailEventHandlerSingletons.getInstance__instance ...))))
(set StoreAdminUserEmailEventHandlerSingletons.instance_f (StoreAdminUserEmailEventHandlerSingletons.new))
StoreAdminUserEmailEventHandlerSingletons

