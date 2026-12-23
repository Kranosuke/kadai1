# kadai1
課題１で利用。
# cdlistコマンド

![test](https://github.com/Kranosuke/kadai1/actions/workflows/test.yml/badge.svg)

好きな曲の一覧を、音楽CDに収まるように分けるコマンドです。曲順は変えません。

## インストール

```bash
git clone https://github.com/Kranosuke/kadai1.git
cd kadai1
```

## 使い方

標準入力に、1行1曲で`曲名,分:秒`を入力します。空行は無視します。

```bash
$ printf 'Song A,4:32\nSong B,3:58\n' | ./cdlist
== Disc 1 ==
01. Song A (4:32)
02. Song B (3:58)
Total: 8:30 / 80:00
```

ファイルから読み込み、結果を保存することもできます。

```bash
$ ./cdlist < songs.txt > playlist.txt
```

1枚の長さは80分です。80分を超えるとみなした時,  その曲は次のディスクに送られる。`-m`で分単位で変更できます。

```bash
$ ./cdlist -m 74 < songs.txt
```

- 1枚に99曲を超える場合も、次のディスクに分けます。
- 曲間の無音時間は計算に含めません。
- 入力に誤りがある場合や、1曲が1枚より長い場合は、エラーを表示して終了します。

## 必要なソフトウェア

- Python
  - テスト対象バージョン: 3.10〜3.14

## テスト環境

- Ubuntu 24.04 LTS

## ライセンス

- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- © 2026 Kranosuke
