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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BasicOptionItemsRequestHelper {})
(tset package.loaded "admin.taghelpers.BasicOptionItemsRequestHelper" BasicOptionItemsRequestHelper)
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
(var Calendar (java_lazy "java.util.Calendar"))
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var BasicOptionItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData"))
(var BasicOptionItemsEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory"))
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
(set BasicOptionItemsRequestHelper.__index BasicOptionItemsRequestHelper)
(set BasicOptionItemsRequestHelper.className "BasicOptionItemsRequestHelper")
(set BasicOptionItemsRequestHelper.javaClassName "admin.taghelpers.BasicOptionItemsRequestHelper")
(setmetatable BasicOptionItemsRequestHelper {"__index" ModifyTable})
(fn BasicOptionItemsRequestHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.basicItemData (BasicItemData.getInstance))
  (if (= self.request nil)
    (do
      (set self.request nil)))
  (if (= self.id nil)
    (do
      (set self.id nil)))
  (if (= self.optionOneTitle nil)
    (do
      (set self.optionOneTitle nil)))
  (if (= self.defaultOptionItem nil)
    (do
      (set self.defaultOptionItem nil)))
  (if (= self.defaultOptionValue nil)
    (do
      (set self.defaultOptionValue nil)))
  (if (= self.optionItem nil)
    (do
      (set self.optionItem nil)))
  (if (= self.optionValue nil)
    (do
      (set self.optionValue nil)))
  (if (= self.timeEntered nil)
    (do
      (set self.timeEntered nil)))
  (if (= self.lastModified nil)
    (do
      (set self.lastModified nil))))
(fn BasicOptionItemsRequestHelper._jinit [self hashMap pageContext]
  (java_super_init ModifyTable self)
  (BasicOptionItemsRequestHelper._init_fields self)
  (set self.request (pageContext:getRequest))
  (self:getFormData)
  self)
(fn BasicOptionItemsRequestHelper.new [...]
  (var self (setmetatable {} BasicOptionItemsRequestHelper))
  (BasicOptionItemsRequestHelper._jinit self ...)
  self)
(fn BasicOptionItemsRequestHelper.getFormData [self]
  (set self.optionItem (BasicArrayListD.new))
  (set self.optionValue (BasicArrayListD.new))
  (set self.id (self.request:getParameter self.basicItemData.ID))
  (set self.optionOneTitle (self.request:getParameter BasicOptionItemData.OPTION_ONE_TITLE))
  (set self.defaultOptionItem (self.request:getParameter BasicOptionItemData.DEFAULT_OPTION_ITEM))
  (set self.defaultOptionValue (self.request:getParameter BasicOptionItemData.DEFAULT_OPTION_VALUE))
  (self.optionItem:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_ONE_ITEM))
  (self.optionValue:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_ONE_VALUE))
  (self.optionItem:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_TWO_ITEM))
  (self.optionValue:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_TWO_VALUE))
  (self.optionItem:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_THREE_ITEM))
  (self.optionValue:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_THREE_VALUE))
  (self.optionItem:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_FOUR_ITEM))
  (self.optionValue:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_FOUR_VALUE))
  (self.optionItem:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_FIVE_ITEM))
  (self.optionValue:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_FIVE_VALUE))
  (self.optionItem:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_SIX_ITEM))
  (self.optionValue:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_SIX_VALUE))
  (self.optionItem:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_SEVEN_ITEM))
  (self.optionValue:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_SEVEN_VALUE))
  (self.optionItem:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_EIGHT_ITEM))
  (self.optionValue:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_EIGHT_VALUE))
  (self.optionItem:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_NINE_ITEM))
  (self.optionValue:add (self.request:getParameter BasicOptionItemData.OPTION_ONE_NINE_VALUE))
  (set self.timeEntered (self.request:getParameter (. (EntryData.getInstance) "TIMECREATED")))
  (set self.lastModified (self.request:getParameter (. (EntryData.getInstance) "LASTMODIFIED"))))
