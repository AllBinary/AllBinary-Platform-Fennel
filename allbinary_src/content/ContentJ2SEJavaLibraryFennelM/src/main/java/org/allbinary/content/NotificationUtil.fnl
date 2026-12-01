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
(var NotificationUtil {})
(tset package.loaded "org.allbinary.content.NotificationUtil" NotificationUtil)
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
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var CommandUriAction (java_lazy "org.allbinary.content.CommandUriAction"))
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
(set NotificationUtil.__index NotificationUtil)
(set NotificationUtil.className "NotificationUtil")
(set NotificationUtil.javaClassName "org.allbinary.content.NotificationUtil")
(fn NotificationUtil._init_fields [self]
  (set self.notificationManager (: (: (ResourceUtil.getInstance) "getContext") "getSystemService" Context.NOTIFICATION_SERVICE)))
(fn NotificationUtil._jinit [self]
  (NotificationUtil._init_fields self)
  self)
(fn NotificationUtil.new []
  (NotificationUtil._jinit (setmetatable {} NotificationUtil)))
(fn NotificationUtil.getInstance []
  NotificationUtil.SINGLETON)
(fn NotificationUtil.notify [self command resource message]
  (var context (: (ResourceUtil.getInstance) "getContext"))
  (var intent (: (CommandUriAction.getInstance) "getIntent" command))
  (var integer (: (ResourceUtil.getInstance) "getResourceId" resource))
  (var notification (Notification.new ((. (require "allbinary_java") "number_value") integer "intValue") message ((. (require "java.lang.System") "currentTimeMillis"))))
  (var pendingIntent (PendingIntent.getActivity context 0 intent 0))
  (notification:setLatestEventInfo context (command:getLabel) message pendingIntent)
  (self.notificationManager:notify (: (TsUtil.getInstance) "hashCode" command) notification)
  (values))
(set NotificationUtil.SINGLETON (NotificationUtil.new))
NotificationUtil

