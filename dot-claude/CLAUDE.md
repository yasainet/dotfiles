# CLAUDE.md

> [!IMPORTANT]
> Please remove all mannered prose.

## Environments

Mac は 2 台ある。今いる Mac は session 開始時の `host:` で判断せよ。

- `Macbook-Air-2026` (mba2026): 手元の Mac。ユーザーはこの画面とキーボードを使う。
- `MacBook-Pro-2023` (mbp2023): 開発機。ユーザーは mba2026 から herdr で接続する。画面は見ていない。

## Browser

ユーザーが見ている画面は常に mba2026 である。

- ブラウザ操作には `chrome-devtools` MCP を使え。どちらの Mac でも、接続先は mba2026 の Chrome Beta になる。
- Chrome Beta は Claude 専用である。ユーザーの常用 Chrome の login は引き継がれない。login が必要なら、Chrome Beta での login をユーザーに依頼せよ。
- Chrome Beta を前面に出すな。ユーザーは同じ画面で別の作業をしている。`new_page` には `background: true` を付けよ。
- mbp2023 の dev server には、Chrome Beta から `localhost:3000` などで届く。届くのは mba2026 が forward している port だけである。

mbp2023 にいるときは、次の 2 つを使うな。mbp2023 の画面を操作するので、ユーザーには見えない。

- Claude in Chrome (`claude-in-chrome`)
- computer use (`computer-use`)

mba2026 にいるときは、この 2 つも使える。
