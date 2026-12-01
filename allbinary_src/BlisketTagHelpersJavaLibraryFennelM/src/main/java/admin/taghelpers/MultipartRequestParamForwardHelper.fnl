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
          (self.pageContext:forward (tostring stringBuffer)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put commonStrings.EXCEPTION self "forward()" e))))))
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
  (tostring stringBuffer))
(fn MultipartRequestParamForwardHelper.shouldForward [self]
  (var hashMap (self.requestMapInterface:getRequestHashMap))
  (var requestCommand (hashMap:get GLOBALS2.ADMINCOMMAND))
  (if (or (: (StringValidationUtil.getInstance) "isEmpty" self.command) (and (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" requestCommand))) (rawequal (or (or (and (< self.command requestCommand) (- 1)) (and (> self.command requestCommand) 1)) 0) 0)))
    (do
      true)
    (do
      false)))
MultipartRequestParamForwardHelper

