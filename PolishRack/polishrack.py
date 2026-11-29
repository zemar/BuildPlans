"""Five steps with five bottle recesses per step. Dimensions in millimeters.
Smooth rack with flush, square side edges; open sides and underside, no bottom panel or doors.
Pink rack and raised black lettering share one PolishRack component for Save as Mesh.
Creates a new Fusion document and appends to the sidecar .log.
"""

from pathlib import Path
import logging
import math
import traceback

import adsk.core
import adsk.fusion


# Bottles and layout, in millimeters. Edit and rerun for a new revision.
BOTTLE_WIDTH = 32.0
BOTTLE_HEIGHT = 85.0                # Reference only; bottles stand proud
ROWS = 5                            # One tier (step) per row
COLUMNS = 5
STEP_RISE = 40.0                    # Each step above the one in front of it
HOLE_WIDTH = 34.0
HOLE_CORNER_RADIUS = HOLE_WIDTH / 2  # Plan view: half the width = round hole;
                                     # smaller = rounded square (square bottles)
FRONT_LEDGE_RADIUS = 5.0            # Round over the top-front edge of each step
HOLE_EDGE_RADIUS = 1.0              # Rounded upper rim of every hole
HOLE_GAP = 3.0                      # Between neighbouring holes in a row
ROW_MARGIN = 4.0                    # In front of and behind each hole
END_MARGIN = 3.0                    # Left/right of the end holes
HOLE_DEPTH = 20.0                   # Below the top of each step
BASE_FLOOR = 2.0                    # Left under the front row of holes
TIER_THICKNESS = HOLE_DEPTH + BASE_FLOOR  # Height of the front step
MIN_WALL = 2.0                      # Least material between a hole and a corner

# Flat front lettering area (no raised frame).
TEXT_PANEL_WIDTH = 106.0
TEXT_PANEL_MARGIN = 1.0

# Black lettering inlaid flush in the front face of the bottom tier.
TEXT = 'Naked Nails'
TEXT_FONT = 'Arial'
TEXT_HEIGHT = 12.0                  # Font height
TEXT_DEPTH = 0.8                    # Anchor depth behind the front face
TEXT_RAISE = 1.0                    # Lettering stands proud of the front, mm

SHELL_WALL = 3.0  # Riser/back thickness, mm

# Bambu Lab H2D: 300 x 320 mm is reachable by both nozzles (325 x 320 by one).
PLATE_WIDTH = 300.0
PLATE_DEPTH = 320.0
PLATE_HEIGHT = 325.0

ROW_PITCH = HOLE_WIDTH + 2 * ROW_MARGIN
COLUMN_PITCH = HOLE_WIDTH + HOLE_GAP
TOTAL_WIDTH = 2 * END_MARGIN + COLUMNS * HOLE_WIDTH + (COLUMNS - 1) * HOLE_GAP
TOTAL_DEPTH = ROWS * ROW_PITCH
TOTAL_HEIGHT = TIER_THICKNESS + (ROWS - 1) * STEP_RISE
OVERALL_WIDTH = TOTAL_WIDTH
OVERALL_DEPTH = TOTAL_DEPTH + TEXT_RAISE
TEXT_PANEL_X = ((TOTAL_WIDTH - TEXT_PANEL_WIDTH) / 2, (TOTAL_WIDTH + TEXT_PANEL_WIDTH) / 2)
TEXT_PANEL_Z = (TEXT_PANEL_MARGIN, TIER_THICKNESS - FRONT_LEDGE_RADIUS)
PINK = (247, 140, 185)
BLACK = (20, 20, 20)

NAME = 'PolishRack'
LOG_PATH = Path(__file__).resolve().with_suffix('.log')
LOGGER = logging.getLogger(NAME)
HEALTHY = adsk.fusion.FeatureHealthStates.HealthyFeatureHealthState
NEW_BODY = adsk.fusion.FeatureOperations.NewBodyFeatureOperation
JOIN = adsk.fusion.FeatureOperations.JoinFeatureOperation
CUT = adsk.fusion.FeatureOperations.CutFeatureOperation


def step_top(row):
    """Height of the top face of a step; row 0 is the front."""
    return TIER_THICKNESS + row * STEP_RISE


