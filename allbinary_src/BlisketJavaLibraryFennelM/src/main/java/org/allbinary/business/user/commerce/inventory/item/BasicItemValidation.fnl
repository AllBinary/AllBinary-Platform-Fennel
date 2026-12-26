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
;; package org.allbinary.business.user.commerce.inventory.item
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BasicItemValidation {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.BasicItemValidation" BasicItemValidation)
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
(var ItemInterface (java_lazy "org.allbinary.business.user.commerce.inventory.item.ItemInterface"))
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
(set BasicItemValidation.__index BasicItemValidation)
(set BasicItemValidation.className "BasicItemValidation")
(set BasicItemValidation.javaClassName "org.allbinary.business.user.commerce.inventory.item.BasicItemValidation")
(setmetatable BasicItemValidation {"__index" Validation})
(fn BasicItemValidation._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.MAXWEIGHT_pBasicItemValidation 14)
  (set self.MAXPRICE_pBasicItemValidation 14)
  (if (= self.itemInterface_pBasicItemValidation nil)
    (do
      (set self.itemInterface_pBasicItemValidation nil))))
(fn BasicItemValidation._jinit [self itemInterface]
  (java_super_init Validation self)
  (BasicItemValidation._init_fields self)
  (set self.itemInterface_pBasicItemValidation itemInterface)
  self)
(fn BasicItemValidation.new [...]
  (var self (setmetatable {} BasicItemValidation))
  (BasicItemValidation._jinit self ...)
  self)
