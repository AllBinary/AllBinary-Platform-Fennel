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
;; package views.generic.address
(var StatesView {})
(tset package.loaded "views.generic.address.StatesView" StatesView)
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
(var StreetAddressData (java_lazy "org.allbinary.business.user.address.StreetAddressData"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var FREEBLISKET_PATH_GLOBALS (java_lazy "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var LineReader (java_lazy "org.allbinary.logic.io.LineReader"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set StatesView.__index StatesView)
(set StatesView.className "StatesView")
(set StatesView.javaClassName "views.generic.address.StatesView")
(set StatesView.java_implements " DomNodeInterface ")
(do
  (set StatesView.java_interfaces (fn []
      [DomNodeInterface])))
(fn StatesView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance)))
(fn StatesView._jinit [self]
  (StatesView._init_fields self)
  self)
(fn StatesView.new [...]
  (var self (setmetatable {} StatesView))
  (StatesView._jinit self ...)
  self)
(fn StatesView.toXmlNode [self document]
  (var (try_ok try_error try_value) (pcall (fn []
      (var node (document:createElement StreetAddressData.STATES))
      (var statesFile (.. ((. (require "allbinary_java") "to_string") (+ (URLGLOBALS.getMainPath) (. (FREEBLISKET_PATH_GLOBALS.getInstance) "LINEDATAPATH"))) ((. (require "allbinary_java") "to_string") "states.txt")))
      (var lineReader (LineReader.new statesFile))
      (while (lineReader:hasNext)
        (var option (lineReader:next))
        (node:appendChild (ModDomHelper.createNameValueNodes document StreetAddressData.STATE option)))
      (do
        (values "__jreturn" node)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "toXmlNode" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
StatesView

