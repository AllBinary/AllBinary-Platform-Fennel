;; Generated Code Do Not Modify
;; package org.allbinary.logic.control.crypt.file
(var CryptFileReader {})
(tset package.loaded "org.allbinary.logic.control.crypt.file.CryptFileReader" CryptFileReader)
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
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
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
(set CryptFileReader.__index CryptFileReader)
(set CryptFileReader.className "CryptFileReader")
(set CryptFileReader.javaClassName "org.allbinary.logic.control.crypt.file.CryptFileReader")
(fn CryptFileReader._jinit [self decryptedExtension encryptedExtension]
  self)
(fn CryptFileReader.new [...]
  (var self (setmetatable {} CryptFileReader))
  (CryptFileReader._jinit self ...)
  self)
(fn CryptFileReader.get [self fileAbPath]
  nil)
(fn CryptFileReader.getInputStream [self fileAbPath]
  nil)
CryptFileReader