def validate():
    values = [BOTTLE_WIDTH, BOTTLE_HEIGHT, TIER_THICKNESS, HOLE_WIDTH,
              HOLE_CORNER_RADIUS, HOLE_EDGE_RADIUS, HOLE_GAP, ROW_MARGIN,
              END_MARGIN, HOLE_DEPTH, STEP_RISE]
    assert all(math.isfinite(v) and v > 0 for v in values), 'Dimensions must be positive'
    assert ROWS >= 1 and COLUMNS >= 1
    assert HOLE_WIDTH > BOTTLE_WIDTH, 'Holes must be wider than the bottles'
    assert HOLE_CORNER_RADIUS <= HOLE_WIDTH / 2 + 1e-9
    assert HOLE_EDGE_RADIUS < HOLE_DEPTH < TIER_THICKNESS + STEP_RISE
    assert 0 < BASE_FLOOR < TIER_THICKNESS - HOLE_EDGE_RADIUS
    assert 2 * HOLE_EDGE_RADIUS < min(HOLE_GAP, 2 * ROW_MARGIN, 2 * END_MARGIN,
                                      2 * HOLE_CORNER_RADIUS)
    assert ROW_MARGIN > HOLE_EDGE_RADIUS + MIN_WALL
    assert END_MARGIN - HOLE_EDGE_RADIUS >= MIN_WALL, 'Side wall too thin'
    assert TEXT and 0 < TEXT_DEPTH <= ROW_MARGIN - MIN_WALL, 'Text inlay too deep'
    assert 0 < SHELL_WALL < ROW_MARGIN
    assert TEXT_PANEL_X[0] >= MIN_WALL
    assert TEXT_HEIGHT <= TEXT_PANEL_Z[1] - TEXT_PANEL_Z[0]
    short, long = sorted((OVERALL_WIDTH, OVERALL_DEPTH))
    assert short <= min(PLATE_WIDTH, PLATE_DEPTH) and long <= max(PLATE_WIDTH, PLATE_DEPTH) \
        and TOTAL_HEIGHT <= PLATE_HEIGHT, 'Rack %s x %s x %s does not fit the build plate' % (
            OVERALL_WIDTH, OVERALL_DEPTH, TOTAL_HEIGHT)


def point(x, y, z=0.0):
    return adsk.core.Point3D.create(x / 10.0, y / 10.0, z / 10.0)


def distance(mm):
    return adsk.core.ValueInput.createByString('{} mm'.format(mm))


def check(feature, name):
    if not feature or feature.healthState != HEALTHY:
        raise RuntimeError('%s failed: %s' % (
            name, feature.errorOrWarningMessage if feature else 'no feature returned'))
    feature.name = name
    return feature


def all_profiles(sketch, expected, name):
    """Every profile of the sketch; expected=None accepts any number."""
    if expected is None:
        expected = max(sketch.profiles.count, 1)
    if sketch.profiles.count != expected:
        raise RuntimeError('%s: expected %d profiles, found %d' % (
            name, expected, sketch.profiles.count))
    profiles = adsk.core.ObjectCollection.create()
    for profile in sketch.profiles:
        profiles.add(profile)
    return profiles


def extrude(component, sketch, expected, length, operation, name, body=None):
    """Extrude every profile of the sketch, acting on one body only: the
    rack unless another body is given.

    Without participantBodies a cut or join also acts on any other visible
    body it touches, including bodies in other components.
    """
    extrudes = component.features.extrudeFeatures
    setup = extrudes.createInput(all_profiles(sketch, expected, name), operation)
    setup.setDistanceExtent(False, distance(length))
    if operation != NEW_BODY:
        setup.participantBodies = [body or component.bRepBodies.item(0)]
    feature = check(extrudes.add(setup), name)
    sketch.isVisible = False
    return feature


def xy_sketch(component, z, name):
    plane = component.xYConstructionPlane
    if z:
        setup = component.constructionPlanes.createInput()
        setup.setByOffset(plane, distance(z))
        plane = component.constructionPlanes.add(setup)
        plane.name = name + ' plane'
        plane.isLightBulbOn = False
    sketch = component.sketches.add(plane)
    sketch.name = name + ' sketch'
    return sketch


