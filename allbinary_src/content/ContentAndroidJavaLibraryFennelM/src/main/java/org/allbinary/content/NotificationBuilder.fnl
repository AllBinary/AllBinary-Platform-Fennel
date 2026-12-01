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
(var NotificationBuilder {})
(tset package.loaded "org.allbinary.content.NotificationBuilder" NotificationBuilder)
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
(var NullParcelable (java_lazy "org.allbinary.android.NullParcelable"))
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var PendingIntent (java_lazy "android.app.PendingIntent"))
(var Context (java_lazy "android.content.Context"))
(var Parcelable (java_lazy "android.os.Parcelable"))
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
(set NotificationBuilder.__index NotificationBuilder)
(set NotificationBuilder.className "NotificationBuilder")
(set NotificationBuilder.javaClassName "org.allbinary.content.NotificationBuilder")
(fn NotificationBuilder._jinit [self]
  self)
(fn NotificationBuilder.new []
  (NotificationBuilder._jinit (setmetatable {} NotificationBuilder)))
(fn NotificationBuilder.build [self context command message integer pendingIntent]
  NullParcelable.NULL_PARCELABLE)
(set NotificationBuilder.NULL_NOTIFICATION_BUILDER (NotificationBuilder.new))
NotificationBuilder

