# Why 40 occupied cells cannot realize sums 53 through 127 at order five

This argument allows signed entries and uses no computer enumeration. A [separate finite check](obstruction53.md) gives an independent verification of the projection argument.

## Equality forces two disjoint types of lines

All 75 lines are occupied. Suppose the support is 40. If *u* lines have one occupied cell, then 120 ≥ *u* + 2(75 − *u*), so *u* ≥ 30. Each singleton uses a different cell, since two singleton lines through the same cell would have equal sums. Select 30 singleton lines and call their cells visible. Their labels are distinct and at least 53. Call the other ten occupied cells hidden.

Discard the 30 selected singleton lines and all lines meeting hidden cells. At least 15 lines remain, each containing at least two visible cells. An additional singleton line would either meet a hidden cell or duplicate a selected sum. In 15 remaining lines, select two visible entries apiece. None can be used three times because its singleton line is already discarded. Thus the 15 line sums total at least twice the sum of 53 through 67, which is 1,800. The 15 largest targets, 113 through 127, also total 1,800.

Equality forces all 15 lines to have exactly two cells, using the labels 53 through 67 twice each. There cannot be a sixteenth remaining line, since twice the sum of 53 through 68 is 1,936, exceeding the sum of 112 through 127, which is 1,912. Hence the 30 lines through the ten hidden cells are all different.

Call the 15 cells labeled 53 through 67 *L*, and call the other 15 visible cells *B*. The three lines through each *L* have already been accounted for. Every line through a hidden cell has sum between 68 and 112. If one such line were a singleton, its hidden cell would have value at least 68. Neither of its other lines could contain a *B* cell, since 68 + 68 > 112. Those lines would then also be singletons with the same sum. Thus all 30 lines through hidden cells contain at least one *B*. Exactly 30 incidences of *B* remain after their singleton lines, so each such line contains exactly one *B*.

Every line therefore has one of the following forms.

| Type | Occupied cells |
|---|---|
| Low | One *L*, or two *L* |
| High | One *B*, possibly with one hidden cell |

Each *L* occurs on one singleton and two double lines. Each hidden cell occurs on three double lines.

## Three projections

Use the three copies of the coordinate set {0,1,2,3,4} as vertices in three parts *X*, *Y* and *Z*. A pair of coordinates represents the line with those two coordinates fixed. Color each pair low or high according to its line. Each cell is a triangle of three pairs. All occupied triangles are monochromatic.

Each of the three projections has exactly 15 high pairs. They are the distinct projections of the 15 cells *B*. Its other ten pairs are low. At each coordinate vertex the number *p* of incident low pairs going to one other part equals the number going to the other part. Indeed the two numbers of incident high pairs both count the *B* cells with that coordinate fixed.

- If *p* = 1, only one possible position remains for an *L* in this slice. It is a singleton on both lines in the slice, which is impossible.
- If *p* = 4, the slice contains exactly one *B*. At least one of its two lines in the slice also contains a hidden cell. The two lines through that hidden cell in the slice must each meet a *B*. This requires two distinct *B* cells because those lines intersect only at the hidden cell.

The five degrees in one part sum to ten and belong to {0,2,3,5}. After sorting, the only possibilities are

| Type | Degrees |
|---|---|
| A | 2,2,2,2,2 |
| C | 0,2,2,3,3 |
| D | 0,0,2,3,5 |
| G | 0,0,0,5,5 |

A vertex of degree five forces both other parts to have no zero degree, so both are type A. Three parts of type A would have just 35 monochromatic triangles. At each vertex, 2·3 + 3·2 = 12 choices of the other coordinates give two incident pairs with different colors. Each mixed triangle is counted at two vertices. Hence 15·12/2 = 90 of the 125 triangles are mixed, leaving fewer than 40 monochromatic ones.

## Shape of a low slice

In a slice with one coordinate fixed, write *l* for the number of *L* cells. The low cells use *p* rows and *p* columns. In each direction in the slice there are

> *d* = *l* − *p* double lines and *t* = 2*p* − *l* singleton lines.

A low cell belongs to exactly one singleton line. Thus the 2*t* in-plane singletons use distinct marks, giving 3*l* ≥ 4*p*. The other *l* − 2*t* = 3*l* − 4*p* marks are singletons perpendicular to the slice. Call these its centers.

If part *X* has type A, all five slices have *p* = 2 and hence exactly three marks each. The three corners form an L shape. The mark at the bend is the unique center. In each slice the only double line with *x* and *y* fixed contains that center. Now fix *y*. The number of centers in the *X* slices at this *y* counts the singleton lines varying *x*, namely *t* in the *Y* slice. It also counts the double lines varying *z*, namely *d* there. Thus *t* = *d*, and 2*l* = 3*p*. Every *Y* degree must be even. Since the only even degrees available are 0 and 2, their total of ten forces type A. The same holds for *Z*, contradicting the impossibility of three type A parts.

It follows that all three parts have type C. Each has one unused coordinate, two small slices with *p* = 2 and two large slices with *p* = 3. Their minimum mark counts are 0, 3, 3, 4, 4. Exactly one slice in each part gets an extra mark.

Suppose a small slice gets this extra mark. Rename its part *X*. Its four cells fill a square, all centers. The two *Y* coordinates of this square must each have *t* ≥ 2 and therefore be four-mark large slices. Both large *Y* slices are now at their minimum, so a small *Y* slice must also get the extra mark. The same reasoning holds for *Z*. The four centers use all singleton lines varying *x* at the large *Y* and *Z* coordinates. The fifth center, in the three-mark small *X* slice, must have as its other coordinates the three-mark small slices of *Y* and *Z*. Repeating this reasoning with *Y* in place of *X* makes this same cell a center in two directions, which is impossible.

