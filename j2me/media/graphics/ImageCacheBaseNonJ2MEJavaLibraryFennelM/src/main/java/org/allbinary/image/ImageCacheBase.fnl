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
(var ImageCacheBase {})
(tset package.loaded "org.allbinary.image.ImageCacheBase" ImageCacheBase)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var ImageFactory (java_lazy "org.allbinary.image.ImageFactory"))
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
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set ImageCacheBase.__index ImageCacheBase)
(set ImageCacheBase.className "ImageCacheBase")
(set ImageCacheBase.javaClassName "org.allbinary.image.ImageCacheBase")
(fn ImageCacheBase._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.imageFactory (ImageFactory.getInstance))
  (set self.hashtable (: (StdUtil.getInstance) "createHashtable"))
  (set self.SIZE 128)
  (set self.widths (java_typed_array "I" (java_new_array 0 self.SIZE)))
  (set self.heights (java_typed_array "I" (java_new_array 0 self.SIZE)))
  (set self.listOfList (java_new_array nil self.SIZE))
  (set self.availableListOfList (java_new_array nil self.SIZE))
  (set self.volume 0)
  (set self.nextIndex 0))
(fn ImageCacheBase._jinit [self]
  (ImageCacheBase._init_fields self)
  (for [index (- (or self.listOfList.n (length self.listOfList)) 1) 0 (- 1)]
    (tset self.listOfList (+ index 1) (BasicArrayListD.new)))
  (for [index (- (or self.availableListOfList.n (length self.availableListOfList)) 1) 0 (- 1)]
    (tset self.availableListOfList (+ index 1) (BasicArrayListD.new)))
  self)
(fn ImageCacheBase.new [...]
  (var self (setmetatable {} ImageCacheBase))
  (ImageCacheBase._jinit self ...)
  self)
(fn ImageCacheBase.getImage [self resourceId]
  (var imageCanBeNull (self.hashtable:get resourceId))
  (if (rawequal imageCanBeNull nil)
    (do
      NullImage.NULL_IMAGE)
    (do
      imageCanBeNull)))
(fn ImageCacheBase.releaseAll [self]
  (for [index (- (or self.listOfList.n (length self.listOfList)) 1) 0 (- 1)]
    (: (. self.availableListOfList (+ index 1)) "clear")
    (: (. self.availableListOfList (+ index 1)) "addAllList" (. self.listOfList (+ index 1))))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "ImageCache: ") "append" ((. (require "allbinary_java") "to_string") self))) self "releaseAll")
  (values))
(fn ImageCacheBase.getIndexWH [self width height]
  (var jf_ret_32 false)
  (var jf_val_32 nil)
  (var foundIndex (- 1))
  (var size (or self.widths.n (length self.widths)))
  (for [index 0 (- size 1) &until jf_ret_32]
    (if (and (rawequal (. self.widths (+ index 1)) width) (rawequal (. self.heights (+ index 1)) height))
      (do
        (set foundIndex index)
        (set jf_ret_32 true) (set jf_val_32 foundIndex))))
  (if jf_ret_32 jf_val_32
    (do
    foundIndex)))
(fn ImageCacheBase.getFromAvailable [self foundIndex width height]
  (var jf_ret_34 false)
  (var jf_pack_34 nil)
  (if (not (rawequal foundIndex (- 1)))
    (do
      (if (> (: (. self.availableListOfList (+ foundIndex 1)) "size") 0)
        (do
          (var list_jf (. self.availableListOfList (+ foundIndex 1)))
          (set jf_ret_34 true) (set jf_pack_34 (table.pack (list_jf:removeAt (- (list_jf:size) 1))))))))
  (if jf_ret_34 (if jf_pack_34 (table.unpack jf_pack_34 1 jf_pack_34.n))
    (do
    NullImage.NULL_IMAGE)))
(fn ImageCacheBase.get [self caller width height]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn ImageCacheBase.getWithKey [self key]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn ImageCacheBase.createImage [self caller width height]
  (self.imageFactory:createImage caller width height))
(fn ImageCacheBase.createImageFromInputStream [self key inputStream]
  (self.imageFactory:createImageFromInputStream key inputStream))
(fn ImageCacheBase.toString [self]
  (var stringBuffer (StringMaker.new))
  (for [index (- (band (+ (- self.nextIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 0 (- 1)]
    (var width (. self.widths (+ index 1)))
    (var height (. self.heights (+ index 1)))
    (var total (: (. self.listOfList (+ index 1)) "size"))
    (var totalAvailable (: (. self.availableListOfList (+ index 1)) "size"))
    (stringBuffer:append " w: ")
    (stringBuffer:appendint width)
    (stringBuffer:append " h: ")
    (stringBuffer:appendint height)
    (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
    (stringBuffer:append (. (CommonLabels.getInstance) "TOTAL_LABEL"))
    (stringBuffer:appendint total)
    (stringBuffer:append " available: ")
    (stringBuffer:appendint totalAvailable))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set ImageCacheBase.__tostring (fn [self]
      (self:toString))))
(fn ImageCacheBase.getHashtableP [self]
  self.hashtable)
(fn ImageCacheBase.init [self image] nil)
(fn ImageCacheBase.initProgress [self] nil)
ImageCacheBase

