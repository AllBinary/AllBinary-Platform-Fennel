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
(var Notification (java_lazy "android.app.Notification"))
(var NotificationManager (java_lazy "android.app.NotificationManager"))
(var PendingIntent (java_lazy "android.app.PendingIntent"))
(var Context (java_lazy "android.content.Context"))
(var Intent (java_lazy "android.content.Intent"))
(var AndroidInfoFactory (java_lazy "org.allbinary.android.AndroidInfoFactory"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var CommandUriAction (java_lazy "org.allbinary.content.CommandUriAction"))
(var NotificationBuilder (java_lazy "org.allbinary.content.NotificationBuilder"))
(var NotificationBuilderAPI23 (java_lazy "org.allbinary.content.NotificationBuilderAPI23"))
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
  (set self.logUtil (LogUtil.getInstance))
  (set self.notificationManager (: (: (ResourceUtil.getInstance) "getContext") "getSystemService" Context.NOTIFICATION_SERVICE))
  (if (= self.notificationBuilder nil)
    (do
      (set self.notificationBuilder nil))))
(fn NotificationUtil.getInstance []
  NotificationUtil.SINGLETON)
(fn NotificationUtil._jinit [self]
  (NotificationUtil._init_fields self)
  (var SDK_VERSION (: (AndroidInfoFactory.getInstance) "getVersion"))
  (if (> SDK_VERSION 22)
    (do
      (set self.notificationBuilder (NotificationBuilderAPI23.new)))
    (do
      (set self.notificationBuilder NotificationBuilder.NULL_NOTIFICATION_BUILDER)))
  self)
(fn NotificationUtil.new [...]
  (var self (setmetatable {} NotificationUtil))
  (NotificationUtil._jinit self ...)
  self)
(fn NotificationUtil.notify [self command resource message]
  (var context (: (ResourceUtil.getInstance) "getContext"))
  (var intent (: (CommandUriAction.getInstance) "getIntent" command))
  (var integer (: (ResourceUtil.getInstance) "getResourceId" resource))
  (var FLAG_IMMUTABLE (- (band (+ (lshift 1 (band 26 31)) 0x80000000) 0xffffffff) 0x80000000))
  (var SDK_VERSION (: (AndroidInfoFactory.getInstance) "getVersion"))
  (var pendingIntent (PendingIntent.getActivity context 0 intent ((fn []
      (if (> SDK_VERSION 22)
        (do
          FLAG_IMMUTABLE)
        (do
          0))))))
  (if (rawequal self.notificationBuilder nil)
    (do
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:putF commonStrings.EXCEPTION self commonStrings.NOT_IMPLEMENTED)
      (values))
    (do
      (self.notificationBuilder:build context command message integer pendingIntent)
      (values))))
(set NotificationUtil.SINGLETON (NotificationUtil.new))
NotificationUtil

