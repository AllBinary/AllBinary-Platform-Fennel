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
;; package org.allbinary.content
(var CommandUriAction {})
(tset package.loaded "org.allbinary.content.CommandUriAction" CommandUriAction)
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
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var Intent (java_lazy "android.content.Intent"))
(var Uri (java_lazy "android.net.Uri"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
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
(set CommandUriAction.__index CommandUriAction)
(set CommandUriAction.className "CommandUriAction")
(set CommandUriAction.javaClassName "org.allbinary.content.CommandUriAction")
(fn CommandUriAction._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.hashtable (: (StdUtil.getInstance) "createHashtable")))
(fn CommandUriAction._jinit [self]
  (CommandUriAction._init_fields self)
  self)
(fn CommandUriAction.new []
  (CommandUriAction._jinit (setmetatable {} CommandUriAction)))
(fn CommandUriAction.getInstance []
  CommandUriAction.instance_f)
(fn CommandUriAction.add [self command url]
  (self.hashtable:put command url)
  (values))
(fn CommandUriAction.process [self command]
  (var (try_ok try_error try_value) (pcall (fn []
      (var intent (self:getIntent command))
      (: (: (ResourceUtil.getInstance) "getContext") "startActivity" intent)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.PROCESS e))))
(fn CommandUriAction.getIntent [self command]
  (var url (self.hashtable:get command))
  (var uri (Uri.parse url))
  (var intent (Intent.new Intent.ACTION_VIEW uri))
  intent)
(set CommandUriAction.instance_f (CommandUriAction.new))
CommandUriAction

