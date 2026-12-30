# Haya facts

The world facts for the Haya app: who leads, who won and what happened, for answers without internet.

A [daily job](.github/workflows/daily.yml) collects what changed, builds a small file with the changes, checks it and
puts it into the [release](../../releases/tag/facts). Phones load only the files they miss. They send nothing but the
request for a file, and they accept only files with the right signature.

| File | Content |
|---|---|
| `index.facts` | The list of the files there are |
| `pack-*.facts` | All facts of a day |
| `change-*.facts` | What changed since the day before |
| `state` | What the job remembers for the next day |
| `seed.id` | Which start file the state grew from |

## Sources and licence

The facts and events are short extracts from articles of the [English Wikipedia](https://en.wikipedia.org), shortened
for the app. The authors are listed in the history of each article. The extracts are available under the
[Creative Commons Attribution-ShareAlike 4.0 licence](https://creativecommons.org/licenses/by-sa/4.0/).
This project is not connected with the Wikimedia Foundation.

The headlines of the last ten days come from the [GDELT Project](https://www.gdeltproject.org), which publishes them for
any use. The name of the paper stands behind each headline.
