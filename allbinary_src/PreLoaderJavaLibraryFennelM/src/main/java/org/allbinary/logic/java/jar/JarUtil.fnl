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
(var URL (java_lazy "java.net.URL"))
(var URLConnection (java_lazy "java.net.URLConnection"))
(var JarEntry (java_lazy "java.util.jar.JarEntry"))
(var JarInputStream (java_lazy "java.util.jar.JarInputStream"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set JarUtil.__index JarUtil)
(set JarUtil.className "JarUtil")
(set JarUtil.javaClassName "org.allbinary.logic.java.jar.JarUtil")
(fn JarUtil._init_fields [self]
  (if (= self.jarURL nil)
    (do
      (set self.jarURL nil))))
(fn JarUtil._jinit [self jarURL]
  (JarUtil._init_fields self)
  (set self.jarURL jarURL)
  self)
(fn JarUtil.new [...]
  (var self (setmetatable {} JarUtil))
  (JarUtil._jinit self ...)
  self)
(fn JarUtil.show [self]
  (var cache (java_typed_array "B" (java_new_array 0 1024)))
  (var (try_ok try_error try_value) (pcall (fn []
      (var conn (self.jarURL:openConnection))
      (var jis (JarInputStream.new (conn:getInputStream)))
      (var jf_brk_16 false)
      (while (and (not jf_brk_16) true)
        (var entry (jis:getNextJarEntry))
        (if (not (rawequal entry nil))
          (do
            (if (not (pick-values 1 (entry:isDirectory)))
              (do
                (var offset 0)
                (var i 0)
                (while (not (rawequal (pick-values 1 ((fn []
      (set i (jis:read cache offset (- (or cache.n (length cache)) offset)))
      i))) (- 1)))
                  (set offset (+ offset i))
                  (if (>= offset (or cache.n (length cache)))
                    (do
                      (var newcache (java_typed_array "B" (java_new_array 0 (+ (or cache.n (length cache)) 1024))))
                      (table.move cache (+ 0 1) (+ 0 (or cache.n (length cache))) (+ 0 1) newcache)
                      (set cache newcache))))
                (var tmp (java_typed_array "B" (java_new_array 0 offset)))
                (table.move cache (+ 0 1) (+ 0 offset) (+ 0 1) tmp)
                (print (entry:getName)))))
          (do
            (set jf_brk_16 true)))))))
  (if (not try_ok)
    (do
      (var ex try_error)
      (if (not= (type ex) "table")
        (do
          (set ex ((. (require "java.lang.RuntimeException") "new") (tostring ex)))))
      (print ex)
      (print (debug.traceback (tostring ex))))))
(fn JarUtil.main [args]
  (: (JarUtil.new (URL.new "file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar")) "show")
  (values))
JarUtil

