// Test: Make() on a data array with no objects must emit one BIT-EMPTY warning and no geometry,
// instead of recursing on a phantom element -1 (OpenSCAD reverses the range [ 0 : -1 ]).
// A small box is made afterwards so the STL/PNG pipeline has geometry to render.
include <../../../release/lib/boardgame_insert_toolkit_lib.4.scad>;

empty_data = [
    [ G_TOLERANCE, 0.15 ],
];
Make(empty_data);

data = [
    [ G_PRINT_TYPES, [ BOX ] ],
    [ OBJECT_BOX,
        [ NAME, "after empty" ],
        [ BOX_SIZE_XYZ, [30, 30, 10] ],
        [ BOX_NO_LID_B, true ],
        [ BOX_FEATURE,
            [ FTR_COMPARTMENT_SIZE_XYZ, [26, 26, 8] ],
        ],
    ],
];
Make(data);
