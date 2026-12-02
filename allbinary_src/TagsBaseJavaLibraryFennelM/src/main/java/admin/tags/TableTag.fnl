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
;; package admin.tags
(var TableTag {})
(tset package.loaded "admin.tags.TableTag" TableTag)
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
(var Method (java_lazy "java.lang.reflect.Method"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var JspTagException (java_lazy "javax.servlet.jsp.JspTagException"))
(var TagHelperFactoryInterface (java_lazy "admin.taghelpers.TagHelperFactoryInterface"))
(var AbResponseHandler (java_lazy "org.allbinary.logic.communication.http.request.AbResponseHandler"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SqlStrings (java_lazy "org.allbinary.logic.communication.sql.SqlStrings"))
(var BooleanUtil (java_lazy "org.allbinary.logic.java.bool.BooleanUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
(var PropertiesTag (require "tags.PropertiesTag"))
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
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
(set TableTag.__index TableTag)
(set TableTag.className "TableTag")
(set TableTag.javaClassName "admin.tags.TableTag")
(setmetatable TableTag {"__index" PropertiesTag})
(fn TableTag._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.enabled nil)
    (do
      (set self.enabled nil)))
  (if (= self.tagHelperFactoryInterface nil)
    (do
      (set self.tagHelperFactoryInterface nil)))
  (if (= self.tagRequestHelperFactoryInterface nil)
    (do
      (set self.tagRequestHelperFactoryInterface nil)))
  (if (= self.requestObject nil)
    (do
      (set self.requestObject nil)))
  (if (= self.current nil)
    (do
      (set self.current nil)))
  (if (= self.total nil)
    (do
      (set self.total nil))))
(fn TableTag._jinit [self]
  (java_super_init PropertiesTag self)
  (TableTag._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
    (do
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)))
  self)
(fn TableTag.new [...]
  (var self (setmetatable {} TableTag))
  (TableTag._jinit self ...)
  self)
(fn TableTag.setIsSelected [self enabled]
  (set self.enabled enabled))
(do
  (java_overload TableTag "setIsSelected" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TableTag.isEnabled [self]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" self.enabled)))
    (do
      (if (or (: (BooleanUtil.getInstance) "getFromString" self.enabled) (rawequal (or (or (and (< self.enabled "on") (- 1)) (and (> self.enabled "on") 1)) 0) 0))
        (do
          (set jf_ret_25 true) (set jf_val_25 true)))))
  (if jf_ret_25 jf_val_25
    (do
    false)))
(java_overload TableTag "isEnabled" 0)
(fn TableTag.setTagHelperFactory [self tagHelperFactoryInterface]
  (set self.tagHelperFactoryInterface tagHelperFactoryInterface))
(do
  (java_overload TableTag "setTagHelperFactory" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TagHelperFactoryInterface"))))))
(fn TableTag.getTagHelperFactoryInterface [self]
  self.tagHelperFactoryInterface)
(java_overload TableTag "getTagHelperFactoryInterface" 0)
(fn TableTag.setTagRequestHelperFactory [self tagHelperFactoryInterface]
  (set self.tagRequestHelperFactoryInterface tagHelperFactoryInterface))
(do
  (java_overload TableTag "setTagRequestHelperFactory" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TagHelperFactoryInterface"))))))
(fn TableTag.getTagRequestHelperFactoryInterface [self]
  self.tagRequestHelperFactoryInterface)
(java_overload TableTag "getTagRequestHelperFactoryInterface" 0)
(fn TableTag.setCurrent [self current]
  (set self.current current))
(do
  (java_overload TableTag "setCurrent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn TableTag.getCurrent [self]
  self.current)
(java_overload TableTag "getCurrent" 0)
(fn TableTag.setTotal [self total]
  (set self.total total))
(do
  (java_overload TableTag "setTotal" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn TableTag.getTotal [self]
  self.total)
(java_overload TableTag "getTotal" 0)
(fn TableTag.drop [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (self:getTagHelperFactoryInterface) "getInstance" (self:getPropertiesHashMap) self.pageContext))
      (var addressHelperClass (getmetatable anyType))
      (var method (addressHelperClass:getMethod "drop" nil))
      (var result (method:invoke anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to drop table")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.DROP e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload TableTag "drop" 0)
(fn TableTag.create [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (self:getTagHelperFactoryInterface) "getInstance" (self:getPropertiesHashMap) self.pageContext))
      (var addressHelperClass (getmetatable anyType))
      (var method (addressHelperClass:getMethod "create" nil))
      (var result (method:invoke anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to create table")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "create()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload TableTag "create" 0)
(fn TableTag.restore [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (self:getTagHelperFactoryInterface) "getInstance" (self:getPropertiesHashMap) self.pageContext))
      (var addressHelperClass (getmetatable anyType))
      (var method (addressHelperClass:getMethod "restore" nil))
      (var result (method:invoke anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to restore backup")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "restore()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload TableTag "restore" 0)
(fn TableTag.backup [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (self:getTagHelperFactoryInterface) "getInstance" (self:getPropertiesHashMap) self.pageContext))
      (var addressHelperClass (getmetatable anyType))
      (var method (addressHelperClass:getMethod "backup" nil))
      (var result (method:invoke anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to make backup")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "backup()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload TableTag "backup" 0)
(fn TableTag.insert [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var helperClass (getmetatable self.requestObject))
      (var method (helperClass:getMethod "insert" nil))
      (var result (method:invoke self.requestObject nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to insert")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "insert()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload TableTag "insert" 0)
(fn TableTag.delete [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var helperClass (getmetatable self.requestObject))
      (var method (helperClass:getMethod self.commonStrings.delete nil))
      (var result (method:invoke self.requestObject nil))
      (do
        (values "__jreturn" result)))))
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
(java_overload TableTag "delete" 0)
(fn TableTag.update [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var helperClass (getmetatable self.requestObject))
      (var method (helperClass:getMethod "update" nil))
      (var result (method:invoke self.requestObject nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to update")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "update()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload TableTag "update" 0)
(fn TableTag.doStartTag [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_57 false)
      (var jf_pack_57 nil)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
        (do
          (var request (self.pageContext:getRequest))
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "TableTag Helper: ")
          (stringBuffer:append (or (. (getmetatable (self:getTagHelperFactoryInterface)) "javaClassName") (. (getmetatable (self:getTagHelperFactoryInterface)) "className")))
          (stringBuffer:append " Request URI: ")
          (stringBuffer:append (request:getRequestURI))
          (self.logUtil:putF (tostring stringBuffer) self self.tagStrings.DO_START_TAG)))
      (if (not (rawequal (self:getTagRequestHelperFactoryInterface) nil))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "TableTag RequestHelper: ") ((. (require "allbinary_java") "to_string") (or (. (getmetatable (self:getTagRequestHelperFactoryInterface)) "javaClassName") (. (getmetatable (self:getTagRequestHelperFactoryInterface)) "className")))) self self.tagStrings.DO_START_TAG))))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
            (do
              (self.logUtil:putF "TableTag RequestHelper: null" self self.tagStrings.DO_START_TAG)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "TableTag this.getCommand(): ") ((. (require "allbinary_java") "to_string") (self:getCommand))) self self.tagStrings.DO_START_TAG)))
      (if (self:isEnabled)
        (do
          (if (not (rawequal (self:getCommand) nil))
            (do
              (if (or (or (or (or (rawequal (: (self:getCommand) "compareTo" self.commonStrings.INSERT) 0) (rawequal (: (self:getCommand) "compareTo" (. (SqlStrings.getInstance) "INSERT_INTO")) 0)) (rawequal (: (self:getCommand) "compareTo" self.commonStrings.DELETE) 0)) (rawequal (: (self:getCommand) "compareTo" self.commonStrings.UPDATE) 0)) (rawequal (: (self:getCommand) "compareTo" (. (SqlStrings.getInstance) "UPDATE")) 0))
                (do
                  (set self.requestObject (: (self:getTagRequestHelperFactoryInterface) "getInstance" (self:getPropertiesHashMap) self.pageContext))))
              (if (or (rawequal (: (self:getCommand) "compareTo" self.commonStrings.INSERT) 0) (rawequal (: (self:getCommand) "compareTo" (. (SqlStrings.getInstance) "INSERT_INTO")) 0))
                (do
                  (self:insert)) (rawequal (: (self:getCommand) "compareTo" self.commonStrings.DELETE) 0)
                (do
                  (self:delete)) (or (rawequal (: (self:getCommand) "compareTo" self.commonStrings.UPDATE) 0) (rawequal (: (self:getCommand) "compareTo" (. (SqlStrings.getInstance) "UPDATE")) 0))
                (do
                  (self:update)))
              (if (rawequal (: (self:getCommand) "compareTo" GLOBALS2.BACKUP) 0)
                (do
                  (var output (self:backup))
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGEXTRAOUTPUT"))
                    (do
                      (: (self.pageContext:getOut) "print" (.. ((. (require "allbinary_java") "to_string") output) ((. (require "allbinary_java") "to_string") "<br />")))))
                  (do
                    (set jf_ret_57 true) (set jf_pack_57 (table.pack "__jreturn" self.SKIP_BODY)))) (rawequal (: (self:getCommand) "compareTo" GLOBALS2.RESTORE) 0)
                (do
                  (: (self:getPropertiesHashMap) "put" "current" (self:getCurrent))
                  (: (self:getPropertiesHashMap) "put" "total" (self:getTotal))
                  (var output (self:restore))
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGEXTRAOUTPUT"))
                    (do
                      (: (self.pageContext:getOut) "print" (.. ((. (require "allbinary_java") "to_string") output) ((. (require "allbinary_java") "to_string") "<br />")))))
                  (do
                    (set jf_ret_57 true) (set jf_pack_57 (table.pack "__jreturn" self.SKIP_BODY)))) (rawequal (: (self:getCommand) "compareTo" self.commonStrings.DROP) 0)
                (do
                  (var output (self:drop))
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGEXTRAOUTPUT"))
                    (do
                      (: (self.pageContext:getOut) "print" (.. ((. (require "allbinary_java") "to_string") output) ((. (require "allbinary_java") "to_string") "<br />")))))
                  (do
                    (set jf_ret_57 true) (set jf_pack_57 (table.pack "__jreturn" self.SKIP_BODY)))) (rawequal (: (self:getCommand) "compareTo" self.commonStrings.CREATE) 0)
                (do
                  (var output (self:create))
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGEXTRAOUTPUT"))
                    (do
                      (: (self.pageContext:getOut) "print" (.. ((. (require "allbinary_java") "to_string") output) ((. (require "allbinary_java") "to_string") "<br />")))))
                  (do
                    (set jf_ret_57 true) (set jf_pack_57 (table.pack "__jreturn" self.SKIP_BODY)))) (rawequal (: (self:getCommand) "compareTo" self.commonStrings.INSERT) 0)
                (do
                  (var output (self:insert))
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGEXTRAOUTPUT"))
                    (do
                      (: (self.pageContext:getOut) "print" (.. ((. (require "allbinary_java") "to_string") output) ((. (require "allbinary_java") "to_string") "<br />")))))) (rawequal (: (self:getCommand) "compareTo" self.commonStrings.DELETE) 0)
                (do
                  (var output (self:delete))
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGEXTRAOUTPUT"))
                    (do
                      (: (self.pageContext:getOut) "print" (.. ((. (require "allbinary_java") "to_string") output) ((. (require "allbinary_java") "to_string") "<br />")))))) (rawequal (: (self:getCommand) "compareTo" self.commonStrings.UPDATE) 0)
                (do
                  (var output (self:update))
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGEXTRAOUTPUT"))
                    (do
                      (: (self.pageContext:getOut) "print" (.. ((. (require "allbinary_java") "to_string") output) ((. (require "allbinary_java") "to_string") "<br />")))))))))))
      (if jf_ret_57 (if jf_pack_57 (table.unpack jf_pack_57 1 jf_pack_57.n))
        (do
        (do
          (values "__jreturn" self.EVAL_BODY_INCLUDE)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (AbResponseHandler.sendJspTagLicensingRedirect self.pageContext e)
      self.SKIP_BODY)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload TableTag "doStartTag" 0)
TableTag

