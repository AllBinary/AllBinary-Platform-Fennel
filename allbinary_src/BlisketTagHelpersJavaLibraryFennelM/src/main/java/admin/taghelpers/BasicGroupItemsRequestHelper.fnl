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
(var BasicGroupItemsRequestHelper {})
(tset package.loaded "admin.taghelpers.BasicGroupItemsRequestHelper" BasicGroupItemsRequestHelper)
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
(var BasicGroupItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.group.BasicGroupItemData"))
(var BasicGroupItemsEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.groups.BasicGroupItemsEntityFactory"))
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
(set BasicGroupItemsRequestHelper.__index BasicGroupItemsRequestHelper)
(set BasicGroupItemsRequestHelper.className "BasicGroupItemsRequestHelper")
(set BasicGroupItemsRequestHelper.javaClassName "admin.taghelpers.BasicGroupItemsRequestHelper")
(setmetatable BasicGroupItemsRequestHelper {"__index" ModifyTable})
(fn BasicGroupItemsRequestHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.basicItemData (BasicItemData.getInstance))
  (if (= self.request nil)
    (do
      (set self.request nil)))
  (if (= self.id nil)
    (do
      (set self.id nil)))
  (if (= self.itemOne nil)
    (do
      (set self.itemOne nil)))
  (if (= self.itemTwo nil)
    (do
      (set self.itemTwo nil)))
  (if (= self.itemThree nil)
    (do
      (set self.itemThree nil)))
  (if (= self.itemFour nil)
    (do
      (set self.itemFour nil)))
  (if (= self.itemFive nil)
    (do
      (set self.itemFive nil)))
  (if (= self.itemSix nil)
    (do
      (set self.itemSix nil)))
  (if (= self.itemSeven nil)
    (do
      (set self.itemSeven nil)))
  (if (= self.itemEight nil)
    (do
      (set self.itemEight nil)))
  (if (= self.itemNine nil)
    (do
      (set self.itemNine nil)))
  (if (= self.itemTen nil)
    (do
      (set self.itemTen nil)))
  (if (= self.timeEntered nil)
    (do
      (set self.timeEntered nil)))
  (if (= self.lastModified nil)
    (do
      (set self.lastModified nil))))
(fn BasicGroupItemsRequestHelper._jinit [self hashMap pageContext]
  (java_super_init ModifyTable self)
  (BasicGroupItemsRequestHelper._init_fields self)
  (set self.request (pageContext:getRequest))
  (self:getFormData)
  self)
(fn BasicGroupItemsRequestHelper.new [...]
  (var self (setmetatable {} BasicGroupItemsRequestHelper))
  (BasicGroupItemsRequestHelper._jinit self ...)
  self)
(fn BasicGroupItemsRequestHelper.getFormData [self]
  (set self.id (self.request:getParameter self.basicItemData.ID))
  (set self.itemOne (self.request:getParameter BasicGroupItemData.ITEM_ONE))
  (set self.itemTwo (self.request:getParameter BasicGroupItemData.ITEM_TWO))
  (set self.itemThree (self.request:getParameter BasicGroupItemData.ITEM_THREE))
  (set self.itemFour (self.request:getParameter BasicGroupItemData.ITEM_FOUR))
  (set self.itemFive (self.request:getParameter BasicGroupItemData.ITEM_FIVE))
  (set self.itemSix (self.request:getParameter BasicGroupItemData.ITEM_SIX))
  (set self.itemSeven (self.request:getParameter BasicGroupItemData.ITEM_SEVEN))
  (set self.itemEight (self.request:getParameter BasicGroupItemData.ITEM_EIGHT))
  (set self.itemNine (self.request:getParameter BasicGroupItemData.ITEM_NINE))
  (set self.itemTen (self.request:getParameter BasicGroupItemData.ITEM_TEN))
  (set self.timeEntered (self.request:getParameter (. (EntryData.getInstance) "TIMECREATED")))
  (set self.lastModified (self.request:getParameter (. (EntryData.getInstance) "LASTMODIFIED"))))
(java_overload BasicGroupItemsRequestHelper "getFormData" 0 nil "")
(fn BasicGroupItemsRequestHelper.getHashMap [self]
  (var values_jf (: (StdUtil.getInstance) "createHashMap"))
  (values_jf:put self.basicItemData.ID self.id)
  (values_jf:put BasicGroupItemData.ITEM_ONE self.itemOne)
  (values_jf:put BasicGroupItemData.ITEM_TWO self.itemTwo)
  (values_jf:put BasicGroupItemData.ITEM_THREE self.itemThree)
  (values_jf:put BasicGroupItemData.ITEM_FOUR self.itemFour)
  (values_jf:put BasicGroupItemData.ITEM_FIVE self.itemFive)
  (values_jf:put BasicGroupItemData.ITEM_SIX self.itemSix)
  (values_jf:put BasicGroupItemData.ITEM_SEVEN self.itemSeven)
  (values_jf:put BasicGroupItemData.ITEM_EIGHT self.itemEight)
  (values_jf:put BasicGroupItemData.ITEM_NINE self.itemNine)
  (values_jf:put BasicGroupItemData.ITEM_TEN self.itemTen)
  (var calendar (Calendar.getInstance))
  (var time ((. (require "allbinary_java") "new_string") ((. (require "allbinary_java") "to_string") (calendar:getTimeInMillis))))
  (values_jf:put (. (EntryData.getInstance) "LASTMODIFIED") time)
  values_jf)
(java_overload BasicGroupItemsRequestHelper "getHashMap" 0 nil "")
(fn BasicGroupItemsRequestHelper.insert [self]
  (var jf_ret_33 false)
  (var jf_val_33 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var calendar (Calendar.getInstance))
      (var time ((. (require "allbinary_java") "new_string") ((. (require "allbinary_java") "to_string") (calendar:getTimeInMillis))))
      (var values_jf (BasicArrayListD.new))
      (values_jf:add self.id)
      (values_jf:add self.itemOne)
      (values_jf:add self.itemTwo)
      (values_jf:add self.itemThree)
      (values_jf:add self.itemFour)
      (values_jf:add self.itemFive)
      (values_jf:add self.itemSix)
      (values_jf:add self.itemSeven)
      (values_jf:add self.itemEight)
      (values_jf:add self.itemNine)
      (values_jf:add self.itemTen)
      (values_jf:add time)
      (values_jf:add time)
      (: (: (BasicGroupItemsEntityFactory.getInstance) "getBasicGroupItemsEntityInstance") "insert" values_jf)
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
(java_overload BasicGroupItemsRequestHelper "insert" 0 nil "")
(fn BasicGroupItemsRequestHelper.delete [self]
  (var jf_ret_35 false)
  (var jf_val_35 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (: (: (BasicGroupItemsEntityFactory.getInstance) "getBasicGroupItemsEntityInstance") "delete" self.id)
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
          (set jf_ret_35 true) (set jf_val_35 error)))))
  (if jf_ret_35 jf_val_35
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload BasicGroupItemsRequestHelper "delete" 0 nil "")
(fn BasicGroupItemsRequestHelper.update [self]
  (var jf_ret_37 false)
  (var jf_val_37 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Update Pricing Successful")
      (var values_jf (self:getHashMap))
      (: (: (BasicGroupItemsEntityFactory.getInstance) "getBasicGroupItemsEntityInstance") "update" values_jf)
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
          (set jf_ret_37 true) (set jf_val_37 error)))))
  (if jf_ret_37 jf_val_37
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload BasicGroupItemsRequestHelper "update" 0 nil "")
BasicGroupItemsRequestHelper

