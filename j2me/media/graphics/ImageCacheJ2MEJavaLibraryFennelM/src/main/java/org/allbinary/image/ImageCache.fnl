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
;; package org.allbinary.image
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageCache {})
(tset package.loaded "org.allbinary.image.ImageCache" ImageCache)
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
(var InputStream (java_lazy "java.io.InputStream"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var GDResources (java_lazy "org.allbinary.game.gd.resource.GDResources"))
(var ABSystemWrapper (java_lazy "org.allbinary.logic.ABSystemWrapper"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Memory (java_lazy "org.allbinary.system.Memory"))
(var ImageCacheBase (require "org.allbinary.image.ImageCacheBase"))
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
(fn java_sleep [milliseconds]
  (var finish (+ (os.clock) (/ milliseconds 1000)))
  (while (< (os.clock) finish) nil))
(set ImageCache.__index ImageCache)
(set ImageCache.className "ImageCache")
(set ImageCache.javaClassName "org.allbinary.image.ImageCache")
(setmetatable ImageCache {"__index" ImageCacheBase})
(fn ImageCache._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.tsUtil (TsUtil.getInstance)))
(fn ImageCache._jinit [self]
  (java_super_init ImageCacheBase self)
  (ImageCache._init_fields self)
  self)
(fn ImageCache.new [...]
  (var self (setmetatable {} ImageCache))
  (ImageCache._jinit self ...)
  self)
(fn ImageCache.addListener [self renderer] nil)
(java_overload ImageCache "addListener" 1)
(fn ImageCache.getIndex [self key]
  (var jf_ret_30 false)
  (var jf_val_30 nil)
  (var gdResources (GDResources.getInstance))
  (var resourceStringArray gdResources.resourceStringArray)
  (var size (or resourceStringArray.n (length resourceStringArray)))
  (for [index 0 (- size 1) &until jf_ret_30]
    (if (rawequal (. resourceStringArray (+ index 1)) key)
      (do
        (set jf_ret_30 true) (set jf_val_30 index))))
  (if jf_ret_30 jf_val_30
    (do
    (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "unable to find key: ") "append" (: (StringUtil.getInstance) "toString" key))) self self.commonStrings.RUN)
    (error ((. (require "java.lang.RuntimeException") "new")) 0)
    (values))))
(java_overload ImageCache "getIndex" 1)
(fn ImageCache.get [self caller width height]
  (var foundIndex (self:getIndexWH width height))
  (var image (self:getFromAvailable foundIndex width height))
  (if (rawequal image NullImage.NULL_IMAGE)
    (do
      (set self.volume (+ self.volume (* width height)))
      (if (> self.volume 32000)
        (do
          (self.tsUtil:gc)
          (set self.volume 0)))
      (set image (self:createImage caller width height))
      (var widths self.widths)
      (if (> self.nextIndex (- (or widths.n (length widths)) 1))
        (do
          (if (rawequal foundIndex (- 1))
            (do
              (set foundIndex self.nextIndex)
              (tset widths (+ self.nextIndex 1) width)
              (tset self.heights (+ self.nextIndex 1) height)
              (set self.nextIndex (+ self.nextIndex 1))))
          (: (. self.listOfList (+ foundIndex 1)) "add" image)))))
  image)
(do
  (java_overload ImageCache "get" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn ImageCache.getWithKey [self key]
  (var image (self:getImage key))
  (if (rawequal image NullImage.NULL_IMAGE)
    (do
      (var resourceUtil (ResourceUtil.getInstance))
      (var resourceInputStream (resourceUtil:getResourceAsStream key))
      (if (rawequal resourceInputStream nil)
        (do
          (error ((. (require "java.lang.RuntimeException") "new") (tostring (: (: (StringMaker.new) "append" "Image resource is not available for key: ") "append" (: (StringUtil.getInstance) "toString" key)))) 0)))
      (var (try_ok try_error try_value) (pcall (fn []
      (set image (self:createImageFromInputStream key resourceInputStream)))))
      (if (not try_ok)
        (do
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          (self.logUtil:put "Exception: Trying Again After GC" self self.commonStrings.GET e)
          (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "InputStream: ") "append" (: (StringUtil.getInstance) "toString" resourceInputStream))) self self.commonStrings.GET)
          (self.tsUtil:gc)
          (self.tsUtil:gc)
          (self.logUtil:putF (Memory.getInfo) self self.commonStrings.GET)
          ((. (require "java.lang.Thread") "sleep") 100)
          (set image (self:createImageFromInputStream key resourceInputStream))))
      (if (J2MEUtil.isHTML)
        nil
        (do
          (resourceInputStream:close)))
      (self.hashtable:put key image)))
  image)
(java_overload ImageCache "getWithKey" 1)
(fn ImageCache.loadImageForAnimation [self] nil)
(java_overload ImageCache "loadImageForAnimation" 0)
(fn ImageCache.progressEnded [self] nil)
(java_overload ImageCache "progressEnded" 0)
(fn ImageCache.runTask [self] nil)
(java_overload ImageCache "runTask" 0)
(fn ImageCache.isLazy [self]
  false)
(java_overload ImageCache "isLazy" 0)
(set ImageCache.NULL_IMAGE_CACHE (ImageCache.new))
ImageCache

