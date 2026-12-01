;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2026 AllBinary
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
;; package org.allbinary
(var MIDPUtil {})
(tset package.loaded "org.allbinary.MIDPUtil" MIDPUtil)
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
(var IOException (java_lazy "java.io.IOException"))
(var InputStream (java_lazy "java.io.InputStream"))
(var Form (java_lazy "javax.microedition.lcdui.Form"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var Item (java_lazy "javax.microedition.lcdui.Item"))
(var Manager (java_lazy "javax.microedition.media.Manager"))
(var MediaException (java_lazy "javax.microedition.media.MediaException"))
(var Player (java_lazy "javax.microedition.media.Player"))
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
(set MIDPUtil.__index MIDPUtil)
(set MIDPUtil.className "MIDPUtil")
(set MIDPUtil.javaClassName "org.allbinary.MIDPUtil")
(fn MIDPUtil._jinit [self]
  self)
(fn MIDPUtil.new []
  (MIDPUtil._jinit (setmetatable {} MIDPUtil)))
(fn MIDPUtil.getInstance []
  MIDPUtil.instance_f)
(fn MIDPUtil.createImageWH [self width height]
  (Image.createImage width height))
(fn MIDPUtil.createImageFromByteArray [self imageData imageOffset imageLength]
  (Image.createImage imageData imageOffset imageLength))
(fn MIDPUtil.createImageFromInputStream [self inputStream]
  (Image.createImage inputStream))
(fn MIDPUtil.createPlayerFromInputStream [self inputStream type]
  (Manager.createPlayer inputStream type))
(fn MIDPUtil.appendItem [self form item]
  (form:append item))
(set MIDPUtil.instance_f (MIDPUtil.new))
MIDPUtil

