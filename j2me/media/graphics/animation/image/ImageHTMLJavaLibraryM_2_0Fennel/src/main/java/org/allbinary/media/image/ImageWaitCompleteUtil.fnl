;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.media.image
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageWaitCompleteUtil {})
(tset package.loaded "org.allbinary.media.image.ImageWaitCompleteUtil" ImageWaitCompleteUtil)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var GameFeatureImageCacheFactory (java_lazy "org.allbinary.image.GameFeatureImageCacheFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var HashtableUtil (java_lazy "org.allbinary.util.HashtableUtil"))
(var PlaynImage (java_lazy "org.microemu.device.playn.PlaynImage"))
(var CoreImage (java_lazy "playn.core.CoreImage"))
(var ImageCompleteUtil (require "org.allbinary.media.image.ImageCompleteUtil"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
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
(set ImageWaitCompleteUtil.__index ImageWaitCompleteUtil)
(set ImageWaitCompleteUtil.className "ImageWaitCompleteUtil")
(set ImageWaitCompleteUtil.javaClassName "org.allbinary.media.image.ImageWaitCompleteUtil")
(setmetatable ImageWaitCompleteUtil {"__index" ImageCompleteUtil})
(fn ImageWaitCompleteUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.timeDelayHelper (TimeDelayHelper.new 18000))
  (set self.allTimeDelayHelper (TimeDelayHelper.new 120000)))
(fn ImageWaitCompleteUtil._jinit [self]
  (java_super_init ImageCompleteUtil self)
  (ImageWaitCompleteUtil._init_fields self)
  self)
(fn ImageWaitCompleteUtil.new [...]
  (var self (setmetatable {} ImageWaitCompleteUtil))
  (ImageWaitCompleteUtil._jinit self ...)
  self)
(fn ImageWaitCompleteUtil.waitForImage [self image name]
  (self.timeDelayHelper:setStartTimeTNT)
  (self:waitForATime image name self.timeDelayHelper)
  (values))
(do
  (java_overload ImageWaitCompleteUtil "waitForImage" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Image"))) (or (= java_a2 nil) (= (type java_a2) "string"))))))
(fn ImageWaitCompleteUtil.handleTimeout [self name]
  (if (self.timeDelayHelper:isTimeTNT)
    (do
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") ((. (require "allbinary_java") "to_string") name))) 0))))
(do
  (java_overload ImageWaitCompleteUtil "handleTimeout" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn ImageWaitCompleteUtil.waitForATime [self image name timeDelayHelper]
  (var playnImage image)
  (var playnCoreImage (playnImage:getImage))
  (while (or (not (pick-values 1 (playnCoreImage:isReady))) (<= (+ (playnCoreImage:width) (playnCoreImage:height)) 0))
    (if (timeDelayHelper:isTimeTNT)
      (do
        (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") ((. (require "allbinary_java") "to_string") name))) 0))))
  (if (not (pick-values 1 (image:isReady)))
    (do
      (image:init (image:getImage)))))
(do
  (java_overload ImageWaitCompleteUtil "waitForATime" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Image"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (java_is java_a3 "TimeDelayHelper"))))))
(fn ImageWaitCompleteUtil.waitForAll [self]
  (self.allTimeDelayHelper:setStartTimeTNT)
  (var hashtable (: (GameFeatureImageCacheFactory.getInstance) "getHashtableP"))
  (var objectArray (: (HashtableUtil.getInstance) "getKeysAsArray" hashtable))
  (var size (or objectArray.n (length objectArray)))
  (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "Image Total: ") ((. (require "allbinary_java") "to_string") size)) self "waitForAll")
  (for [index 0 (- size 1)]
    (self:waitForATime (hashtable:get (. objectArray (+ index 1))) (. objectArray (+ index 1)) self.allTimeDelayHelper)))
(java_overload ImageWaitCompleteUtil "waitForAll" 0)
ImageWaitCompleteUtil

