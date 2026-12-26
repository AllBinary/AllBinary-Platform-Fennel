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
;; package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var LogoValidation {})
(tset package.loaded "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation" LogoValidation)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var HttpRequestUtil (java_lazy "org.allbinary.logic.communication.http.request.HttpRequestUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var Validation (require "org.allbinary.logic.control.validate.Validation"))
(var FileData (java_lazy "org.allbinary.logic.io.file.FileData"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var FileItem (java_lazy "org.apache.commons.fileupload.FileItem"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var LogoData (java_lazy "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData"))
(var LogoImageFileUtil (java_lazy "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoImageFileUtil"))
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
(set LogoValidation.__index LogoValidation)
(set LogoValidation.className "LogoValidation")
(set LogoValidation.javaClassName "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation")
(setmetatable LogoValidation {"__index" Validation})
(set LogoValidation.java_implements " DomNodeInterface ")
(do
  (set LogoValidation.java_interfaces (fn []
      [DomNodeInterface])))
(fn LogoValidation._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.logoFileItem_pLogoValidation nil)
    (do
      (set self.logoFileItem_pLogoValidation nil)))
  (if (= self.logoAbPath_pLogoValidation nil)
    (do
      (set self.logoAbPath_pLogoValidation nil)))
  (if (= self.logoFile_pLogoValidation nil)
    (do
      (set self.logoFile_pLogoValidation nil)))
  (if (= self.isFile_pLogoValidation nil)
    (do
      (set self.isFile_pLogoValidation false))))
(fn LogoValidation._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (LogoValidation._new0 self ...)) (= count 1)
    (do
      (LogoValidation._new1 self ...))
    (do
      (error (.. "No constructor of LogoValidation takes " (.. count " arguments")))
      (values))))
(fn LogoValidation.new [...]
  (var self (setmetatable {} LogoValidation))
  (LogoValidation._jinit self ...)
  self)
(fn LogoValidation._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "Node")))
    (do
      (LogoValidation._new1_1 self ...))
    (do
      (LogoValidation._new1_2 self ...))))
(fn LogoValidation._new0 [self]
  (java_super_init Validation self)
  (LogoValidation._init_fields self)
  (set self.isFile_pLogoValidation false)
  (set self.logoAbPath_pLogoValidation nil)
  (set self.logoFile_pLogoValidation nil)
  self)
(fn LogoValidation._new1_1 [self node]
  (java_super_init Validation self)
  (LogoValidation._init_fields self)
  (set self.isFile_pLogoValidation false)
  (set self.logoAbPath_pLogoValidation (AbPath.new (: (DomSearchHelper.getNode (. (LogoData.getInstance) "IMAGEPATH") (node:getChildNodes)) "getNodeValue") (. (StringUtil.getInstance) "EMPTY_STRING")))
  (set self.logoFile_pLogoValidation (: (DomSearchHelper.getNode (. (LogoData.getInstance) "IMAGEFILENAME") (node:getChildNodes)) "getNodeValue"))
  self)
(fn LogoValidation._new1_2 [self hashMap]
  (java_super_init Validation self)
  (LogoValidation._init_fields self)
  (set self.isFile_pLogoValidation true)
  (self:getFormData hashMap)
  self)
