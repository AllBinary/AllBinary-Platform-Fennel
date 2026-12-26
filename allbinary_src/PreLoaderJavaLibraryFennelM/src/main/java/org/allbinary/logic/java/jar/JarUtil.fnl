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
;; package org.allbinary.logic.java.jar
(var JarUtil {})
(tset package.loaded "org.allbinary.logic.java.jar.JarUtil" JarUtil)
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
(var IOException (java_lazy "java.io.IOException"))
(var URL (java_lazy "java.net.URL"))
(var URLConnection (java_lazy "java.net.URLConnection"))
(var JarEntry (java_lazy "java.util.jar.JarEntry"))
(var JarInputStream (java_lazy "java.util.jar.JarInputStream"))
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
(set JarUtil.__index JarUtil)
(set JarUtil.className "JarUtil")
(set JarUtil.javaClassName "org.allbinary.logic.java.jar.JarUtil")
(fn JarUtil._init_fields [self]
  (if (= self.jarURL_pJarUtil nil)
    (do
      (set self.jarURL_pJarUtil nil))))
(fn JarUtil._jinit [self jarURL]
  (JarUtil._init_fields self)
  (set self.jarURL_pJarUtil jarURL)
  self)
(fn JarUtil.new [...]
  (var self (setmetatable {} JarUtil))
  (JarUtil._jinit self ...)
  self)
(fn JarUtil.show [self]
  (var cache (java_typed_array "B" (java_new_array 0 1024)))
  (var (try_ok try_error try_value) (pcall (fn []
      (var conn (self.jarURL_pJarUtil:openConnection))
      (var jis (JarInputStream.new (conn:getInputStream)))
      (var jf_brk_24 false)
      (while (and (not jf_brk_24) true)
        (var entry (jis:getNextJarEntry))
        (if (not (rawequal entry nil))
          (do
            (if (not (pick-values 1 (entry:isDirectory)))
              (do
                (var offset 0)
                (var i 0)
                (while (not (rawequal (pick-values 1 ((fn []
      (var java_v (jis:read cache offset (- (band (+ (- (or cache.n (length cache)) offset) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (set i java_v)
      java_v))) (- 1)))
                  (set offset (- (band (+ (+ offset i) 0x80000000) 0xFFFFFFFF) 0x80000000))
                  (if (>= offset (or cache.n (length cache)))
                    (do
                      (var newcache (java_typed_array "B" (java_new_array 0 (- (band (+ (+ (or cache.n (length cache)) 1024) 0x80000000) 0xFFFFFFFF) 0x80000000))))
                      (table.move cache (+ 0 1) (+ 0 (or cache.n (length cache))) (+ 0 1) newcache)
                      (set cache newcache))))
                (var tmp (java_typed_array "B" (java_new_array 0 offset)))
                (table.move cache (+ 0 1) (+ 0 offset) (+ 0 1) tmp)
                (print (entry:getName)))))
          (do
            (set jf_brk_24 true)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "IOException")
        (do
          (set try_ok true)
          (var ex try_error)
          (print ex)
          (print (debug.traceback (tostring ex)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn JarUtil.main [args]
  (: (JarUtil.new (URL.new "file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar")) "show")
  (values))
JarUtil