(fn BasicItemValidation.isValid [self]
  (var jf_ret_31 false)
  (var jf_val_31 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getId) nil) (< (length (self.itemInterface_pBasicItemValidation:getId)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getId)) AbSqlData.MAXNUM))
        (do
          (do
            (values "__jreturn" false)))
        (do
          (var stringValidationUtil (StringValidationUtil.getInstance))
          (if (and (not (rawequal (self.itemInterface_pBasicItemValidation:getId) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface_pBasicItemValidation:getId)))))
            (do
              (do
                (values "__jreturn" false)))
            (do
              (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getNumber) nil) (< (length (self.itemInterface_pBasicItemValidation:getNumber)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getNumber)) AbSqlData.MAXNUM))
                (do
                  (do
                    (values "__jreturn" false)))
                (do
                  (if (and (not (rawequal (self.itemInterface_pBasicItemValidation:getNumber) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface_pBasicItemValidation:getNumber)))))
                    (do
                      (do
                        (values "__jreturn" false)))
                    (do
                      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getInBaskets) nil) (< (length (self.itemInterface_pBasicItemValidation:getInBaskets)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getInBaskets)) AbSqlData.MAXNUM))
                        (do
                          (do
                            (values "__jreturn" false)))
                        (do
                          (if (and (not (rawequal (self.itemInterface_pBasicItemValidation:getInBaskets) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface_pBasicItemValidation:getInBaskets)))))
                            (do
                              (do
                                (values "__jreturn" false)))
                            (do
                              (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getWeight) nil) (< (length (self.itemInterface_pBasicItemValidation:getWeight)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getWeight)) self.MAXWEIGHT_pBasicItemValidation))
                                (do
                                  (do
                                    (values "__jreturn" false)))
                                (do
                                  (if (and (not (rawequal (self.itemInterface_pBasicItemValidation:getWeight) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface_pBasicItemValidation:getWeight)))))
                                    (do
                                      (do
                                        (values "__jreturn" false)))
                                    (do
                                      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getEnabled) nil) (< (length (self.itemInterface_pBasicItemValidation:getEnabled)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getEnabled)) AbSqlData.MAXSTRING))
                                        (do
                                          (do
                                            (values "__jreturn" false)))
                                        (do
                                          (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getNewOrUsed) nil) (< (length (self.itemInterface_pBasicItemValidation:getNewOrUsed)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getNewOrUsed)) AbSqlData.MAXSTRING))
                                            (do
                                              (do
                                                (values "__jreturn" false)))
                                            (do
                                              (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getSummary) nil) (< (length (self.itemInterface_pBasicItemValidation:getSummary)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getSummary)) AbSqlData.MAXSTRING))
                                                (do
                                                  (do
                                                    (values "__jreturn" false)))
                                                (do
                                                  (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getDescription) nil) (< (length (self.itemInterface_pBasicItemValidation:getDescription)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getDescription)) AbSqlData.MAXBLOB))
                                                    (do
                                                      (do
                                                        (values "__jreturn" false)))
                                                    (do
                                                      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getKeywords) nil) (< (length (self.itemInterface_pBasicItemValidation:getKeywords)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getKeywords)) AbSqlData.MAXSTRING))
                                                        (do
                                                          (do
                                                            (values "__jreturn" false)))
                                                        (do
                                                          (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getCategory) nil) (< (length (self.itemInterface_pBasicItemValidation:getCategory)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getCategory)) AbSqlData.MAXSTRING))
                                                            (do
                                                              (do
                                                                (values "__jreturn" false)))
                                                            (do
                                                              (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getType) nil) (< (length (self.itemInterface_pBasicItemValidation:getType)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getType)) AbSqlData.MAXSTRING))
                                                                (do
                                                                  (do
                                                                    (values "__jreturn" false)))
                                                                (do
                                                                  (if (or (rawequal (self.itemInterface_pBasicItemValidation:getPrice) nil) (not (pick-values 1 (: (self.itemInterface_pBasicItemValidation:getPrice) "isValid"))))
                                                                    (do
                                                                      (do
                                                                        (values "__jreturn" false)))
                                                                    (do
                                                                      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getCustoms) nil) (< (length (self.itemInterface_pBasicItemValidation:getCustoms)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getCustoms)) AbSqlData.MAXNUM))
                                                                        (do
                                                                          (do
                                                                            (values "__jreturn" false)))
                                                                        (do
                                                                          (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getDownloads) nil) (< (length (self.itemInterface_pBasicItemValidation:getDownloads)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getDownloads)) AbSqlData.MAXNUM))
                                                                            (do
                                                                              (do
                                                                                (values "__jreturn" false)))
                                                                            (do
                                                                              (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getGroups) nil) (< (length (self.itemInterface_pBasicItemValidation:getGroups)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getGroups)) AbSqlData.MAXNUM))
                                                                                (do
                                                                                  (do
                                                                                    (values "__jreturn" false)))
                                                                                (do
                                                                                  (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getOptions) nil) (< (length (self.itemInterface_pBasicItemValidation:getOptions)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getOptions)) AbSqlData.MAXNUM))
                                                                                    (do
                                                                                      (do
                                                                                        (values "__jreturn" false)))
                                                                                    (do
                                                                                      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getPermissions) nil) (< (length (self.itemInterface_pBasicItemValidation:getPermissions)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getPermissions)) AbSqlData.MAXNUM))
                                                                                        (do
                                                                                          (do
                                                                                            (values "__jreturn" false)))
                                                                                        (do
                                                                                          (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getSpecials) nil) (< (length (self.itemInterface_pBasicItemValidation:getSpecials)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getSpecials)) AbSqlData.MAXNUM))
                                                                                            (do
                                                                                              (do
                                                                                                (values "__jreturn" false)))
                                                                                            (do
                                                                                              (do
                                                                                                (values "__jreturn" true)))))))))))))))))))))))))))))))))))))))))))))))))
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
(java_overload BasicItemValidation "isValid" 0 nil "")
(fn BasicItemValidation.validationInfo [self]
  (var jf_ret_33 false)
  (var jf_val_33 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getId) nil) (< (length (self.itemInterface_pBasicItemValidation:getId)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getId)) AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. "Id is invalid. Must be number < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM) " and > 0 digits.<br />")))))
      (var stringValidationUtil (StringValidationUtil.getInstance))
      (if (and (not (rawequal (self.itemInterface_pBasicItemValidation:getId) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface_pBasicItemValidation:getId)))))
        (do
          (stringBuffer:append "Id is invalid. Must be > 0.<br />")))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getNumber) nil) (< (length (self.itemInterface_pBasicItemValidation:getNumber)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getNumber)) AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. "Number of items is invalid. Must be number < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM) " and > 0 digits.<br />")))))
      (if (and (not (rawequal (self.itemInterface_pBasicItemValidation:getNumber) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface_pBasicItemValidation:getNumber)))))
        (do
          (stringBuffer:append "Number of items value is not a valid number.<br />")))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getInBaskets) nil) (< (length (self.itemInterface_pBasicItemValidation:getInBaskets)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getInBaskets)) AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. "Number in baskets is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM) " and > 0 digits.<br />")))))
      (if (and (not (rawequal (self.itemInterface_pBasicItemValidation:getInBaskets) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface_pBasicItemValidation:getInBaskets)))))
        (do
          (stringBuffer:append "In Baskets value is not a valid number.<br />")))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getWeight) nil) (< (length (self.itemInterface_pBasicItemValidation:getWeight)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getWeight)) self.MAXWEIGHT_pBasicItemValidation))
        (do
          (stringBuffer:append (.. "Weight value is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXWEIGHT_pBasicItemValidation) " and > 0 digits.<br />")))))
      (if (and (not (rawequal (self.itemInterface_pBasicItemValidation:getWeight) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface_pBasicItemValidation:getWeight)))))
        (do
          (stringBuffer:append "Weight value is not a valid number.<br />")))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getEnabled) nil) (< (length (self.itemInterface_pBasicItemValidation:getEnabled)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getEnabled)) AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append (.. "For Sale value is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXSTRING) " and > 0 characters long.<br />")))))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getNewOrUsed) nil) (< (length (self.itemInterface_pBasicItemValidation:getNewOrUsed)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getNewOrUsed)) AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append (.. "New Or Used value is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXSTRING) " and > 0 characters long.<br />")))))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getSummary) nil) (< (length (self.itemInterface_pBasicItemValidation:getSummary)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getSummary)) AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append (.. "Summary value is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXSTRING) " and > 0 characters long.<br />")))))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getDescription) nil) (< (length (self.itemInterface_pBasicItemValidation:getDescription)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getDescription)) AbSqlData.MAXBLOB))
        (do
          (stringBuffer:append (.. "Description value is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXBLOB) " and > 0 characters long.<br />")))))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getKeywords) nil) (< (length (self.itemInterface_pBasicItemValidation:getKeywords)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getKeywords)) AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append (.. "Keywords value is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXSTRING) " and > 0 characters long.<br />")))))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getCategory) nil) (< (length (self.itemInterface_pBasicItemValidation:getCategory)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getCategory)) AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append (.. "Category value is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXSTRING) " and > 0 characters long.<br />")))))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getType) nil) (< (length (self.itemInterface_pBasicItemValidation:getType)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getType)) AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append (.. "Type value is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXSTRING) " and > 0 characters long.<br />")))))
      (if (or (rawequal (self.itemInterface_pBasicItemValidation:getPrice) nil) (not (pick-values 1 (: (self.itemInterface_pBasicItemValidation:getPrice) "isValid"))))
        (do
          (stringBuffer:append (.. "Price value is invalid. Must be < " (.. ((. (require "allbinary_java") "to_string") self.MAXPRICE_pBasicItemValidation) " and > 0 in length.<br />")))))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getCustoms) nil) (< (length (self.itemInterface_pBasicItemValidation:getCustoms)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getCustoms)) AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. "Custom items value is invalid. Must be number < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM) " and > 0 digits.<br />")))))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getDownloads) nil) (< (length (self.itemInterface_pBasicItemValidation:getDownloads)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getDownloads)) AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. "Downloadable item value is invalid. Must be number < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM) " and > 0 digits.<br />")))))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getGroups) nil) (< (length (self.itemInterface_pBasicItemValidation:getGroups)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getGroups)) AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. "Group item value is invalid. Must be number < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM) " and > 0 digits.<br />")))))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getOptions) nil) (< (length (self.itemInterface_pBasicItemValidation:getOptions)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getOptions)) AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. "Option item value is invalid. Must be number < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM) " and > 0 digits.<br />")))))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getPermissions) nil) (< (length (self.itemInterface_pBasicItemValidation:getPermissions)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getPermissions)) AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. "Permission item value is invalid. Must be number < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM) " and > 0 digits.<br />")))))
      (if (or (or (rawequal (self.itemInterface_pBasicItemValidation:getSpecials) nil) (< (length (self.itemInterface_pBasicItemValidation:getSpecials)) 1)) (> (length (self.itemInterface_pBasicItemValidation:getSpecials)) AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. "Special item value is invalid. Must be number < " (.. ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM) " and > 0 digits.<br />")))))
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
(java_overload BasicItemValidation "validationInfo" 0 nil "")
(fn BasicItemValidation.toValidationInfoDoc [self]
  nil)
(java_overload BasicItemValidation "toValidationInfoDoc" 0 nil "")
(fn BasicItemValidation.toValidationInfoNode [self document]
  nil)
(do
  (java_overload BasicItemValidation "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document")))) "ClassOrInterfaceType:Document"))
BasicItemValidation