(fn LogoValidation.getFormData [self hashMap]
  (set self.logoFileItem_pLogoValidation (hashMap:get (. (LogoData.getInstance) "IMAGE")))
  (set self.logoAbPath_pLogoValidation (AbPath.new (hashMap:get (. (LogoData.getInstance) "IMAGEPATH")) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (if (not (rawequal self.logoFileItem_pLogoValidation nil))
    (do
      (set self.logoFile_pLogoValidation (: (HttpRequestUtil.getInstance) "generateFileName" (self.logoFileItem_pLogoValidation:getName)))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "HashMap: ")
      (stringBuffer:append ((. (require "allbinary_java") "to_string") hashMap))
      (stringBuffer:append "\nLogoFileName: ")
      (stringBuffer:append self.logoFile_pLogoValidation)
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "getFormData()"))))
(do
  (java_overload LogoValidation "getFormData" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap")))) "ClassOrInterfaceType:HashMap"))
(fn LogoValidation.isValid [self]
  (var jf_ret_40 false)
  (var jf_val_40 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_41 false)
      (var jf_pack_41 nil)
      (var valid true)
      (var fileData (FileData.getInstance))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF "LogoValidation" self self.commonStrings.IS_VALID)))
      (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" ((. (require "allbinary_java") "to_string") self.logoAbPath_pLogoValidation) 0 512)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (self.logUtil:putF (.. "logoPath is invalid: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") self.logoAbPath_pLogoValidation))) self self.commonStrings.IS_VALID)))
          (do
            (values "__jreturn" false)))
        (do
          (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" self.logoFile_pLogoValidation fileData.MINLEN fileData.MAXLEN)))
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                (do
                  (self.logUtil:putF (.. "logoFile is invalid: " ((. (require "allbinary_java") "to_string") self.logoFile_pLogoValidation)) self self.commonStrings.IS_VALID)))
              (do
                (values "__jreturn" false)))
            (do
              (if self.isFile_pLogoValidation
                (do
                  (if (rawequal self.logoFileItem_pLogoValidation nil)
                    (do
                      (do
                        (set jf_ret_41 true) (set jf_pack_41 (table.pack "__jreturn" false)))))
                  (when (not jf_ret_41)
                    (if (or (> (self.logoFileItem_pLogoValidation:getSize) fileData.MAXIMAGEFILESIZE) (< (self.logoFileItem_pLogoValidation:getSize) fileData.MINIMAGEFILESIZE))
                      (do
                        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                          (do
                            (self.logUtil:putF (.. "Image File Is Not The Right Size. " (.. ((. (require "allbinary_java") "to_string") fileData.MINIMAGEFILESIZE) (.. "< > " ((. (require "allbinary_java") "to_string") fileData.MAXIMAGEFILESIZE)))) self self.commonStrings.IS_VALID)))
                        (do
                          (set jf_ret_41 true) (set jf_pack_41 (table.pack "__jreturn" false))))))))
              (if jf_ret_41 (if jf_pack_41 (table.unpack jf_pack_41 1 jf_pack_41.n))
                (do
                (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                  (do
                    (self.logUtil:putF (.. "Logo Validation: " ((. (require "allbinary_java") "to_string") valid)) self self.commonStrings.IS_VALID)))
                (do
                  (values "__jreturn" valid)))))))))))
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
          (set jf_ret_40 true) (set jf_val_40 false)))))
  (if jf_ret_40 jf_val_40
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload LogoValidation "isValid" 0 nil "")
(fn LogoValidation.validationInfo [self]
  (var jf_ret_42 false)
  (var jf_val_42 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Logo is not valid.")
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
          (set jf_ret_42 true) (set jf_val_42 "Error Validating Form")))))
  (if jf_ret_42 jf_val_42
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload LogoValidation "validationInfo" 0 nil "")
(fn LogoValidation.toValidationInfoDoc [self]
  nil)
(java_overload LogoValidation "toValidationInfoDoc" 0 nil "")
(fn LogoValidation.toValidationInfoNode [self document]
  nil)
(do
  (java_overload LogoValidation "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document")))) "ClassOrInterfaceType:Document"))
(fn LogoValidation.toHashMap [self]
  (var stringUtil (StringUtil.getInstance))
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put (. (LogoData.getInstance) "IMAGE") stringUtil.EMPTY_STRING)
  (if (not (rawequal self.logoFile_pLogoValidation nil))
    (do
      (hashMap:put (. (LogoData.getInstance) "IMAGEPATH") ((. (require "allbinary_java") "to_string") self.logoAbPath_pLogoValidation))
      (hashMap:put (. (LogoData.getInstance) "IMAGEFILENAME") self.logoFile_pLogoValidation))
    (do
      (hashMap:put (. (LogoData.getInstance) "IMAGEPATH") nil)
      (hashMap:put (. (LogoData.getInstance) "IMAGEFILENAME") self.logoFile_pLogoValidation)))
  hashMap)
(java_overload LogoValidation "toHashMap" 0 nil "")
(fn LogoValidation.toXmlNode [self document]
  (var hashMap (self:toHashMap))
  (ModDomHelper.createNameValueNodes document (. (LogoData.getInstance) "NAME") hashMap))
(do
  (java_overload LogoValidation "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document")))) "ClassOrInterfaceType:Document"))
(fn LogoValidation.processLogoFile [self]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Processing logoFile: ")
      (stringBuffer:append ((. (require "allbinary_java") "to_string") self.logoAbPath_pLogoValidation))
      (stringBuffer:append self.logoFile_pLogoValidation)
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "processLogoFile()")))
  (: (LogoImageFileUtil.new self.logoAbPath_pLogoValidation self.logoFile_pLogoValidation) "saveFiles" self.logoFileItem_pLogoValidation)
  (values))
(java_overload LogoValidation "processLogoFile" 0 nil "")
LogoValidation