(java_overload BasicOptionItemsRequestHelper "getFormData" 0 nil "")
(fn BasicOptionItemsRequestHelper.getHashMap [self]
  (var values_jf (: (StdUtil.getInstance) "createHashMap"))
  (values_jf:put self.basicItemData.ID self.id)
  (values_jf:put BasicOptionItemData.OPTION_ONE_ONE_ITEM (self.optionItem:get 0))
  (values_jf:put BasicOptionItemData.OPTION_ONE_ONE_VALUE (self.optionValue:get 0))
  (values_jf:put BasicOptionItemData.OPTION_ONE_TWO_ITEM (self.optionItem:get 1))
  (values_jf:put BasicOptionItemData.OPTION_ONE_TWO_VALUE (self.optionValue:get 1))
  (values_jf:put BasicOptionItemData.OPTION_ONE_THREE_ITEM (self.optionItem:get 2))
  (values_jf:put BasicOptionItemData.OPTION_ONE_THREE_VALUE (self.optionValue:get 2))
  (values_jf:put BasicOptionItemData.OPTION_ONE_FOUR_ITEM (self.optionItem:get 3))
  (values_jf:put BasicOptionItemData.OPTION_ONE_FOUR_VALUE (self.optionValue:get 3))
  (values_jf:put BasicOptionItemData.OPTION_ONE_FIVE_ITEM (self.optionItem:get 4))
  (values_jf:put BasicOptionItemData.OPTION_ONE_FIVE_VALUE (self.optionValue:get 4))
  (values_jf:put BasicOptionItemData.OPTION_ONE_SIX_ITEM (self.optionItem:get 5))
  (values_jf:put BasicOptionItemData.OPTION_ONE_SIX_VALUE (self.optionValue:get 5))
  (values_jf:put BasicOptionItemData.OPTION_ONE_SEVEN_ITEM (self.optionItem:get 6))
  (values_jf:put BasicOptionItemData.OPTION_ONE_SEVEN_VALUE (self.optionValue:get 6))
  (values_jf:put BasicOptionItemData.OPTION_ONE_EIGHT_ITEM (self.optionItem:get 7))
  (values_jf:put BasicOptionItemData.OPTION_ONE_EIGHT_VALUE (self.optionValue:get 7))
  (values_jf:put BasicOptionItemData.OPTION_ONE_NINE_ITEM (self.optionItem:get 8))
  (values_jf:put BasicOptionItemData.OPTION_ONE_NINE_VALUE (self.optionValue:get 8))
  (var calendar (Calendar.getInstance))
  (var time ((. (require "allbinary_java") "new_string") ((. (require "allbinary_java") "to_string") (calendar:getTimeInMillis))))
  (values_jf:put (. (EntryData.getInstance) "LASTMODIFIED") time)
  values_jf)
(java_overload BasicOptionItemsRequestHelper "getHashMap" 0 nil "")
(fn BasicOptionItemsRequestHelper.insert [self]
  (var jf_ret_33 false)
  (var jf_val_33 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var calendar (Calendar.getInstance))
      (var time ((. (require "allbinary_java") "new_string") ((. (require "allbinary_java") "to_string") (calendar:getTimeInMillis))))
      (var values_jf (BasicArrayListD.new))
      (values_jf:add self.id)
      (var size (self.optionValue:size))
      (for [index 0 (- size 1)]
        (values_jf:add (self.optionValue:get index))
        (values_jf:add (self.optionItem:get index)))
      (values_jf:add time)
      (values_jf:add time)
      (: (: (BasicOptionItemsEntityFactory.getInstance) "getBasicOptionItemsEntityInstance") "insert" values_jf)
      (var success (.. "Successfully inserted " (.. ((. (require "allbinary_java") "to_string") self.id) " into items table")))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "insert()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error (.. "Failed to insert " (.. ((. (require "allbinary_java") "to_string") self.id) " into items table")))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "inserts()" e)))
          (set jf_ret_33 true) (set jf_val_33 error)))))
  (if jf_ret_33 jf_val_33
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload BasicOptionItemsRequestHelper "insert" 0 nil "")
(fn BasicOptionItemsRequestHelper.delete [self]
  (var jf_ret_36 false)
  (var jf_val_36 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (: (: (BasicOptionItemsEntityFactory.getInstance) "getBasicOptionItemsEntityInstance") "delete" self.id)
      (var success "Successfully deleted")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "delete()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to delete")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "delete()" e)))
          (set jf_ret_36 true) (set jf_val_36 error)))))
  (if jf_ret_36 jf_val_36
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload BasicOptionItemsRequestHelper "delete" 0 nil "")
(fn BasicOptionItemsRequestHelper.update [self]
  (var jf_ret_38 false)
  (var jf_val_38 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Update Pricing Successful")
      (var values_jf (self:getHashMap))
      (: (: (BasicOptionItemsEntityFactory.getInstance) "getBasicOptionItemsEntityInstance") "update" values_jf)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" self.id) "append" (. (CommonSeps.getInstance) "SPACE")) "append" success)) self "update()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error (.. "Failed to update: " ((. (require "allbinary_java") "to_string") self.id)))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "update()" e)))
          (set jf_ret_38 true) (set jf_val_38 error)))))
  (if jf_ret_38 jf_val_38
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload BasicOptionItemsRequestHelper "update" 0 nil "")
BasicOptionItemsRequestHelper

