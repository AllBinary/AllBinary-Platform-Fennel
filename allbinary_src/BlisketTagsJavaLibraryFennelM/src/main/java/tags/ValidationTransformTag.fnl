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
;; package tags
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ValidationTransformTag {})
(tset package.loaded "tags.ValidationTransformTag" ValidationTransformTag)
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
(var AbResponseHandler (java_lazy "org.allbinary.logic.communication.http.request.AbResponseHandler"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
(var ValidatedViewHelperFactory (java_lazy "taghelpers.ValidatedViewHelperFactory"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformTag (require "tags.TransformTag"))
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
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set ValidationTransformTag.__index ValidationTransformTag)
(set ValidationTransformTag.className "ValidationTransformTag")
(set ValidationTransformTag.javaClassName "tags.ValidationTransformTag")
(setmetatable ValidationTransformTag {"__index" TransformTag})
(fn ValidationTransformTag._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.xslFile nil)
    (do
      (set self.xslFile nil)))
  (if (= self.logic nil)
    (do
      (set self.logic false))))
(fn ValidationTransformTag._jinit [self]
  (java_super_init TransformTag self (ValidatedViewHelperFactory.new))
  (ValidationTransformTag._init_fields self)
  (set self.logic true)
  self)
(fn ValidationTransformTag.new [...]
  (var self (setmetatable {} ValidationTransformTag))
  (ValidationTransformTag._jinit self ...)
  self)
(fn ValidationTransformTag.setXsl [self value]
  (set self.xslFile value)
  (self:setTemplateFile self.xslFile)
  (values))
(do
  (java_overload ValidationTransformTag "setXsl" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn ValidationTransformTag.setLogic [self logic]
  (set self.logic logic))
(do
  (java_overload ValidationTransformTag "setLogic" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn ValidationTransformTag.isValid [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var helperClass (getmetatable (self:getHelper)))
      (var method (helperClass:getMethod self.commonStrings.IS_VALID nil))
      (var result (method:invoke (self:getHelper) nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.IS_VALID e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload ValidationTransformTag "isValid" 0)
(fn ValidationTransformTag.validationInfo [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var addressHelperClass (getmetatable (self:getHelper)))
      (var method (addressHelperClass:getMethod "validationInfo" nil))
      (var result (method:invoke (self:getHelper) nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "validationInfo()" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload ValidationTransformTag "validationInfo" 0)
(fn ValidationTransformTag.doStartTag [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
        (do
          (var stringBuffer (StringMaker.new))
          (var request (self.pageContext:getRequest))
          (stringBuffer:append "ValidationViewTag Start For: ")
          (stringBuffer:append (self:getName))
          (stringBuffer:append "\nView FIle: ")
          (stringBuffer:append (self:getObjectFile))
          (stringBuffer:append "\nRequest URI: ")
          (stringBuffer:append (request:getRequestURI))
          (self.logUtil:putF (tostring stringBuffer) self self.tagStrings.DO_START_TAG)))
      (self:setHelper)
      (if (self:isValid)
        (do
          ((java_super TransformTag "doStartTag" 0) self)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
            (do
              (var stringBuffer (StringMaker.new))
              (stringBuffer:append "View File: ")
              (stringBuffer:append (self:getObjectFile))
              (stringBuffer:append "\nLogic includes body if true=")
              (stringBuffer:appendboolean self.logic)
              (self.logUtil:putF (tostring stringBuffer) self self.tagStrings.DO_START_TAG)))
          (if self.logic
            (do
              (do
                (values "__jreturn" self.EVAL_BODY_INCLUDE)))
            (do
              (do
                (values "__jreturn" self.SKIP_BODY)))))
        (do
          (: (self.pageContext:getOut) "print" (self:validationInfo))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
            (do
              (var stringBuffer (StringMaker.new))
              (stringBuffer:append "View File: ")
              (stringBuffer:append (self:getObjectFile))
              (stringBuffer:append "\nisValid()=false")
              (stringBuffer:append "\nLogic skips body if true=")
              (stringBuffer:appendboolean self.logic)
              (self.logUtil:putF (tostring stringBuffer) self self.tagStrings.DO_START_TAG)))
          (if self.logic
            (do
              (do
                (values "__jreturn" self.SKIP_BODY)))
            (do
              (do
                (values "__jreturn" self.EVAL_BODY_INCLUDE)))))))))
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
(java_overload ValidationTransformTag "doStartTag" 0)
(fn ValidationTransformTag.doEndTag [self]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
    (do
      (self.logUtil:putF "Tag Ended" self "doEndTag")))
  (set self.logic true)
  ((java_super TransformTag "doEndTag" 0) self))
(java_overload ValidationTransformTag "doEndTag" 0)
ValidationTransformTag

