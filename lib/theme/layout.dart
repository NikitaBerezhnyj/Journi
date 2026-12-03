import 'dart:math';

/// The widest a column of content grows; past it the extra width is margin.
/// Also a comfortable writing measure (about 70 characters of body text).
const maxContentWidth = 600.0;

/// The side margin that centres a [maxContentWidth] column in [width].
double centeringGutter(double width) => max(0, (width - maxContentWidth) / 2);
