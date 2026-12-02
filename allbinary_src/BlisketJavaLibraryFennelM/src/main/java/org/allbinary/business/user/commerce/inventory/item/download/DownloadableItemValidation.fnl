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
;; package org.allbinary.business.user.commerce.inventory.item.download
(var DownloadableItemValidation {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation" DownloadableItemValidation)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlData (java_lazy "org.allbinary.logic.communication.sql.AbSqlData"))
(var Validation (require "org.allbinary.logic.control.validate.Validation"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var DownloadableItem (java_lazy "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem"))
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
(set DownloadableItemValidation.__index DownloadableItemValidation)
(set DownloadableItemValidation.className "DownloadableItemValidation")
(set DownloadableItemValidation.javaClassName "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation")
(setmetatable DownloadableItemValidation {"__index" Validation})
(fn DownloadableItemValidation._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.downloadableItem nil)
    (do
      (set self.downloadableItem nil))))
(fn DownloadableItemValidation._jinit [self downloadableItem]
  (java_super_init Validation self)
  (DownloadableItemValidation._init_fields self)
  (set self.downloadableItem downloadableItem)
  self)
(fn DownloadableItemValidation.new [...]
  (var self (setmetatable {} DownloadableItemValidation))
  (DownloadableItemValidation._jinit self ...)
  self)
(fn DownloadableItemValidation.isValid [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_23 false)
      (var jf_pack_23 nil)
      (if (or (or (rawequal (self.downloadableItem:getId) nil) (< (: (self.downloadableItem:getId) "length") 1)) (> (: (self.downloadableItem:getId) "length") AbSqlData.MAXNUM))
        (do
          (do
            (values "__jreturn" false)))
        (do
          (if (and (not (rawequal (self.downloadableItem:getId) nil)) (not (pick-values 1 (: (StringValidationUtil.getInstance) "isNumber" (self.downloadableItem:getId)))))
            (do
              (do
                (values "__jreturn" false)))
            (do
              (if (or (or (rawequal (self.downloadableItem:getSystem) nil) (< (: (self.downloadableItem:getSystem) "length") 1)) (> (: (self.downloadableItem:getSystem) "length") AbSqlData.MAXSTRING))
                (do
                  (do
                    (values "__jreturn" false)))
                (do
                  (if (or (or (rawequal (self.downloadableItem:getPlatform) nil) (< (: (self.downloadableItem:getPlatform) "length") 1)) (> (: (self.downloadableItem:getPlatform) "length") AbSqlData.MAXSTRING))
                    (do
                      (do
                        (values "__jreturn" false)))
                    (do
                      (if (or (or (rawequal (self.downloadableItem:getSpecialName) nil) (< (: (self.downloadableItem:getSpecialName) "length") 0)) (> (: (self.downloadableItem:getSpecialName) "length") AbSqlData.MAXSTRING))
                        (do
                          (do
                            (values "__jreturn" false)))
                        (do
                          (if (or (or (rawequal (self.downloadableItem:getVersion) nil) (< (: (self.downloadableItem:getVersion) "length") 1)) (> (: (self.downloadableItem:getVersion) "length") AbSqlData.MAXSTRING))
                            (do
                              (do
                                (values "__jreturn" false)))
                            (do
                              (if (or (or (rawequal (self.downloadableItem:getChanges) nil) (< (: (self.downloadableItem:getChanges) "length") 1)) (> (: (self.downloadableItem:getChanges) "length") AbSqlData.MAXBLOB))
                                (do
                                  (do
                                    (values "__jreturn" false)))
                                (do
                                  (if (rawequal (self.downloadableItem:getSize) nil)
                                    (do
                                      (do
                                        (set jf_ret_23 true) (set jf_pack_23 (table.pack "__jreturn" false))))
                                    (do
                                      (var size (tostring (self.downloadableItem:getSize)))
                                      (if (or (< (length size) 1) (> (length size) AbSqlData.MAXNUM))
                                        (do
                                          (do
                                            (set jf_ret_23 true) (set jf_pack_23 (table.pack "__jreturn" false)))))))
                                  (if jf_ret_23 (if jf_pack_23 (table.unpack jf_pack_23 1 jf_pack_23.n))
                                    (do
                                    (if (rawequal (self.downloadableItem:getValidTime) nil)
                                      (do
                                        (do
                                          (set jf_ret_23 true) (set jf_pack_23 (table.pack "__jreturn" false))))
                                      (do
                                        (var size (tostring (self.downloadableItem:getValidTime)))
                                        (if (or (< (length size) 1) (> (length size) AbSqlData.MAXNUM))
                                          (do
                                            (do
                                              (set jf_ret_23 true) (set jf_pack_23 (table.pack "__jreturn" false)))))))
                                    (if jf_ret_23 (if jf_pack_23 (table.unpack jf_pack_23 1 jf_pack_23.n))
                                      (do
                                      (if (rawequal (self.downloadableItem:getRetries) nil)
                                        (do
                                          (do
                                            (set jf_ret_23 true) (set jf_pack_23 (table.pack "__jreturn" false))))
                                        (do
                                          (var size (tostring (self.downloadableItem:getRetries)))
                                          (if (or (< (length size) 1) (> (length size) AbSqlData.MAXNUM))
                                            (do
                                              (do
                                                (set jf_ret_23 true) (set jf_pack_23 (table.pack "__jreturn" false)))))))
                                      (if jf_ret_23 (if jf_pack_23 (table.unpack jf_pack_23 1 jf_pack_23.n))
                                        (do
                                        (do
                                          (values "__jreturn" true)))))))))))))))))))))))))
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
(java_overload DownloadableItemValidation "isValid" 0)
(fn DownloadableItemValidation.validationInfo [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (if (or (or (rawequal (self.downloadableItem:getId) nil) (< (: (self.downloadableItem:getId) "length") 1)) (> (: (self.downloadableItem:getId) "length") AbSqlData.MAXNUM))
        (do
          (stringBuffer:append "Id is invalid. Must be number < ")
          (stringBuffer:appendint (java_int AbSqlData.MAXNUM))
          (stringBuffer:append " and > 0 digits.<br/>")))
      (if (and (not (rawequal (self.downloadableItem:getId) nil)) (not (pick-values 1 (: (StringValidationUtil.getInstance) "isNumber" (self.downloadableItem:getId)))))
        (do
          (stringBuffer:append "Id is invalid. Must be > 0.<br/>")))
      (if (or (or (rawequal (self.downloadableItem:getSystem) nil) (< (: (self.downloadableItem:getSystem) "length") 1)) (> (: (self.downloadableItem:getSystem) "length") AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append "System value is invalid. Must be < ")
          (stringBuffer:appendint (java_int AbSqlData.MAXSTRING))
          (stringBuffer:append " and > 0 characters long.<br/>")))
      (if (or (or (rawequal (self.downloadableItem:getPlatform) nil) (< (: (self.downloadableItem:getPlatform) "length") 1)) (> (: (self.downloadableItem:getPlatform) "length") AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append "Platform value is invalid. Must be < ")
          (stringBuffer:appendint (java_int AbSqlData.MAXSTRING))
          (stringBuffer:append " and > 0 characters long.<br/>")))
      (if (or (or (rawequal (self.downloadableItem:getSpecialName) nil) (< (: (self.downloadableItem:getSpecialName) "length") 0)) (> (: (self.downloadableItem:getSpecialName) "length") AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append "Special Name value is invalid. Must be < ")
          (stringBuffer:appendint (java_int AbSqlData.MAXSTRING))
          (stringBuffer:append " and > 0 characters long.<br/>")))
      (if (or (or (rawequal (self.downloadableItem:getVersion) nil) (< (: (self.downloadableItem:getVersion) "length") 1)) (> (: (self.downloadableItem:getVersion) "length") AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append "Version value is invalid. Must be < ")
          (stringBuffer:appendint (java_int AbSqlData.MAXSTRING))
          (stringBuffer:append " and > 0 characters long.<br/>")))
      (if (or (or (rawequal (self.downloadableItem:getChanges) nil) (< (: (self.downloadableItem:getChanges) "length") 0)) (> (: (self.downloadableItem:getChanges) "length") AbSqlData.MAXBLOB))
        (do
          (stringBuffer:append "Changes value is invalid. Must be < ")
          (stringBuffer:appendint (java_int AbSqlData.MAXBLOB))
          (stringBuffer:append " and >= 0 characters long.<br/>")))
      (if (rawequal (self.downloadableItem:getSize) nil)
        (do
          (stringBuffer:append "File Size is null"))
        (do
          (var size (tostring (self.downloadableItem:getSize)))
          (if (or (< (length size) 1) (> (length size) AbSqlData.MAXNUM))
            (do
              (stringBuffer:append "File Size is invalid. Must be number < ")
              (stringBuffer:appendint (java_int AbSqlData.MAXNUM))
              (stringBuffer:append " and > 0 digits.<br/>")))))
      (if (rawequal (self.downloadableItem:getValidTime) nil)
        (do
          (stringBuffer:append "Valid Time is null"))
        (do
          (var size (tostring (self.downloadableItem:getValidTime)))
          (if (or (< (length size) 1) (> (length size) AbSqlData.MAXNUM))
            (do
              (stringBuffer:append "Valid Time is invalid. Must be number < ")
              (stringBuffer:appendint (java_int AbSqlData.MAXNUM))
              (stringBuffer:append " and > 0 digits.<br/>")))))
      (if (rawequal (self.downloadableItem:getRetries) nil)
        (do
          (stringBuffer:append "Retries is null"))
        (do
          (var size (tostring (self.downloadableItem:getRetries)))
          (if (or (< (length size) 1) (> (length size) AbSqlData.MAXNUM))
            (do
              (stringBuffer:append "Retries is invalid. Must be number < ")
              (stringBuffer:appendint (java_int AbSqlData.MAXNUM))
              (stringBuffer:append " and > 0 digits.<br/>")))))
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
(java_overload DownloadableItemValidation "validationInfo" 0)
(fn DownloadableItemValidation.toValidationInfoDoc [self]
  nil)
(java_overload DownloadableItemValidation "toValidationInfoDoc" 0)
(fn DownloadableItemValidation.toValidationInfoNode [self document]
  nil)
(do
  (java_overload DownloadableItemValidation "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
DownloadableItemValidation