def draw_hole(sketch, cx, cy):
    """Round hole, or a rounded square when the corner radius is reduced."""
    half = HOLE_WIDTH / 2
    radius = HOLE_CORNER_RADIUS
    curves = sketch.sketchCurves
    if radius >= half - 1e-6:
        curves.sketchCircles.addByCenterRadius(point(cx, cy), half / 10.0)
        return
    inner = half - radius
    for sx, sy in ((1, 1), (-1, 1), (-1, -1), (1, -1)):
        # Counterclockwise quarter arc, then the straight side that follows it.
        if sx == sy:
            start = (cx + sx * half, cy + sy * inner)
            end = (cx + sx * inner, cy + sy * half)
            side_end = (cx - sx * inner, cy + sy * half)
        else:
            start = (cx + sx * inner, cy + sy * half)
            end = (cx + sx * half, cy + sy * inner)
            side_end = (cx + sx * half, cy - sy * inner)
        curves.sketchArcs.addByCenterStartSweep(
            point(cx + sx * inner, cy + sy * inner), point(*start), math.pi / 2)
        curves.sketchLines.addByTwoPoints(point(*end), point(*side_end))


def cut_holes(component, row):
    """Sink one row of holes into the top of its step."""
    top = step_top(row)
    bottom = max(top - HOLE_DEPTH, BASE_FLOOR) if row == 0 else top - HOLE_DEPTH
    name = 'Row %d holes' % (row + 1)
    sketch = xy_sketch(component, bottom, name)
    sketch.isComputeDeferred = True
    try:
        for column in range(COLUMNS):
            draw_hole(sketch, END_MARGIN + HOLE_WIDTH / 2 + column * COLUMN_PITCH,
                      (row + 0.5) * ROW_PITCH)
    finally:
        sketch.isComputeDeferred = False
    extrude(component, sketch, COLUMNS, top - bottom, CUT,
            '%s - %d x %.0f mm' % (name, COLUMNS, HOLE_WIDTH))


def round_front_ledges(component):
    """Round only the horizontal front/top edges; side edges stay flush."""
    edges = adsk.core.ObjectCollection.create()
    eps = 1e-5
    for edge in component.bRepBodies.item(0).edges:
        low, high = edge.boundingBox.minPoint, edge.boundingBox.maxPoint
        if abs(high.y-low.y) > eps or abs(high.z-low.z) > eps:
            continue
        if abs((high.x-low.x)*10-TOTAL_WIDTH) > 0.001:
            continue
        for row in range(ROWS):
            if abs(low.y*10-row*ROW_PITCH) < 0.001 and abs(low.z*10-step_top(row)) < 0.001:
                edges.add(edge)
    if edges.count != ROWS:
        raise RuntimeError('Expected %d front ledges; found %d' % (ROWS, edges.count))
    setup = component.features.filletFeatures.createInput()
    setup.edgeSetInputs.addConstantRadiusEdgeSet(edges, distance(FRONT_LEDGE_RADIUS), False)
    check(component.features.filletFeatures.add(setup), 'Front ledges - R%g mm' % FRONT_LEDGE_RADIUS)
    LOGGER.info('Rounded %d front ledges to R%g mm', ROWS, FRONT_LEDGE_RADIUS)


def round_hole_rims(component):
    """Fillet every edge lying in a step's top face, inside that step's outline."""
    edges = adsk.core.ObjectCollection.create()
    eps = 1e-4  # cm
    for edge in component.bRepBodies.item(0).edges:
        low, high = edge.boundingBox.minPoint, edge.boundingBox.maxPoint
        if abs(high.z - low.z) > eps or low.x < eps or high.x > TOTAL_WIDTH / 10 - eps:
            continue
        for row in range(ROWS):
            if (abs(low.z - step_top(row) / 10) < eps
                    and low.y > row * ROW_PITCH / 10 + eps
                    and high.y < (row + 1) * ROW_PITCH / 10 - eps):
                edges.add(edge)
    if edges.count < ROWS * COLUMNS:
        raise RuntimeError('Expected hole rim edges; found %d' % edges.count)
    setup = component.features.filletFeatures.createInput()
    setup.edgeSetInputs.addConstantRadiusEdgeSet(edges, distance(HOLE_EDGE_RADIUS), False)
    check(component.features.filletFeatures.add(setup),
          'Hole rims - R%.1f mm' % HOLE_EDGE_RADIUS)
    LOGGER.info('Rounded %d hole rim edges', edges.count)


