The exposed string type is near identical to the internal string type:
Both are a lightweight classes pointing to utf8 arrays, together with some meta information such as length.

They can be queried for their length in bytes chars graphemes and codepoints:
```
text="你好👋"
print size of text in bytes
print length of text in chars
```
size defaults to byte length, length

One can iterate over a strings bytes chars graphemes and codepoint as such:
```
text="你好👋"
print text
print bytes in text
print chars in text
print graphemes in text
print codepoints in text
```
The print function off cause is only an example.
Note that for extremely long texts, getting the different representations can become computationally expensive, but it is done only once internally.