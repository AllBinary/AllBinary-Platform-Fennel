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
(var MultipartRequestParamForwardHelper {})
(tset package.loaded "admin.taghelpers.MultipartRequestParamForwardHelper" MultipartRequestParamForwardHelper)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
(var RequestMapInterface (java_lazy "org.allbinary.logic.communication.http.request.RequestMapInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var HelperTag (java_lazy "tags.HelperTag"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var InventoryItemViewParentTagHelper (java_lazy "admin.taghelpers.InventoryItemViewParentTagHelper"))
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
(set MultipartRequestParamForwardHelper.__index MultipartRequestParamForwardHelper)
(set MultipartRequestParamForwardHelper.className "MultipartRequestParamForwardHelper")
(set MultipartRequestParamForwardHelper.javaClassName "admin.taghelpers.MultipartRequestParamForwardHelper")
(fn MultipartRequestParamForwardHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.pageContext nil)
    (do
      (set self.pageContext nil)))
  (if (= self.requestMapInterface nil)
    (do
      (set self.requestMapInterface nil)))
  (if (= self.page nil)
    (do
      (set self.page nil)))
  (if (= self.command nil)
    (do
      (set self.command nil)))
  (if (= self.paramVector nil)
    (do
      (set self.paramVector nil))))
(fn MultipartRequestParamForwardHelper._jinit [self parentHelperTag page command paramVector pageContext]
  (MultipartRequestParamForwardHelper._init_fields self)
  (set self.pageContext pageContext)
  (set self.page page)
  (set self.command command)
  (set self.paramVector paramVector)
  (set self.requestMapInterface (: (InventoryItemViewParentTagHelper.getInstance) "getRequestMapInterface" parentHelperTag))
  self)
(fn MultipartRequestParamForwardHelper.new [...]
  (var self (setmetatable {} MultipartRequestParamForwardHelper))
  (MultipartRequestParamForwardHelper._jinit self ...)
  self)
(fn MultipartRequestParamForwardHelper.forward [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (self:shouldForward)
        (do
          (var params (self:getParams))
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append self.page)
          (stringBuffer:append params)
          (self.pageContext:forward ((. (require "allbinary_java") "to_string") stringBuffer)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put commonStrings.EXCEPTION self "forward()" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn MultipartRequestParamForwardHelper.getParams [self]
  (var commonSeps (CommonSeps.getInstance))
  (var AMP commonSeps.AMPERSAND)
  (var QUESTION commonSeps.QUESTION)
  (var EQUALS commonSeps.EQUALS)
  (var hashMap (self.requestMapInterface:getRequestHashMap))
  (var stringBuffer (StringMaker.new))
  (var size (self.paramVector:size))
  (for [index 0 (- size 1)]
    (var key (self.paramVector:get index))
    (var value (hashMap:get key))
    (if (not (rawequal index 0))
      (do
        (stringBuffer:append AMP))
      (do
        (stringBuffer:append QUESTION)))
    (stringBuffer:append key)
    (stringBuffer:append EQUALS)
    (stringBuffer:append value))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(fn MultipartRequestParamForwardHelper.shouldForward [self]
  (var hashMap (self.requestMapInterface:getRequestHashMap))
  (var requestCommand (hashMap:get GLOBALS2.ADMINCOMMAND))
  (if (or (: (StringValidationUtil.getInstance) "isEmpty" self.command) (and (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" requestCommand))) (rawequal (or (or (and (< self.command requestCommand) (- 1)) (and (> self.command requestCommand) 1)) 0) 0)))
    (do
      true)
    (do
      false)))
MultipartRequestParamForwardHelper

