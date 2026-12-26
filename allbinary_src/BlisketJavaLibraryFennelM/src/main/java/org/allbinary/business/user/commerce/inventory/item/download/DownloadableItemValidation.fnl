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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var DownloadableItemValidation {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation" DownloadableItemValidation)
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
(set DownloadableItemValidation.__index DownloadableItemValidation)
(set DownloadableItemValidation.className "DownloadableItemValidation")
(set DownloadableItemValidation.javaClassName "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation")
(setmetatable DownloadableItemValidation {"__index" Validation})
(fn DownloadableItemValidation._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.downloadableItem_pDownloadableItemValidation nil)
    (do
      (set self.downloadableItem_pDownloadableItemValidation nil))))
(fn DownloadableItemValidation._jinit [self downloadableItem]
  (java_super_init Validation self)
  (DownloadableItemValidation._init_fields self)
  (set self.downloadableItem_pDownloadableItemValidation downloadableItem)
  self)
(fn DownloadableItemValidation.new [...]
  (var self (setmetatable {} DownloadableItemValidation))
  (DownloadableItemValidation._jinit self ...)
  self)
(fn DownloadableItemValidation.isValid [self]
  (var jf_ret_31 false)
  (var jf_val_31 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_32 false)
      (var jf_pack_32 nil)
      (if (or (or (rawequal (self.downloadableItem_pDownloadableItemValidation:getId) nil) (< (length (self.downloadableItem_pDownloadableItemValidation:getId)) 1)) (> (length (self.downloadableItem_pDownloadableItemValidation:getId)) AbSqlData.MAXNUM))
        (do
          (do
            (values "__jreturn" false)))
        (do
          (if (and (not (rawequal (self.downloadableItem_pDownloadableItemValidation:getId) nil)) (not (pick-values 1 (: (StringValidationUtil.getInstance) "isNumber" (self.downloadableItem_pDownloadableItemValidation:getId)))))
            (do
              (do
                (values "__jreturn" false)))
            (do
              (if (or (or (rawequal (self.downloadableItem_pDownloadableItemValidation:getSystem) nil) (< (length (self.downloadableItem_pDownloadableItemValidation:getSystem)) 1)) (> (length (self.downloadableItem_pDownloadableItemValidation:getSystem)) AbSqlData.MAXSTRING))
                (do
                  (do
                    (values "__jreturn" false)))
                (do
                  (if (or (or (rawequal (self.downloadableItem_pDownloadableItemValidation:getPlatform) nil) (< (length (self.downloadableItem_pDownloadableItemValidation:getPlatform)) 1)) (> (length (self.downloadableItem_pDownloadableItemValidation:getPlatform)) AbSqlData.MAXSTRING))
                    (do
                      (do
                        (values "__jreturn" false)))
                    (do
                      (if (or (or (rawequal (self.downloadableItem_pDownloadableItemValidation:getSpecialName) nil) (< (length (self.downloadableItem_pDownloadableItemValidation:getSpecialName)) 0)) (> (length (self.downloadableItem_pDownloadableItemValidation:getSpecialName)) AbSqlData.MAXSTRING))
                        (do
                          (do
                            (values "__jreturn" false)))
                        (do
                          (if (or (or (rawequal (self.downloadableItem_pDownloadableItemValidation:getVersion) nil) (< (length (self.downloadableItem_pDownloadableItemValidation:getVersion)) 1)) (> (length (self.downloadableItem_pDownloadableItemValidation:getVersion)) AbSqlData.MAXSTRING))
                            (do
                              (do
                                (values "__jreturn" false)))
                            (do
                              (if (or (or (rawequal (self.downloadableItem_pDownloadableItemValidation:getChanges) nil) (< (length (self.downloadableItem_pDownloadableItemValidation:getChanges)) 1)) (> (length (self.downloadableItem_pDownloadableItemValidation:getChanges)) AbSqlData.MAXBLOB))
                                (do
                                  (do
                                    (values "__jreturn" false)))
                                (do
                                  (if (rawequal (self.downloadableItem_pDownloadableItemValidation:getSize) nil)
                                    (do
                                      (do
                                        (set jf_ret_32 true) (set jf_pack_32 (table.pack "__jreturn" false))))
                                    (do
                                      (var size ((. (require "allbinary_java") "to_string") (self.downloadableItem_pDownloadableItemValidation:getSize)))
                                      (if (or (< (length size) 1) (> (length size) AbSqlData.MAXNUM))
                                        (do
                                          (do
                                            (set jf_ret_32 true) (set jf_pack_32 (table.pack "__jreturn" false)))))))
                                  (if jf_ret_32 (if jf_pack_32 (table.unpack jf_pack_32 1 jf_pack_32.n))
                                    (do
                                    (if (rawequal (self.downloadableItem_pDownloadableItemValidation:getValidTime) nil)
                                      (do
                                        (do
                                          (set jf_ret_32 true) (set jf_pack_32 (table.pack "__jreturn" false))))
                                      (do
                                        (var size ((. (require "allbinary_java") "to_string") (self.downloadableItem_pDownloadableItemValidation:getValidTime)))
                                        (if (or (< (length size) 1) (> (length size) AbSqlData.MAXNUM))
                                          (do
                                            (do
                                              (set jf_ret_32 true) (set jf_pack_32 (table.pack "__jreturn" false)))))))
                                    (if jf_ret_32 (if jf_pack_32 (table.unpack jf_pack_32 1 jf_pack_32.n))
                                      (do
                                      (if (rawequal (self.downloadableItem_pDownloadableItemValidation:getRetries) nil)
                                        (do
                                          (do
                                            (set jf_ret_32 true) (set jf_pack_32 (table.pack "__jreturn" false))))
                                        (do
                                          (var size (self.downloadableItem_pDownloadableItemValidation:getRetries))
                                          (if (or (< (length size) 1) (> (length size) AbSqlData.MAXNUM))
                                            (do
                                              (do
                                                (set jf_ret_32 true) (set jf_pack_32 (table.pack "__jreturn" false)))))))
                                      (if jf_ret_32 (if jf_pack_32 (table.unpack jf_pack_32 1 jf_pack_32.n))
                                        (do
                                        (do
                                          (values "__jreturn" true)))))))))))))))))))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put "Failed to validate form" self self.commonStrings.IS_VALID e)))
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
(java_overload DownloadableItemValidation "isValid" 0 nil "")
(fn DownloadableItemValidation.validationInfo [self]
  (var jf_ret_33 false)
  (var jf_val_33 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (if (or (or (rawequal (self.downloadableItem_pDownloadableItemValidation:getId) nil) (< (length (self.downloadableItem_pDownloadableItemValidation:getId)) 1)) (> (length (self.downloadableItem_pDownloadableItemValidation:getId)) AbSqlData.MAXNUM))
        (do
          (stringBuffer:append "Id is invalid. Must be number < ")
          (stringBuffer:appendint AbSqlData.MAXNUM)
          (stringBuffer:append " and > 0 digits.<br/>")))
      (if (and (not (rawequal (self.downloadableItem_pDownloadableItemValidation:getId) nil)) (not (pick-values 1 (: (StringValidationUtil.getInstance) "isNumber" (self.downloadableItem_pDownloadableItemValidation:getId)))))
        (do
          (stringBuffer:append "Id is invalid. Must be > 0.<br/>")))
      (if (or (or (rawequal (self.downloadableItem_pDownloadableItemValidation:getSystem) nil) (< (length (self.downloadableItem_pDownloadableItemValidation:getSystem)) 1)) (> (length (self.downloadableItem_pDownloadableItemValidation:getSystem)) AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append "System value is invalid. Must be < ")
          (stringBuffer:appendint AbSqlData.MAXSTRING)
          (stringBuffer:append " and > 0 characters long.<br/>")))
      (if (or (or (rawequal (self.downloadableItem_pDownloadableItemValidation:getPlatform) nil) (< (length (self.downloadableItem_pDownloadableItemValidation:getPlatform)) 1)) (> (length (self.downloadableItem_pDownloadableItemValidation:getPlatform)) AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append "Platform value is invalid. Must be < ")
          (stringBuffer:appendint AbSqlData.MAXSTRING)
          (stringBuffer:append " and > 0 characters long.<br/>")))
      (if (or (or (rawequal (self.downloadableItem_pDownloadableItemValidation:getSpecialName) nil) (< (length (self.downloadableItem_pDownloadableItemValidation:getSpecialName)) 0)) (> (length (self.downloadableItem_pDownloadableItemValidation:getSpecialName)) AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append "Special Name value is invalid. Must be < ")
          (stringBuffer:appendint AbSqlData.MAXSTRING)
          (stringBuffer:append " and > 0 characters long.<br/>")))
      (if (or (or (rawequal (self.downloadableItem_pDownloadableItemValidation:getVersion) nil) (< (length (self.downloadableItem_pDownloadableItemValidation:getVersion)) 1)) (> (length (self.downloadableItem_pDownloadableItemValidation:getVersion)) AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append "Version value is invalid. Must be < ")
          (stringBuffer:appendint AbSqlData.MAXSTRING)
          (stringBuffer:append " and > 0 characters long.<br/>")))
      (if (or (or (rawequal (self.downloadableItem_pDownloadableItemValidation:getChanges) nil) (< (length (self.downloadableItem_pDownloadableItemValidation:getChanges)) 0)) (> (length (self.downloadableItem_pDownloadableItemValidation:getChanges)) AbSqlData.MAXBLOB))
        (do
          (stringBuffer:append "Changes value is invalid. Must be < ")
          (stringBuffer:appendint AbSqlData.MAXBLOB)
          (stringBuffer:append " and >= 0 characters long.<br/>")))
      (if (rawequal (self.downloadableItem_pDownloadableItemValidation:getSize) nil)
        (do
          (stringBuffer:append "File Size is null"))
        (do
          (var size ((. (require "allbinary_java") "to_string") (self.downloadableItem_pDownloadableItemValidation:getSize)))
          (if (or (< (length size) 1) (> (length size) AbSqlData.MAXNUM))
            (do
              (stringBuffer:append "File Size is invalid. Must be number < ")
              (stringBuffer:appendint AbSqlData.MAXNUM)
              (stringBuffer:append " and > 0 digits.<br/>")))))
      (if (rawequal (self.downloadableItem_pDownloadableItemValidation:getValidTime) nil)
        (do
          (stringBuffer:append "Valid Time is null"))
        (do
          (var size ((. (require "allbinary_java") "to_string") (self.downloadableItem_pDownloadableItemValidation:getValidTime)))
          (if (or (< (length size) 1) (> (length size) AbSqlData.MAXNUM))
            (do
              (stringBuffer:append "Valid Time is invalid. Must be number < ")
              (stringBuffer:appendint AbSqlData.MAXNUM)
              (stringBuffer:append " and > 0 digits.<br/>")))))
      (if (rawequal (self.downloadableItem_pDownloadableItemValidation:getRetries) nil)
        (do
          (stringBuffer:append "Retries is null"))
        (do
          (var size (self.downloadableItem_pDownloadableItemValidation:getRetries))
          (if (or (< (length size) 1) (> (length size) AbSqlData.MAXNUM))
            (do
              (stringBuffer:append "Retries is invalid. Must be number < ")
              (stringBuffer:appendint AbSqlData.MAXNUM)
              (stringBuffer:append " and > 0 digits.<br/>")))))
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
(java_overload DownloadableItemValidation "validationInfo" 0 nil "")
(fn DownloadableItemValidation.toValidationInfoDoc [self]
  nil)
(java_overload DownloadableItemValidation "toValidationInfoDoc" 0 nil "")
(fn DownloadableItemValidation.toValidationInfoNode [self document]
  nil)
(do
  (java_overload DownloadableItemValidation "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document")))) "ClassOrInterfaceType:Document"))
DownloadableItemValidation

