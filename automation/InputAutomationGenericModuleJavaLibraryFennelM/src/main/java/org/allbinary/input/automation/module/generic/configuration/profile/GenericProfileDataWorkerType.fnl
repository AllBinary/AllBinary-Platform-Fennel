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
;; package org.allbinary.input.automation.module.generic.configuration.profile
(var GenericProfileDataWorkerType {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType" GenericProfileDataWorkerType)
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
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var InputImageType (java_lazy "org.allbinary.input.media.image.InputImageType"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var GenericProfileDataWorkerTypeInterface (require "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerTypeInterface"))
(var GenericProfileDataWorkerData (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerData"))
(var SavedCaptureGenericProfileDataWorkerType (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType"))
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
(set GenericProfileDataWorkerType.__index GenericProfileDataWorkerType)
(set GenericProfileDataWorkerType.className "GenericProfileDataWorkerType")
(set GenericProfileDataWorkerType.javaClassName "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType")
(set GenericProfileDataWorkerType.java_implements " GenericProfileDataWorkerTypeInterface ")
(do
  (set GenericProfileDataWorkerType.java_interfaces (fn []
      [GenericProfileDataWorkerTypeInterface])))
(fn GenericProfileDataWorkerType._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil))))
(fn GenericProfileDataWorkerType._jinit [self name]
  (GenericProfileDataWorkerType._init_fields self)
  (self:setName name)
  (GenericProfileDataWorkerType.hashMap:put (self:getName) self)
  self)
(fn GenericProfileDataWorkerType.new [...]
  (var self (setmetatable {} GenericProfileDataWorkerType))
  (GenericProfileDataWorkerType._jinit self ...)
  self)
(fn GenericProfileDataWorkerType.getName [self]
  self.name_f)
(fn GenericProfileDataWorkerType.setName [self name]
  (set self.name_f name))
(fn GenericProfileDataWorkerType.toXmlNode [self document]
  (var node (ModDomHelper.createTextNode document GenericProfileDataWorkerData.NAME self.name_f))
  node)
(fn GenericProfileDataWorkerType.toString [self]
  (.. ((. (require "allbinary_java") "to_string") "GenericProfileDataWorkerType: ") ((. (require "allbinary_java") "to_string") (self:getName))))
(do
  (set GenericProfileDataWorkerType.__tostring (fn [self]
      (self:toString))))
(fn GenericProfileDataWorkerType.getInstance [node]
  (var name (DomNodeHelper.getTextNodeValue node))
  (GenericProfileDataWorkerType.hashMap:get name))
(set GenericProfileDataWorkerType.hashMap (: (StdUtil.getInstance) "createHashMap"))
(set GenericProfileDataWorkerType.SAVED_CAPTURE SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE)
(set GenericProfileDataWorkerType.SCREEN_CAPTURE (GenericProfileDataWorkerType.new (.. ((. (require "allbinary_java") "to_string") "Screen ") ((. (require "allbinary_java") "to_string") (InputImageType.CAPTURE:getName)))))
(set GenericProfileDataWorkerType.COMPARISON (GenericProfileDataWorkerType.new (InputImageType.COMPARISON:getName)))
(set GenericProfileDataWorkerType.MOTION (GenericProfileDataWorkerType.new (InputImageType.MOTION:getName)))
GenericProfileDataWorkerType

