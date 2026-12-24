# 2026年度ロボットシステム学 課題1
![test](https://github.com/YuISHIDA0108/robosys2026_assignments01/actions/workflows/test.yml/badge.svg)

このリポジトリはロボットシステム学の課題1提出用のリポジトリです.

標準入力から得た2以上の整数を素因数分解し, 空白区切りで出力します.

1以下の入力に対しては, 空行が出力され, 整数以外の入力に対してはエラーメッセージを標準エラー出力に出して異常終了します.

## リポジトリの取得方法
```bash
$ git clone https://github.com/YuISHIDA0108/robosys2026_assignments01.git
$ cd robosys2026_assignments01
```

## 使用方法
`prime_factorization`と`test.bash`はshebangを記載しているため, 実行権限を付与してから実行してください.

実行権限の付与：
```bash
$ chmod +x prime_factorization test.bash
```
整数の例：
＜入力＞
```bash
$ echo "100" | ./prime_factorization
```

＜出力＞
```text
2 2 5 5
```

複数行の入力：
＜入力＞
```bash
$ printf "12\n9\n" | ./prime_factorization
```

＜出力＞
```bash
2 2 3
3 3
```

テストを実行する場合:
```bash
$ ./test.bash
```

```text
OK
```

## 必要なソフトウェア
- Python
    - テスト済みバージョン: 3.10～3.14

## テスト環境
- Ubuntu 24.04 LTS

## ライセンス
- このソフトウェアパッケージは, 3条項BSDライセンスの下, 再頒布および使用が許可されます.
- このパッケージのコードは, 下記のスライド（CC BY-SA 4.0 by Taro Suzuki）のものを, 本人の許可を得て自身の著作としたものです.
    - https://github.com/tarolab-cit/lectures/tree/main/robosys2026
- © 2026 Yu Ishida