## The two large slices

Each part therefore has exactly two three-mark small slices, one four-mark large slice called the cross, and one five-mark large slice called the path. Write *C_X* and *E_X* for the cross and path coordinates in part *X*, with analogous notation in *Y* and *Z*.

In a cross, the one double row and one double column cannot intersect at a mark. Such an intersection would leave a fourth mark alone on both of its lines. The four marks lie on the two arms, leaving the intersection empty. There are no centers.

In a path, view each mark as an edge between its row and column. The degrees on both sides are 2, 2, 1. There is no isolated edge, so the graph is a path with five edges. Indeed the only possible disconnected alternative is a four-cycle and an isolated edge. The three internal edges are the centers. The middle double row contains two centers, the other double row contains one, and the singleton row contains none. The same statement holds for columns.

Fix *y*. In each *X* slice count its centers at *y* and subtract one if the line with *x* and *y* fixed is double. The sum over *x* is *t* − *d* in the *Y* slice. Each small *X* slice contributes zero. The cross contributes −1 just at its double row, and the path contributes +1 just at its middle double row. Since *t* − *d* equals +1 at *C_Y*, −1 at *E_Y* and zero elsewhere, those two rows are determined. Applying this calculation in all directions gives the following descriptions.

- The *X* cross has its empty intersection at (*E_Y*, *E_Z*). Every cross mark has exactly one other coordinate of path type.
- In the *X* path, the middle double row and column have coordinates *C_Y* and *C_Z*. Write *D_Y* and *D_Z* for the other double row and column, and *S_Y* and *S_Z* for the singleton row and column, here relative to this particular path. The five marks in (*y*, *z*) order are

> (*C_Y*, *C_Z*), (*C_Y*, *D_Z*), (*D_Y*, *C_Z*), (*D_Y*, *S_Z*), (*S_Y*, *D_Z*).

Both *D* coordinates are small. For example *D_Z* cannot be *E_Z*, since (*E_X*, *C_Y*, *E_Z*) is the missing intersection of the *Y* cross. Write *D_Z(X)* for this small coordinate in the *X* path and *D_Z(Y)* for the corresponding one in the *Y* path.

## Counting the marks in three small slices

Join two parts, such as *X* and *Y*, if their two path coordinates *E_X*, *E_Y* form a low pair. Let *g* be the number of joined pairs of parts. Exactly nine marks contain a cross coordinate, three in each path slice. There are six more marks in the three path slices when counted with multiplicity. Each joined pair accounts for one mark counted twice. The list above shows that any such mark lies in a small slice of the third part, so there is no triple coincidence. Consequently exactly *g* of the 15 marks have three small coordinates.

Consider the two parts *X* and *Y*.

- If they are joined, the pair (*E_X*, *E_Y*) occurs at the common small coordinate *D_Z(X)* = *D_Z(Y)*. The same small *Z* slice also contains (*E_X*, *C_Y*) and (*C_X*, *E_Y*). Its three marks are now fixed, leaving no mark with three small coordinates there.
- If they are not joined, the small *Z* slice at *D_Z(X)* contains (*E_X*, *C_Y*) and (*E_X*, *S_Y*) from the *X* path. Here *S_Y* is small, as *E_Y* does not occur in that path. The first mark is alone on the line varying *x*, by the shape of the *Y* cross. Hence the third mark must have *y* = *S_Y* and *x* different from *E_X*. This *x* is small, since a mark with *x* = *C_X* would require another coordinate of path type. Thus the slice contributes one mark with three small coordinates. Exchanging *X* and *Y* gives the same conclusion at *D_Z(Y)*. These two slices are distinct, since the first already has its three marks and cannot contain (*C_X*, *E_Y*).

If any pair is unjoined then *g* ≥ 2 because its two different small slices contribute at least two such marks. If all three pairs were joined, one small slice in each part would contain no mark with three small coordinates. Only one position would be left for the required three marks. Therefore *g* = 2.

Relabel so that *X* and *Z* are the unjoined pair. In both *X* and *Z*, one small slice has been filled by the joined pair on the other axes. Denote the other small coordinates by *O_X* and *O_Z*. The two marks with three small coordinates are at *O_X*, *O_Z* and the two different small coordinates of *Y*. These exhaust the two low pairs from *O_X* to *Y*. In particular (*O_X*, *C_Y*) and (*O_X*, *E_Y*) are both high pairs.

In *Z*, let *D_Z* denote the common small coordinate of the joined pair *X*, *Y*. The three low neighbors of *E_Y* in *Z* are *C_Z*, *D_Z*, *E_Z*, by the path list and the fact that *Y* and *Z* are joined. The three low neighbors of *C_Y* are the same. Indeed the *X* path supplies *C_Z* and *D_Z*, and the *Z* path supplies *E_Z*.

Each of the two high pairs from *O_X* just identified needs a *B* cell. Neither can use *C_Z*, *D_Z* or *E_Z*, and neither can use *O_Z* since (*O_X*, *O_Z*) is low. Both would therefore have to use the coordinate of *Z* having low degree zero. This would put two *B* cells on the line varying *y* at the same fixed *x* and *z*, the desired contradiction.
