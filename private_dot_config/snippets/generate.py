"""Generate snippets files form components."""

import json

DICT_COMPONENTS = {
    "markdown": [
        "badgegen",
        "docs",
        "icon",
        "mermaid-architecture",
        "mermaid-flowchart",
        "mermaid-sequence",
        "mermaid-swimlane",
        "mermaid-treeview",
        "shields",
        "tree",
    ]
}


def main():
    for target, names in DICT_COMPONENTS.items():
        dict_out = dict()
        for name in names:
            with open(f"components/{name}.json", "r", encoding="utf-8") as fin:
                try:
                    dict_tmp = json.load(fin)
                except json.decoder.JSONDecodeError as e:
                    print("ERROR: ", name)
                    print(e.msg)
                    raise
                except UnicodeDecodeError as e:
                    print("ERROR: ", name)
                    print(e.reason)
                    raise
                dict_out.update(dict_tmp)
        with open(f"{target}.json", "w", encoding="utf-8") as fout:
            json.dump(dict_out, fout, indent=2, ensure_ascii=False)


if __name__ == "__main__":
    main()
