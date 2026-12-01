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
;; package org.allbinary.business.user.quoterequest
(var QuoteRequest {})
(tset package.loaded "org.allbinary.business.user.quoterequest.QuoteRequest" QuoteRequest)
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
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var QuoteRequestData (java_lazy "org.allbinary.business.quoterequest.QuoteRequestData"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var QuoteRequestIdGenerator (java_lazy "org.allbinary.data.generator.QuoteRequestIdGenerator"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlData (java_lazy "org.allbinary.logic.communication.sql.AbSqlData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set QuoteRequest.__index QuoteRequest)
(set QuoteRequest.className "QuoteRequest")
(set QuoteRequest.javaClassName "org.allbinary.business.user.quoterequest.QuoteRequest")
(fn QuoteRequest._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.id nil)
    (do
      (set self.id nil)))
  (if (= self.userName nil)
    (do
      (set self.userName nil)))
  (if (= self.projectInfo nil)
    (do
      (set self.projectInfo nil)))
  (if (= self.userComments nil)
    (do
      (set self.userComments nil)))
  (if (= self.budget nil)
    (do
      (set self.budget nil)))
  (if (= self.timeFrame nil)
    (do
      (set self.timeFrame nil)))
  (if (= self.comments nil)
    (do
      (set self.comments nil))))
(fn QuoteRequest._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (QuoteRequest._new2 self ...)) (= count 1)
    (do
      (QuoteRequest._new1 self ...))
    (do
      (error (.. "No constructor of QuoteRequest takes " (.. count " arguments")))
      (values))))
(fn QuoteRequest.new [...]
  (var self (setmetatable {} QuoteRequest))
  (QuoteRequest._jinit self ...)
  self)
(fn QuoteRequest._new2 [self userName request]
  (QuoteRequest._init_fields self)
  (var quoteRequestData (QuoteRequestData.getInstance))
  (set self.id (: (QuoteRequestIdGenerator.new) "getNext"))
  (self:setUserName userName)
  (self:setProjectInfo (request:getParameter quoteRequestData.PROJECT_INFO))
  (self:setUserComments (request:getParameter quoteRequestData.CUSTOMER_COMMENTS))
  (self:setBudget (request:getParameter quoteRequestData.BUDGET))
  (self:setTimeFrame (request:getParameter quoteRequestData.TIMEFRAME))
  (self:setComments (request:getParameter quoteRequestData.COMMENTS))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Created with: ") ((. (require "allbinary_java") "to_string") (self:toHashMap))) self self.commonStrings.CONSTRUCTOR)))
  self)
(fn QuoteRequest._new1 [self hashMap]
  (QuoteRequest._init_fields self)
  (var quoteRequestData (QuoteRequestData.getInstance))
  (set self.id (hashMap:get quoteRequestData.ID))
  (self:setUserName (hashMap:get UserData.USERNAME))
  (self:setProjectInfo (hashMap:get quoteRequestData.PROJECT_INFO))
  (self:setUserComments (hashMap:get quoteRequestData.CUSTOMER_COMMENTS))
  (self:setBudget (hashMap:get quoteRequestData.BUDGET))
  (self:setTimeFrame (hashMap:get quoteRequestData.TIMEFRAME))
  (self:setComments (hashMap:get quoteRequestData.COMMENTS))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Created with: ") ((. (require "allbinary_java") "to_string") (self:toHashMap))) self self.commonStrings.CONSTRUCTOR)))
  self)
