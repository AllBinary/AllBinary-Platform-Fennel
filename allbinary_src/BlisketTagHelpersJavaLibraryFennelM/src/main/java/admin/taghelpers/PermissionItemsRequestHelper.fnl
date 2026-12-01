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
;; package admin.taghelpers
(var PermissionItemsRequestHelper {})
(tset package.loaded "admin.taghelpers.PermissionItemsRequestHelper" PermissionItemsRequestHelper)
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
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var PermissionItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.permission.PermissionItemData"))
(var PermissionItemsEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntityFactory"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var ModifyTable (require "admin.taghelpers.ModifyTable"))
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
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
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
(set PermissionItemsRequestHelper.__index PermissionItemsRequestHelper)
(set PermissionItemsRequestHelper.className "PermissionItemsRequestHelper")
(set PermissionItemsRequestHelper.javaClassName "admin.taghelpers.PermissionItemsRequestHelper")
(setmetatable PermissionItemsRequestHelper {"__index" ModifyTable})
(fn PermissionItemsRequestHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.basicItemData (BasicItemData.getInstance))
  (if (= self.request nil)
    (do
      (set self.request nil)))
  (if (= self.id nil)
    (do
      (set self.id nil)))
  (if (= self.enabled nil)
    (do
      (set self.enabled nil)))
  (if (= self.number nil)
    (do
      (set self.number nil)))
  (if (= self.who nil)
    (do
      (set self.who nil)))
  (if (= self.what nil)
    (do
      (set self.what nil)))
  (if (= self.type nil)
    (do
      (set self.type nil)))
  (if (= self.remoteAddr nil)
    (do
      (set self.remoteAddr nil)))
  (if (= self.startTime nil)
    (do
      (set self.startTime nil)))
  (if (= self.endTime nil)
    (do
      (set self.endTime nil)))
  (if (= self.price nil)
    (do
      (set self.price nil)))
  (if (= self.timeEntered nil)
    (do
      (set self.timeEntered nil)))
  (if (= self.lastModified nil)
    (do
      (set self.lastModified nil))))
(fn PermissionItemsRequestHelper._jinit [self hashMap pageContext]
  (java_super_init ModifyTable self)
  (PermissionItemsRequestHelper._init_fields self)
  (set self.request (pageContext:getRequest))
  (self:getFormData)
  self)
(fn PermissionItemsRequestHelper.new [...]
  (var self (setmetatable {} PermissionItemsRequestHelper))
  (PermissionItemsRequestHelper._jinit self ...)
  self)
(fn PermissionItemsRequestHelper.getFormData [self]
  (set self.id (self.request:getParameter self.basicItemData.ID))
  (set self.number (self.request:getParameter self.basicItemData.NUMBER))
  (set self.enabled (self.request:getParameter (. (EntryData.getInstance) "ENABLE")))
  (set self.who (self.request:getParameter PermissionItemData.WHO))
  (set self.what (self.request:getParameter PermissionItemData.WHAT))
  (set self.type (self.request:getParameter PermissionItemData.TYPE))
  (set self.remoteAddr (self.request:getParameter PermissionItemData.REMOTE_ADDR))
  (set self.startTime (self.request:getParameter PermissionItemData.START_TIME))
  (set self.endTime (self.request:getParameter PermissionItemData.END_TIME))
  (set self.price (self.request:getParameter self.basicItemData.PRICE))
  (set self.timeEntered (self.request:getParameter (. (EntryData.getInstance) "TIMECREATED")))
  (set self.lastModified (self.request:getParameter (. (EntryData.getInstance) "LASTMODIFIED"))))
(java_overload PermissionItemsRequestHelper "getFormData" 0)
(fn PermissionItemsRequestHelper.getHashMap [self]
  (var values_jf (: (StdUtil.getInstance) "createHashMap"))
  (values_jf:put self.basicItemData.ID self.id)
  (values_jf:put self.basicItemData.NUMBER self.number)
  (values_jf:put (. (EntryData.getInstance) "ENABLE") self.enabled)
  (values_jf:put PermissionItemData.WHO self.who)
  (values_jf:put PermissionItemData.WHAT self.what)
  (values_jf:put PermissionItemData.TYPE self.type)
  (values_jf:put PermissionItemData.REMOTE_ADDR self.remoteAddr)
  (values_jf:put PermissionItemData.START_TIME self.startTime)
  (values_jf:put PermissionItemData.END_TIME self.endTime)
  (values_jf:put self.basicItemData.PRICE self.price)
  (var calendar (Calendar.getInstance))
  (var time (tostring (tostring (calendar:getTimeInMillis))))
  (values_jf:put (. (EntryData.getInstance) "LASTMODIFIED") time)
  values_jf)
(java_overload PermissionItemsRequestHelper "getHashMap" 0)
(fn PermissionItemsRequestHelper.insert [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var calendar (Calendar.getInstance))
      (var time (tostring (tostring (calendar:getTimeInMillis))))
      (var values_jf (BasicArrayListD.new))
      (values_jf:add self.id)
      (values_jf:add self.number)
      (values_jf:add self.enabled)
      (values_jf:add self.who)
      (values_jf:add self.what)
      (values_jf:add self.type)
      (values_jf:add self.remoteAddr)
      (values_jf:add self.startTime)
      (values_jf:add self.endTime)
      (values_jf:add self.price)
      (values_jf:add time)
      (values_jf:add time)
      (: (: (PermissionItemsEntityFactory.getInstance) "getPermissionItemsEntityInstance") "insert" values_jf)
      (var success (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Successfully inserted ") ((. (require "allbinary_java") "to_string") self.id))) ((. (require "allbinary_java") "to_string") " into items table")))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "insert()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Failed to insert ") ((. (require "allbinary_java") "to_string") self.id))) ((. (require "allbinary_java") "to_string") " into items table")))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "inserts()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload PermissionItemsRequestHelper "insert" 0)
(fn PermissionItemsRequestHelper.delete [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (: (PermissionItemsEntityFactory.getInstance) "getPermissionItemsEntityInstance") "delete" self.id)
      (var success "Successfully deleted")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "delete()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to delete")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "delete()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload PermissionItemsRequestHelper "delete" 0)
(fn PermissionItemsRequestHelper.update [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Update Pricing Successful")
      (var values_jf (self:getHashMap))
      (: (: (PermissionItemsEntityFactory.getInstance) "getPermissionItemsEntityInstance") "update" values_jf)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF (tostring (: (: (: (StringMaker.new) "append" self.id) "append" (. (CommonSeps.getInstance) "SPACE")) "append" success)) self "update()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error (.. ((. (require "allbinary_java") "to_string") "Failed to update: ") ((. (require "allbinary_java") "to_string") self.id)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "update()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload PermissionItemsRequestHelper "update" 0)
PermissionItemsRequestHelper

