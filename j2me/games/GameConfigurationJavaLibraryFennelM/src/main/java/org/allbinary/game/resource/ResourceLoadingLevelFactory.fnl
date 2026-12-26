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
;; package org.allbinary.game.resource
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ResourceLoadingLevelFactory {})
(tset package.loaded "org.allbinary.game.resource.ResourceLoadingLevelFactory" ResourceLoadingLevelFactory)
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
(var ResourceLoadingLevel (java_lazy "org.allbinary.game.resource.ResourceLoadingLevel"))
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
(set ResourceLoadingLevelFactory.__index ResourceLoadingLevelFactory)
(set ResourceLoadingLevelFactory.className "ResourceLoadingLevelFactory")
(set ResourceLoadingLevelFactory.javaClassName "org.allbinary.game.resource.ResourceLoadingLevelFactory")
(fn ResourceLoadingLevelFactory._init_fields [self]
  (set self.LOAD_EARLY (ResourceLoadingLevel.new "Load Early" (. (require "java.lang.Integer") "MAX_VALUE")))
  (set self.LOAD_TOUCH (ResourceLoadingLevel.new "Load Touch" (- (band (+ (- (. (require "java.lang.Integer") "MAX_VALUE") 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.LOAD_GAME (ResourceLoadingLevel.new "Load Game" (- (band (+ (- (. (require "java.lang.Integer") "MAX_VALUE") 2) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.LEVEL (ResourceLoadingLevel.new "Level" (- (band (+ (- (. (require "java.lang.Integer") "MAX_VALUE") 99) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.MAX_LEVEL (ResourceLoadingLevel.new "Max Level" (- (band (+ (- (. (require "java.lang.Integer") "MAX_VALUE") 100) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.LOAD_ALL (ResourceLoadingLevel.new "Load All" (- 1)))
  (set self.RESOURCE_LOADING_LEVEL_ARRAY_pResourceLoadingLevelFactory [self.LOAD_ALL self.MAX_LEVEL self.LEVEL self.LOAD_GAME self.LOAD_TOUCH self.LOAD_EARLY]))
(fn ResourceLoadingLevelFactory._jinit [self]
  (ResourceLoadingLevelFactory._init_fields self)
  self)
(fn ResourceLoadingLevelFactory.new []
  (ResourceLoadingLevelFactory._jinit (setmetatable {} ResourceLoadingLevelFactory)))
(fn ResourceLoadingLevelFactory.getInstance []
  ResourceLoadingLevelFactory.instance_f)
(fn ResourceLoadingLevelFactory.getLevelString [self level]
  (var jf_ret_19 false)
  (var jf_pack_19 nil)
  (for [index 0 (- (or self.RESOURCE_LOADING_LEVEL_ARRAY_pResourceLoadingLevelFactory.n (length self.RESOURCE_LOADING_LEVEL_ARRAY_pResourceLoadingLevelFactory)) 1) &until jf_ret_19]
    (if (rawequal level (: (. self.RESOURCE_LOADING_LEVEL_ARRAY_pResourceLoadingLevelFactory (+ index 1)) "getLevel"))
      (do
        (set jf_ret_19 true) (set jf_pack_19 (table.pack (: (. self.RESOURCE_LOADING_LEVEL_ARRAY_pResourceLoadingLevelFactory (+ index 1)) "getName"))))))
  (if jf_ret_19 (if jf_pack_19 (table.unpack jf_pack_19 1 jf_pack_19.n))
    (do
    ((. (require "java.lang.Integer") "toString") level))))
(set ResourceLoadingLevelFactory.instance_f (ResourceLoadingLevelFactory.new))
ResourceLoadingLevelFactory

