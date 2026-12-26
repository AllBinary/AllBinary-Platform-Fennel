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
;; package org.allbinary.logic.system.security.crypt
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var WeakCrypt {})
(tset package.loaded "org.allbinary.logic.system.security.crypt.WeakCrypt" WeakCrypt)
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
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AbCrypt (java_lazy "org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt"))
(var KeySpecFactory (java_lazy "org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var DatabaseEncoder (java_lazy "org.allbinary.logic.system.security.crypt.DatabaseEncoder"))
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
(set WeakCrypt.__index WeakCrypt)
(set WeakCrypt.className "WeakCrypt")
(set WeakCrypt.javaClassName "org.allbinary.logic.system.security.crypt.WeakCrypt")
(fn WeakCrypt._init_fields [self]
  (set self.tsUtil_pWeakCrypt (TsUtil.getInstance))
  (set self.abCrypt_pWeakCrypt (AbCrypt.new (. (KeySpecFactory.getInstance) "DES"))))
(fn WeakCrypt._jinit [self key]
  (WeakCrypt._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.abCrypt_pWeakCrypt:init (. WeakCrypt.keys (+ key 1)))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (PreLogUtil.putOE commonStrings.EXCEPTION self "SuperCrypt(key)" e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn WeakCrypt.new [...]
  (var self (setmetatable {} WeakCrypt))
  (WeakCrypt._jinit self ...)
  self)
(fn WeakCrypt.encrypt [self value]
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var crypted (self.abCrypt_pWeakCrypt:encrypt (self.tsUtil_pWeakCrypt:getByteArray value)))
      (do
        (values "__jreturn" (DatabaseEncoder.encode crypted))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE "Encrypt Failed" self "encrypt" e)
          (set jf_ret_19 true) (set jf_val_19 (. (StringUtil.getInstance) "EMPTY_STRING"))))))
  (if jf_ret_19 jf_val_19
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn WeakCrypt.decrypt [self value]
  (var jf_ret_21 false)
  (var jf_val_21 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var decrypted (self.abCrypt_pWeakCrypt:decrypt (DatabaseEncoder.decode value)))
      (do
        (values "__jreturn" ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) decrypted))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE "decrypt Failed" self "decrypt" e)
          (set jf_ret_21 true) (set jf_val_21 (. (StringUtil.getInstance) "EMPTY_STRING"))))))
  (if jf_ret_21 jf_val_21
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(set WeakCrypt.keys ["qwres6qewrupoi1132790jfahleavi89398" "143uk32lngf8675gt1tv9214uvt924ut9u9" "12kvjlvlkv11445v12951v512v9m51295v1" "gampipoiupg4g43y5u238tu2485u20u0932" "a93u5uu02s2d2g3259u4395u409u093u9vu" "nlkxzj90je3mln9l8l89qjf0j3v50j23r9j" "2lk5fn5j23nr8f0233vq35n23jn58vhy843" "9q24334m598t092tkn2iv0982456n425j9g" "5m9uvmt9436243m5v34g09d43i52ki35g99" "n123lr1iubiu2br32lv32rbu23b32ub2rlb" "va0u0iovji2ojpvj2oij22poiu4ov2uv28v" "bkk80gn2v9uc902340ut209pcup0u09utc9" "mn32m32neee23c42fn32nf3mf2n3fn2m3fm" "zcxpozo3423voizupovsijevnv3n33o33n3" "v0345324thv93h03893893vh893v8h3vhzz" "v8na898v8wyef9ty39yv98yaw39yeeyf8ye" "45zd36d34jg09434hfshp8uj9sy8s7cyr78" "b098yy0908vdvh983b2lb327980a76s5e5e" "v90y9v9p8y3r98pagsdgsagyr6y3985yhfh" "vblkzhhzp8yvzi8u4t9856456zy3rv8a388" "da7696023rgf28dssfa98asd879hg32hewe" "afo7d6ffkjb3jr3i34gb24ytuvu3jr3uryf" "4gijvqo8vq984hv984hj5j3511h832hf833"])
(set WeakCrypt.KEYMAX (or WeakCrypt.keys.n (length WeakCrypt.keys)))
WeakCrypt