(fn QuoteRequest.isValid [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var valid true)
      (if (or (or (rawequal self.userName nil) (< (length self.userName) 4)) (> (length self.userName) 250))
        (do
          (set valid false)))
      (if (or (or (rawequal self.projectInfo nil) (< (length self.projectInfo) 0)) (> (length self.projectInfo) AbSqlData.MAXBLOB))
        (do
          (set valid false)))
      (if (or (or (rawequal self.userComments nil) (< (length self.userComments) 0)) (> (length self.userComments) AbSqlData.MAXBLOB))
        (do
          (set valid false)))
      (if (or (or (rawequal self.budget nil) (< (length self.budget) 0)) (> (length self.budget) AbSqlData.MAXBLOB))
        (do
          (set valid false)))
      (if (or (or (rawequal self.timeFrame nil) (< (length self.timeFrame) 0)) (> (length self.timeFrame) AbSqlData.MAXBLOB))
        (do
          (set valid false)))
      (if (or (or (rawequal self.comments nil) (< (length self.comments) 0)) (> (length self.comments) AbSqlData.MAXBLOB))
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
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put "Failed to validate form" self self.commonStrings.IS_VALID e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn QuoteRequest.validationInfo [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (if (or (or (rawequal self.userName nil) (< (length self.userName) 4)) (> (length self.userName) 250))
        (do
          (stringBuffer:append "Please enter a User Name with more than 4 characters.<br>")))
      (if (or (or (rawequal self.projectInfo nil) (< (length self.projectInfo) 0)) (> (length self.projectInfo) AbSqlData.MAXBLOB))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Please enter Project Info with less than ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXBLOB))) ((. (require "allbinary_java") "to_string") " characters.<br>")))))
      (if (or (or (rawequal self.userComments nil) (< (length self.userComments) 0)) (> (length self.userComments) AbSqlData.MAXBLOB))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Please enter User Comments with less than ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXBLOB))) ((. (require "allbinary_java") "to_string") " characters.<br>")))))
      (if (or (or (rawequal self.budget nil) (< (length self.budget) 0)) (> (length self.budget) AbSqlData.MAXBLOB))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Please enter Budget with less than ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXBLOB))) ((. (require "allbinary_java") "to_string") " characters.<br>")))))
      (if (or (or (rawequal self.timeFrame nil) (< (length self.timeFrame) 0)) (> (length self.timeFrame) AbSqlData.MAXBLOB))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Please enter time frame with less than ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXBLOB))) ((. (require "allbinary_java") "to_string") " characters.<br>")))))
      (if (or (or (rawequal self.comments nil) (< (length self.comments) 0)) (> (length self.comments) AbSqlData.MAXBLOB))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Please enter comments with less than ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXBLOB))) ((. (require "allbinary_java") "to_string") " characters.<br>")))))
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
(fn QuoteRequest.toVector [self]
  (var values_jf (BasicArrayListD.new))
  (values_jf:add self.id)
  (values_jf:add self.userName)
  (values_jf:add self.projectInfo)
  (values_jf:add self.userComments)
  (values_jf:add self.budget)
  (values_jf:add self.timeFrame)
  (values_jf:add self.comments)
  (var calendar (Calendar.getInstance))
  (var time (tostring (tostring (calendar:getTimeInMillis))))
  (values_jf:add time)
  (values_jf:add time)
  values_jf)
(fn QuoteRequest.toHashMap [self]
  (var quoteRequestData (QuoteRequestData.getInstance))
  (var values_jf (: (StdUtil.getInstance) "createHashMap"))
  (values_jf:put UserData.USERNAME self.userName)
  (values_jf:put quoteRequestData.PROJECT_INFO self.projectInfo)
  (values_jf:put quoteRequestData.CUSTOMER_COMMENTS self.userComments)
  (values_jf:put quoteRequestData.BUDGET self.budget)
  (values_jf:put quoteRequestData.TIMEFRAME self.timeFrame)
  (values_jf:put quoteRequestData.COMMENTS self.comments)
  (var calendar (Calendar.getInstance))
  (var time (tostring (tostring (calendar:getTimeInMillis))))
  (values_jf:put (. (EntryData.getInstance) "LASTMODIFIED") time)
  values_jf)
(fn QuoteRequest.setUserName [self value]
  (set self.userName value))
(fn QuoteRequest.setProjectInfo [self value]
  (set self.projectInfo value))
(fn QuoteRequest.setUserComments [self value]
  (set self.userComments value))
(fn QuoteRequest.setBudget [self value]
  (set self.budget value))
(fn QuoteRequest.setTimeFrame [self value]
  (set self.timeFrame value))
(fn QuoteRequest.setComments [self value]
  (set self.comments value)
  (var stringUtil (StringUtil.getInstance))
  (if (rawequal self.comments nil)
    (do
      (set self.comments stringUtil.EMPTY_STRING))))
(fn QuoteRequest.getUserName [self]
  self.userName)
(fn QuoteRequest.getProjectInfo [self]
  self.projectInfo)
(fn QuoteRequest.getUserComments [self]
  self.userComments)
(fn QuoteRequest.getBudget [self]
  self.budget)
(fn QuoteRequest.getTimeFrame [self]
  self.timeFrame)
(fn QuoteRequest.getComments [self]
  self.comments)
QuoteRequest

