#operator alias are important for unicode :
The following shall be mapped early to minus early in parsing:
```
0x2010  8208    HYPHEN  ‐
0x2011  8209    NON-BREAKING HYPHEN ‑
0x2012  8210    FIGURE DASH ‒
0x2013  8211    EN DASH –
0x2014  8212    EM DASH —
0x2015  8213    HORIZONTAL BAR  ―
```
etc

range

# alias

```
alias u32=(unsigned int)
alias i32u=u32
```