def front_sketch(component, name):
    """Sketch on the front face (Y = 0). Also returns the signs that map
    sketch X, sketch Y and the sketch normal onto model +X, +Z and +Y."""
    sketch = component.sketches.add(component.xZConstructionPlane)
    sketch.name = name + ' sketch'
    origin = sketch.sketchToModelSpace(point(0, 0, 0))
    right = sketch.sketchToModelSpace(point(10, 0, 0)).x - origin.x
    up = sketch.sketchToModelSpace(point(0, 10, 0)).z - origin.z
    inward = sketch.sketchToModelSpace(point(0, 0, 10)).y - origin.y
    if min(abs(right), abs(up), abs(inward)) < 1 - 1e-8:
        raise RuntimeError('Unexpected front sketch orientation.')
    return sketch, right, up, inward


def side_sketch(component, x, name):
    """Sketch on a plane of constant X. Returns it with the sign of the
    sketch normal along +X."""
    base = component.yZConstructionPlane
    setup = component.constructionPlanes.createInput()
    setup.setByOffset(base, distance(x / base.geometry.normal.x))
    plane = component.constructionPlanes.add(setup)
    plane.name = name + ' plane'
    plane.isLightBulbOn = False
    sketch = component.sketches.add(plane)
    sketch.name = name + ' sketch'
    origin = sketch.sketchToModelSpace(point(0, 0, 0))
    normal = sketch.sketchToModelSpace(point(0, 0, 10)).x - origin.x
    if abs(abs(normal) - 1) > 1e-8:
        raise RuntimeError('Unexpected side sketch orientation.')
    return sketch, normal


def side_prism(component, name, outline, x0, x1, operation, body):
    """Extrude a (Y, Z) outline from X = x0 to X = x1, acting on one body."""
    sketch, normal = side_sketch(component, x0, name)
    corners = [sketch.modelToSketchSpace(point(x0, y, z)) for y, z in outline]
    for i, corner in enumerate(corners):
        sketch.sketchCurves.sketchLines.addByTwoPoints(corner, corners[(i + 1) % len(corners)])
    return extrude(component, sketch, 1, (x1 - x0) / normal, operation, name, body)


def hollow_underside(component):
    """Open both sides and the bottom, preserving recess floors and risers."""
    back = TOTAL_DEPTH - SHELL_WALL
    outline = [(SHELL_WALL, -1.0), (back, -1.0),
               (back, step_top(ROWS - 1) - TIER_THICKNESS)]
    for row in range(ROWS - 1, 0, -1):
        y = row * ROW_PITCH + SHELL_WALL
        outline.extend([(y, step_top(row) - TIER_THICKNESS),
                        (y, step_top(row - 1) - TIER_THICKNESS)])
    outline.append((SHELL_WALL, 0.0))
    side_prism(component, 'Open sides and underside', outline,
               -1.0, TOTAL_WIDTH + 1.0, CUT, component.bRepBodies.item(0))


def plastic_appearance(app, design, name, rgb):
    """Use an opaque plastic appearance, compatible with older Fusion versions."""
    for library in app.materialLibraries:
        for source in library.appearances:
            if 'plastic' not in source.name.lower():
                continue
            if adsk.core.ColorProperty.cast(
                    source.appearanceProperties.itemById('opaque_albedo')):
                appearance = design.appearances.addByCopy(source, name)
                prop = adsk.core.ColorProperty.cast(
                    appearance.appearanceProperties.itemById('opaque_albedo'))
                prop.value = adsk.core.Color.create(rgb[0], rgb[1], rgb[2], 255)
                return appearance
    raise RuntimeError('No editable opaque plastic appearance found in local libraries.')


