#!/bin/bash
# SPDX-FileCopyrightText: 2026 Yu Ishida
# SPDX-License-Identifier: BSD-3-Clause

ng () {
        echo ${1}行目のテスト失敗
        res=1
}

res=0

out=$(echo "100" | ./prime_factorization)
[ "$?" = 0 ]                            || ng "$LINENO"
[ "${out}" = "2 2 5 5" ]                || ng "$LINENO"

out=$(echo "17" | ./prime_factorization)
[ "$?" = 0 ]                            || ng "$LINENO"
[ "${out}" = "17" ]                     || ng "$LINENO"

out=$(echo "1" | ./prime_factorization)
[ "$?" = 0 ]                            || ng "$LINENO"
[ "${out}" = "" ]                       || ng "$LINENO"

out=$(printf "12\n\n9\n" | ./prime_factorization)
[ "$?" = 0 ]                            || ng "$LINENO"
[ "${out}" = "$(printf "2 2 3\n3 3")" ] || ng "$LINENO"

out=$(echo "abc" | ./prime_factorization 2> /dev/null)
[ "$?" != 0 ]                           || ng "$LINENO"
[ "${out}" = "" ]                       || ng "$LINENO"

[ "${res}" = 0 ] && echo OK
exit $res
