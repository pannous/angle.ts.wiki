Keywords are just predefined [[functors]] or [[operators]] which cannot be redefined, but whose behavior can be refined:
[keywords](https://github.com/pannous/angle/blob/master/core/english_tokens.py)

Otherwise they go through the exact same parsing and [[precedence]] mechanisms as custom operators and functions.

(Only exception: the 'if' keyword is not implemented as if(condition:block then:block else:block?) functor for efficiency reasons and to allow syntactic sugar such as `if 1:exit`.