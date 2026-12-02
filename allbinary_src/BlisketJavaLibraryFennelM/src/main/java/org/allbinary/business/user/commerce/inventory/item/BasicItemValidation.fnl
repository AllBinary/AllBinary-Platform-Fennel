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
(var BasicItemValidation {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.BasicItemValidation" BasicItemValidation)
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
(set BasicItemValidation.__index BasicItemValidation)
(set BasicItemValidation.className "BasicItemValidation")
(set BasicItemValidation.javaClassName "org.allbinary.business.user.commerce.inventory.item.BasicItemValidation")
(setmetatable BasicItemValidation {"__index" Validation})
(fn BasicItemValidation._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.MAXWEIGHT 14)
  (set self.MAXPRICE 14)
  (if (= self.itemInterface nil)
    (do
      (set self.itemInterface nil))))
(fn BasicItemValidation._jinit [self itemInterface]
  (java_super_init Validation self)
  (BasicItemValidation._init_fields self)
  (set self.itemInterface itemInterface)
  self)
(fn BasicItemValidation.new [...]
  (var self (setmetatable {} BasicItemValidation))
  (BasicItemValidation._jinit self ...)
  self)
(fn BasicItemValidation.isValid [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (or (or (rawequal (self.itemInterface:getId) nil) (< (: (self.itemInterface:getId) "length") 1)) (> (: (self.itemInterface:getId) "length") AbSqlData.MAXNUM))
        (do
          (do
            (values "__jreturn" false)))
        (do
          (var stringValidationUtil (StringValidationUtil.getInstance))
          (if (and (not (rawequal (self.itemInterface:getId) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface:getId)))))
            (do
              (do
                (values "__jreturn" false)))
            (do
              (if (or (or (rawequal (self.itemInterface:getNumber) nil) (< (: (self.itemInterface:getNumber) "length") 1)) (> (: (self.itemInterface:getNumber) "length") AbSqlData.MAXNUM))
                (do
                  (do
                    (values "__jreturn" false)))
                (do
                  (if (and (not (rawequal (self.itemInterface:getNumber) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface:getNumber)))))
                    (do
                      (do
                        (values "__jreturn" false)))
                    (do
                      (if (or (or (rawequal (self.itemInterface:getInBaskets) nil) (< (: (self.itemInterface:getInBaskets) "length") 1)) (> (: (self.itemInterface:getInBaskets) "length") AbSqlData.MAXNUM))
                        (do
                          (do
                            (values "__jreturn" false)))
                        (do
                          (if (and (not (rawequal (self.itemInterface:getInBaskets) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface:getInBaskets)))))
                            (do
                              (do
                                (values "__jreturn" false)))
                            (do
                              (if (or (or (rawequal (self.itemInterface:getWeight) nil) (< (: (self.itemInterface:getWeight) "length") 1)) (> (: (self.itemInterface:getWeight) "length") self.MAXWEIGHT))
                                (do
                                  (do
                                    (values "__jreturn" false)))
                                (do
                                  (if (and (not (rawequal (self.itemInterface:getWeight) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface:getWeight)))))
                                    (do
                                      (do
                                        (values "__jreturn" false)))
                                    (do
                                      (if (or (or (rawequal (self.itemInterface:getEnabled) nil) (< (: (self.itemInterface:getEnabled) "length") 1)) (> (: (self.itemInterface:getEnabled) "length") AbSqlData.MAXSTRING))
                                        (do
                                          (do
                                            (values "__jreturn" false)))
                                        (do
                                          (if (or (or (rawequal (self.itemInterface:getNewOrUsed) nil) (< (: (self.itemInterface:getNewOrUsed) "length") 1)) (> (: (self.itemInterface:getNewOrUsed) "length") AbSqlData.MAXSTRING))
                                            (do
                                              (do
                                                (values "__jreturn" false)))
                                            (do
                                              (if (or (or (rawequal (self.itemInterface:getSummary) nil) (< (: (self.itemInterface:getSummary) "length") 1)) (> (: (self.itemInterface:getSummary) "length") AbSqlData.MAXSTRING))
                                                (do
                                                  (do
                                                    (values "__jreturn" false)))
                                                (do
                                                  (if (or (or (rawequal (self.itemInterface:getDescription) nil) (< (: (self.itemInterface:getDescription) "length") 1)) (> (: (self.itemInterface:getDescription) "length") AbSqlData.MAXBLOB))
                                                    (do
                                                      (do
                                                        (values "__jreturn" false)))
                                                    (do
                                                      (if (or (or (rawequal (self.itemInterface:getKeywords) nil) (< (: (self.itemInterface:getKeywords) "length") 1)) (> (: (self.itemInterface:getKeywords) "length") AbSqlData.MAXSTRING))
                                                        (do
                                                          (do
                                                            (values "__jreturn" false)))
                                                        (do
                                                          (if (or (or (rawequal (self.itemInterface:getCategory) nil) (< (: (self.itemInterface:getCategory) "length") 1)) (> (: (self.itemInterface:getCategory) "length") AbSqlData.MAXSTRING))
                                                            (do
                                                              (do
                                                                (values "__jreturn" false)))
                                                            (do
                                                              (if (or (or (rawequal (self.itemInterface:getType) nil) (< (: (self.itemInterface:getType) "length") 1)) (> (: (self.itemInterface:getType) "length") AbSqlData.MAXSTRING))
                                                                (do
                                                                  (do
                                                                    (values "__jreturn" false)))
                                                                (do
                                                                  (if (or (rawequal (self.itemInterface:getPrice) nil) (not (pick-values 1 (: (self.itemInterface:getPrice) "isValid"))))
                                                                    (do
                                                                      (do
                                                                        (values "__jreturn" false)))
                                                                    (do
                                                                      (if (or (or (rawequal (self.itemInterface:getCustoms) nil) (< (: (self.itemInterface:getCustoms) "length") 1)) (> (: (self.itemInterface:getCustoms) "length") AbSqlData.MAXNUM))
                                                                        (do
                                                                          (do
                                                                            (values "__jreturn" false)))
                                                                        (do
                                                                          (if (or (or (rawequal (self.itemInterface:getDownloads) nil) (< (: (self.itemInterface:getDownloads) "length") 1)) (> (: (self.itemInterface:getDownloads) "length") AbSqlData.MAXNUM))
                                                                            (do
                                                                              (do
                                                                                (values "__jreturn" false)))
                                                                            (do
                                                                              (if (or (or (rawequal (self.itemInterface:getGroups) nil) (< (: (self.itemInterface:getGroups) "length") 1)) (> (: (self.itemInterface:getGroups) "length") AbSqlData.MAXNUM))
                                                                                (do
                                                                                  (do
                                                                                    (values "__jreturn" false)))
                                                                                (do
                                                                                  (if (or (or (rawequal (self.itemInterface:getOptions) nil) (< (: (self.itemInterface:getOptions) "length") 1)) (> (: (self.itemInterface:getOptions) "length") AbSqlData.MAXNUM))
                                                                                    (do
                                                                                      (do
                                                                                        (values "__jreturn" false)))
                                                                                    (do
                                                                                      (if (or (or (rawequal (self.itemInterface:getPermissions) nil) (< (: (self.itemInterface:getPermissions) "length") 1)) (> (: (self.itemInterface:getPermissions) "length") AbSqlData.MAXNUM))
                                                                                        (do
                                                                                          (do
                                                                                            (values "__jreturn" false)))
                                                                                        (do
                                                                                          (if (or (or (rawequal (self.itemInterface:getSpecials) nil) (< (: (self.itemInterface:getSpecials) "length") 1)) (> (: (self.itemInterface:getSpecials) "length") AbSqlData.MAXNUM))
                                                                                            (do
                                                                                              (do
                                                                                                (values "__jreturn" false)))
                                                                                            (do
                                                                                              (do
                                                                                                (values "__jreturn" true)))))))))))))))))))))))))))))))))))))))))))))))))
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
(java_overload BasicItemValidation "isValid" 0)
(fn BasicItemValidation.validationInfo [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (if (or (or (rawequal (self.itemInterface:getId) nil) (< (: (self.itemInterface:getId) "length") 1)) (> (: (self.itemInterface:getId) "length") AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Id is invalid. Must be number < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM))) ((. (require "allbinary_java") "to_string") " and > 0 digits.<br />")))))
      (var stringValidationUtil (StringValidationUtil.getInstance))
      (if (and (not (rawequal (self.itemInterface:getId) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface:getId)))))
        (do
          (stringBuffer:append "Id is invalid. Must be > 0.<br />")))
      (if (or (or (rawequal (self.itemInterface:getNumber) nil) (< (: (self.itemInterface:getNumber) "length") 1)) (> (: (self.itemInterface:getNumber) "length") AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Number of items is invalid. Must be number < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM))) ((. (require "allbinary_java") "to_string") " and > 0 digits.<br />")))))
      (if (and (not (rawequal (self.itemInterface:getNumber) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface:getNumber)))))
        (do
          (stringBuffer:append "Number of items value is not a valid number.<br />")))
      (if (or (or (rawequal (self.itemInterface:getInBaskets) nil) (< (: (self.itemInterface:getInBaskets) "length") 1)) (> (: (self.itemInterface:getInBaskets) "length") AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Number in baskets is invalid. Must be < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM))) ((. (require "allbinary_java") "to_string") " and > 0 digits.<br />")))))
      (if (and (not (rawequal (self.itemInterface:getInBaskets) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface:getInBaskets)))))
        (do
          (stringBuffer:append "In Baskets value is not a valid number.<br />")))
      (if (or (or (rawequal (self.itemInterface:getWeight) nil) (< (: (self.itemInterface:getWeight) "length") 1)) (> (: (self.itemInterface:getWeight) "length") self.MAXWEIGHT))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Weight value is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXWEIGHT))) ((. (require "allbinary_java") "to_string") " and > 0 digits.<br />")))))
      (if (and (not (rawequal (self.itemInterface:getWeight) nil)) (not (pick-values 1 (stringValidationUtil:isNumber (self.itemInterface:getWeight)))))
        (do
          (stringBuffer:append "Weight value is not a valid number.<br />")))
      (if (or (or (rawequal (self.itemInterface:getEnabled) nil) (< (: (self.itemInterface:getEnabled) "length") 1)) (> (: (self.itemInterface:getEnabled) "length") AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "For Sale value is invalid. Must be < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXSTRING))) ((. (require "allbinary_java") "to_string") " and > 0 characters long.<br />")))))
      (if (or (or (rawequal (self.itemInterface:getNewOrUsed) nil) (< (: (self.itemInterface:getNewOrUsed) "length") 1)) (> (: (self.itemInterface:getNewOrUsed) "length") AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "New Or Used value is invalid. Must be < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXSTRING))) ((. (require "allbinary_java") "to_string") " and > 0 characters long.<br />")))))
      (if (or (or (rawequal (self.itemInterface:getSummary) nil) (< (: (self.itemInterface:getSummary) "length") 1)) (> (: (self.itemInterface:getSummary) "length") AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Summary value is invalid. Must be < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXSTRING))) ((. (require "allbinary_java") "to_string") " and > 0 characters long.<br />")))))
      (if (or (or (rawequal (self.itemInterface:getDescription) nil) (< (: (self.itemInterface:getDescription) "length") 1)) (> (: (self.itemInterface:getDescription) "length") AbSqlData.MAXBLOB))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Description value is invalid. Must be < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXBLOB))) ((. (require "allbinary_java") "to_string") " and > 0 characters long.<br />")))))
      (if (or (or (rawequal (self.itemInterface:getKeywords) nil) (< (: (self.itemInterface:getKeywords) "length") 1)) (> (: (self.itemInterface:getKeywords) "length") AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Keywords value is invalid. Must be < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXSTRING))) ((. (require "allbinary_java") "to_string") " and > 0 characters long.<br />")))))
      (if (or (or (rawequal (self.itemInterface:getCategory) nil) (< (: (self.itemInterface:getCategory) "length") 1)) (> (: (self.itemInterface:getCategory) "length") AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Category value is invalid. Must be < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXSTRING))) ((. (require "allbinary_java") "to_string") " and > 0 characters long.<br />")))))
      (if (or (or (rawequal (self.itemInterface:getType) nil) (< (: (self.itemInterface:getType) "length") 1)) (> (: (self.itemInterface:getType) "length") AbSqlData.MAXSTRING))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Type value is invalid. Must be < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXSTRING))) ((. (require "allbinary_java") "to_string") " and > 0 characters long.<br />")))))
      (if (or (rawequal (self.itemInterface:getPrice) nil) (not (pick-values 1 (: (self.itemInterface:getPrice) "isValid"))))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Price value is invalid. Must be < ") ((. (require "allbinary_java") "to_string") self.MAXPRICE))) ((. (require "allbinary_java") "to_string") " and > 0 in length.<br />")))))
      (if (or (or (rawequal (self.itemInterface:getCustoms) nil) (< (: (self.itemInterface:getCustoms) "length") 1)) (> (: (self.itemInterface:getCustoms) "length") AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Custom items value is invalid. Must be number < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM))) ((. (require "allbinary_java") "to_string") " and > 0 digits.<br />")))))
      (if (or (or (rawequal (self.itemInterface:getDownloads) nil) (< (: (self.itemInterface:getDownloads) "length") 1)) (> (: (self.itemInterface:getDownloads) "length") AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Downloadable item value is invalid. Must be number < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM))) ((. (require "allbinary_java") "to_string") " and > 0 digits.<br />")))))
      (if (or (or (rawequal (self.itemInterface:getGroups) nil) (< (: (self.itemInterface:getGroups) "length") 1)) (> (: (self.itemInterface:getGroups) "length") AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Group item value is invalid. Must be number < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM))) ((. (require "allbinary_java") "to_string") " and > 0 digits.<br />")))))
      (if (or (or (rawequal (self.itemInterface:getOptions) nil) (< (: (self.itemInterface:getOptions) "length") 1)) (> (: (self.itemInterface:getOptions) "length") AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Option item value is invalid. Must be number < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM))) ((. (require "allbinary_java") "to_string") " and > 0 digits.<br />")))))
      (if (or (or (rawequal (self.itemInterface:getPermissions) nil) (< (: (self.itemInterface:getPermissions) "length") 1)) (> (: (self.itemInterface:getPermissions) "length") AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Permission item value is invalid. Must be number < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM))) ((. (require "allbinary_java") "to_string") " and > 0 digits.<br />")))))
      (if (or (or (rawequal (self.itemInterface:getSpecials) nil) (< (: (self.itemInterface:getSpecials) "length") 1)) (> (: (self.itemInterface:getSpecials) "length") AbSqlData.MAXNUM))
        (do
          (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Special item value is invalid. Must be number < ") ((. (require "allbinary_java") "to_string") AbSqlData.MAXNUM))) ((. (require "allbinary_java") "to_string") " and > 0 digits.<br />")))))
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
(java_overload BasicItemValidation "validationInfo" 0)
(fn BasicItemValidation.toValidationInfoDoc [self]
  nil)
(java_overload BasicItemValidation "toValidationInfoDoc" 0)
(fn BasicItemValidation.toValidationInfoNode [self document]
  nil)
(do
  (java_overload BasicItemValidation "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
BasicItemValidation