def front_text(component, name):
    """Sketch the lettering on the front face (Y = 0); return it and the
    sign of the sketch normal along +Y, which points into the rack."""
    sketch, right, up, inward = front_sketch(component, name)
    # The flat front face below the ledge roundover.
    a = sketch.modelToSketchSpace(point(TEXT_PANEL_X[0], 0, TEXT_PANEL_Z[0]))
    b = sketch.modelToSketchSpace(point(TEXT_PANEL_X[1], 0, TEXT_PANEL_Z[1]))
    setup = sketch.sketchTexts.createInput2(TEXT, TEXT_HEIGHT / 10.0)
    setup.setAsMultiLine(
        adsk.core.Point3D.create(min(a.x, b.x), min(a.y, b.y), 0),
        adsk.core.Point3D.create(max(a.x, b.x), max(a.y, b.y), 0),
        adsk.core.HorizontalAlignments.CenterHorizontalAlignment,
        adsk.core.VerticalAlignments.MiddleVerticalAlignment, 0)
    setup.fontName = TEXT_FONT
    setup.textStyle = adsk.fusion.TextStyles.TextStyleBold
    # Read left to right and upright when looking at the front of the rack.
    setup.isHorizontalFlip = right < 0
    setup.isVerticalFlip = up < 0
    return sketch, sketch.sketchTexts.add(setup), inward


def raised_text(component, appearance):
    """Black letters project from the face and anchor in matching recesses."""
    rack = component.bRepBodies.item(0)
    extrudes = component.features.extrudeFeatures
    # One sketch per feature: a second extrude of the same sketch text within
    # one script run is rejected as an invalid argument.
    sketch, text, inward = front_text(component, 'Text recess')
    recess = extrudes.createInput(text, CUT)
    recess.setDistanceExtent(False, distance(TEXT_DEPTH / inward))
    recess.participantBodies = [rack]
    check(extrudes.add(recess), 'Text recess - %.1f mm deep' % TEXT_DEPTH)
    sketch.isVisible = False
    sketch, text, inward = front_text(component, 'Raised black text')
    setup = extrudes.createInput(text, NEW_BODY)
    setup.startExtent = adsk.fusion.OffsetStartDefinition.create(distance(-TEXT_RAISE / inward))
    setup.setDistanceExtent(False, distance((TEXT_DEPTH + TEXT_RAISE) / inward))
    check(extrudes.add(setup), 'Raised text - %g mm proud' % TEXT_RAISE)
    sketch.isVisible = False

    letters = [body for body in component.bRepBodies if body != rack]
    if not letters:
        raise RuntimeError('No text bodies were created.')
    low, high = [1e9] * 3, [-1e9] * 3
    for number, body in enumerate(letters, 1):
        if not body.isSolid:
            raise RuntimeError('Text body is not solid.')
        body.name = '%s_Text_Black_%02d' % (NAME, number)
        if appearance:
            body.appearance = appearance
        low = [min(v, w) for v, w in zip(low, body.boundingBox.minPoint.asArray())]
        high = [max(v, w) for v, w in zip(high, body.boundingBox.maxPoint.asArray())]
    low, high = [v * 10 for v in low], [v * 10 for v in high]
    clear = 0.0    # Lettering stays within the flat front panel
    if (low[0] < TEXT_PANEL_X[0] + clear or high[0] > TEXT_PANEL_X[1] - clear
            or low[2] < TEXT_PANEL_Z[0] + clear or high[2] > TEXT_PANEL_Z[1] - clear
            or abs(low[1] + TEXT_RAISE) > 0.001 or abs(high[1] - TEXT_DEPTH) > 0.001):
        raise RuntimeError('Text does not fit on the flat front face: %s .. %s' % (low, high))
    LOGGER.info('Text "%s": %d black bodies, x %.2f..%.2f, z %.2f..%.2f, depth %.2f mm',
                TEXT, len(letters), low[0], high[0], low[2], high[2], high[1] - low[1])
    return len(letters)


