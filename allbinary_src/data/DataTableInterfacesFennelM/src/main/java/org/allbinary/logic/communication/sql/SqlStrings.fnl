;; Generated Code Do Not Modify
;; package org.allbinary.logic.communication.sql
(var SqlStrings {})
(tset package.loaded "org.allbinary.logic.communication.sql.SqlStrings" SqlStrings)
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
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set SqlStrings.__index SqlStrings)
(set SqlStrings.className "SqlStrings")
(set SqlStrings.javaClassName "org.allbinary.logic.communication.sql.SqlStrings")
(fn SqlStrings._init_fields [self]
  (set self.CREATE_DATABASE "CREATE DATABASE ")
  (set self.DROP_TABLE "DROP TABLE ")
  (set self.CREATE_TABLE "CREATE TABLE ")
  (set self.START " (")
  (set self.SELECT "SELECT ")
  (set self.FROM " FROM ")
  (set self.SELECT_ALL "SELECT *")
  (set self.WHERE " WHERE ")
  (set self.AND " AND ")
  (set self.UPDATE "UPDATE ")
  (set self.SET " SET ")
  (set self.SELECT_ALL_FROM (.. ((. (require "allbinary_java") "to_string") self.SELECT_ALL) ((. (require "allbinary_java") "to_string") self.FROM)))
  (set self.DELETE "DELETE")
  (set self.LIKE_QUOTE " LIKE \"")
  (set self.INSERT_INTO "INSERT INTO ")
  (set self.VALUES " VALUES ('")
  (set self.ORDER_BY "ORDER BY")
  (set self.COUNT "COUNT(")
  (set self.ASC "ASC")
  (set self.DESC "DESC")
  (set self.PRIMARY_KEY "PRIMARY KEY(")
  (set self.END ") )")
  (set self.EQUAL_QUOTE " = \"")
  (set self.CLOSE_QUOTE (. (CommonSeps.getInstance) "QUOTE"))
  (set self.EQUAL_QUOTE_NO_SPACE "=\"")
  (set self.ESCAPE "\\")
  (set self.DOUBLE_ESCAPE "\\\\")
  (set self.MORE_THAN_QUOTE " > \"")
  (set self.LESS_THAN_QUOTE " < \"")
  (set self.SINGLE_QUOTE_COMMA_SEP "','")
  (set self.ID "ID")
  (set self.SQL_STATEMENT_LABEL "SQL Statement: ")
  (set self.COLUMN_VALUE "\nColumn Value: ")
  (set self.CREATE_RETURN " Created Successfully")
  (set self.FIELD_VALUE "\nField Value: "))
(fn SqlStrings._jinit [self]
  (SqlStrings._init_fields self)
  self)
(fn SqlStrings.new []
  (SqlStrings._jinit (setmetatable {} SqlStrings)))
(fn SqlStrings.getInstance []
  SqlStrings.instance_f)
(set SqlStrings.instance_f (SqlStrings.new))
SqlStrings

