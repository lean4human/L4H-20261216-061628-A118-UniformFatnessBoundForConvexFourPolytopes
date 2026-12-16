# Is the fatness of convex four-polytopes bounded?

## Original statement

Is there a constant $c$ such that every convex four-polytope satisfies $f_1+f_2\le c(f_0+f_3)$, where $f_i$ counts its faces of dimension $i$?

## Source or original work

David Eppstein, Greg Kuperberg and Günter M. Ziegler introduce this ratio and ask the question in the abstract of their 2002 paper. Open Problem Garden records the same question in 2007.

## Definitions and assumptions

Take the convex hull of any finite set spanning real affine four-space. Count all distinct proper nonempty faces. The bound is independent of the set.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Fat 4-polytopes

https://web.archive.org/web/20250424005944id_/http://www.openproblemgarden.org/op/fat_4_polytopes

File SHA-256: 1505c51e3d76a46a6631a611b3808d17fbc125941d4d5fc174618056640553f2

Open Problem Garden, node 316, Question, uniform bound

The fatness of a 4-polytope $ P $ is defined to be $ (f_1 + f_2)/(f_0 + f_3) $ where $ f_i $ is the number of faces of $ P $ of dimension $ i $. Does there exist a fixed constant $ c $ so that every convex 4-polytope has fatness at most $ c $?
