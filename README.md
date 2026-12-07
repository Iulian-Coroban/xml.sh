# xml.sh

A set of Bash scripts for inspecting and editing XML files from the command line, without any external XML tooling — everything is done with Bash string/regex builtins and `sed`. It was built as a team project; each script was written by a different member (see "Authors" below).

`xml.sh` is the entry point and dispatches to the other scripts, which can also be run standalone.

## Usage

```bash
./xml.sh <file.xml> [-validate] [-list] [-get <tag>] [-set <path> <value>] [-insert <path> <element>] [-prettify]
```

Several options can be combined in the same call (they run left to right). `xml.sh` first runs `validate.sh` on the file; if the XML is invalid, it prints `XML Invalid` and exits without running any of the requested options.

### `-validate`

Checks that every opening tag has a matching closing tag (using a stack) and that attributes are well-formed. The `<?xml ... ?>` declaration, `<!-- ... -->` comments, self-closing tags (`<tag/>`) and attributes quoted with either `"` or `'` are all accepted.

```bash
./xml.sh data.xml -validate
# XML Valid
```

### `-list`

Prints every element's full path and, for leaf elements, their value.

```bash
./xml.sh data.xml -list
# /root
# /root/item
# /root/item/name = "Mar"
# /root/item/price = "10"
```

### `-get <tag>`

Prints the text content of every element with the given tag name (reads the output of `-prettify`).

```bash
./xml.sh data.xml -get name
# Mar
```

### `-set <path> <value>`

Replaces the value of the element at `path` (slash-separated tag names, e.g. `root/item[2]/name` to target the 2nd `item`) and rewrites the file in place.

```bash
./xml.sh data.xml -set root/item/name Para
# Valoarea a fost schimbata la calea: root/item/name
```

### `-insert <path> <element>`

Prints the file with `<element>` inserted as a new child right after the opening tag at `path` (prints to stdout, does not modify the file).

```bash
./xml.sh data.xml -insert root/item "<extra>x</extra>"
```

### `-prettify`

Prints the file with one tag per line and 2-space indentation per depth level.

```bash
./xml.sh data.xml -prettify
```

## Tests

`tests/` has a few sample XML files used to check how the scripts behave: `simplu.xml` (plain nested tags), `cu_declaratie.xml` (starts with `<?xml version="1.0"?>`), `cu_comentarii.xml` (`<!-- ... -->` comments), `cu_atribute.xml` (attributes, including single-quoted ones) and `invalid.xml` (mismatched tags). Run any command against them to see the behavior, e.g.:

```bash
./xml.sh tests/simplu.xml -validate
./xml.sh tests/cu_atribute.xml -list
./xml.sh tests/invalid.xml -validate   # XML Invalid
```

## Authors

| Script | Author |
|---|---|
| `xml.sh`, `validate.sh`, `set.sh` | Coroban Silviu-Iulian ([Iulian-Coroban](https://github.com/Iulian-Coroban)) |
| `list.sh`, `get.sh` | Mircea-Ducu Alexandru |
| `insert.sh`, `prettify.sh` | Tanase Alex-Costin |

(from `git log`)