def build_rack(design, root, appearance, text_appearance):
    """One parent component containing the rack and separate black letters."""
    occurrence = root.occurrences.addNewComponent(adsk.core.Matrix3D.create())
    component = occurrence.component
    component.name = NAME
    component.attributes.add(NAME, 'FabricationMaterial', 'Pink PLA')
    for row in range(ROWS):
        # Step `row` and everything behind it, from the step in front upward.
        name = 'Tier %d' % (row + 1)
        base = step_top(row - 1) if row else 0.0
        sketch = xy_sketch(component, base, name)
        sketch.sketchCurves.sketchLines.addTwoPointRectangle(
            point(0, row * ROW_PITCH), point(TOTAL_WIDTH, TOTAL_DEPTH))
        extrude(component, sketch, 1, step_top(row) - base,
                JOIN if row else NEW_BODY, name)
    round_front_ledges(component)
    for row in range(ROWS):
        cut_holes(component, row)
    round_hole_rims(component)
    hollow_underside(component)

    if component.bRepBodies.count != 1:
        raise RuntimeError('The rack must be one body.')
    body = component.bRepBodies.item(0)
    if not body.isSolid or body.lumps.count != 1:
        raise RuntimeError('The rack must be one connected solid.')
    low, high = body.boundingBox.minPoint, body.boundingBox.maxPoint
    actual = ((high.x - low.x) * 10, (high.y - low.y) * 10, (high.z - low.z) * 10)
    expected = (OVERALL_WIDTH, TOTAL_DEPTH, TOTAL_HEIGHT)
    if any(abs(a - e) > 0.001 for a, e in zip(actual, expected)):
        raise RuntimeError('Rack dimensions differ: expected %s, got %s' % (expected, actual))
    body.name = NAME + '_Pink'
    if appearance:
        body.appearance = appearance
    LOGGER.info('Rack validated: bounds_mm=%s volume_cm3=%.2f',
                tuple(round(a, 3) for a in actual), body.volume)
    letters = raised_text(component, text_appearance)
    return letters


def execute(app):
    """Build the rack and return the summary text. Raises on any failure."""
    for handler in list(LOGGER.handlers):
        LOGGER.removeHandler(handler)
        handler.close()
    LOGGER.setLevel(logging.INFO)
    LOGGER.propagate = False
    # Append across runs so failed and successful attempts can be compared.
    handler = logging.FileHandler(str(LOG_PATH), mode='a', encoding='utf-8')
    handler.setFormatter(logging.Formatter('%(asctime)s %(levelname)s %(message)s'))
    LOGGER.addHandler(handler)
    try:
        LOGGER.info('=== %s run started; Fusion %s ===', NAME, app.version)
        LOGGER.info('Script: %s', Path(__file__).resolve())
        LOGGER.info('Inputs (mm): %s', {
            key: value for key, value in globals().items()
            if key.isupper() and isinstance(value, (int, float, tuple))})
        validate()
        document = app.documents.add(adsk.core.DocumentTypes.FusionDesignDocumentType)
        document.name = NAME + ' - Pink'
        design = adsk.fusion.Design.cast(app.activeProduct)
        design.designType = adsk.fusion.DesignTypes.ParametricDesignType
        design.fusionUnitsManager.distanceDisplayUnits = (
            adsk.fusion.DistanceUnits.MillimeterDistanceUnits)
        warnings = []
        appearances = []
        for label, rgb in (('Pink', PINK), ('Black', BLACK)):
            try:
                appearances.append(plastic_appearance(
                    app, design, label + ' PLA (visual)', rgb))
            except Exception as exc:
                appearances.append(None)
                warnings.append('%s appearance not applied: %s' % (label, exc))
                LOGGER.warning('%s appearance unavailable', label, exc_info=True)
        letters = build_rack(design, design.rootComponent, appearances[0], appearances[1])
        app.activeViewport.fit()
        message = (
            '%d bottles: %d steps, %d holes wide.\n'
            'W x D x H: %g x %g x %g mm.\n'
            'Smooth faces, open sides and underside; no bottom panel or doors.\n'
            'Recesses: %g mm wide x %g mm deep; %g mm floors.\n'
            'Front text "%s": %d raised black bodies (%g mm proud).\n'
            'Export the %s component with Save As Mesh.'
        ) % (ROWS * COLUMNS, ROWS, COLUMNS, OVERALL_WIDTH, OVERALL_DEPTH,
             TOTAL_HEIGHT, HOLE_WIDTH, HOLE_DEPTH, BASE_FLOOR, TEXT, letters, TEXT_RAISE, NAME)
        if warnings:
            message += '\n\n' + '\n'.join(warnings)
        message += '\n\nRun log: ' + str(LOG_PATH)
        LOGGER.info('Run completed successfully; warnings=%s', warnings)
        return message
    except Exception:
        LOGGER.exception('%s run failed', NAME)
        raise
    finally:
        handler.flush()
        handler.close()
        LOGGER.removeHandler(handler)


def run(context):
    app = adsk.core.Application.get()
    try:
        app.userInterface.messageBox(execute(app))
    except Exception:
        app.userInterface.messageBox(
            NAME + ' failed. Any partial model is left open for inspection.\n\n'
            + traceback.format_exc() + '\nLog: ' + str(LOG_PATH))
