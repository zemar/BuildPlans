"""Fusion: PETG twin pole storage clip. All editable dimensions are millimeters.

Run this file in Fusion > Utilities > Scripts and Add-Ins. Creates a new design,
one printable component, polesawclip.3mf and mockup.png beside this script.
50 mm is the clear gap between pole surfaces (80.9 mm center spacing).
Print on the flat cross-section end, with the 100 mm pole axis vertical.
Bambu Studio: import the 3MF as geometry, select your printer and PETG profile;
0.20 mm layers, 5 walls, 5 top/bottom layers, 30% gyroid, brim if needed.
No supports. The 3MF contains geometry, not Bambu printer/filament settings.
Fit-test before use: PETG spring force/creep depends on filament and printing.
This clip bundles poles; hang the saw from its intended hanger, not this clip.
Snap poles in progressively from one end rather than forcing all 100 mm at once.
"""

import logging
import math
from pathlib import Path
import traceback
import zipfile
import xml.etree.ElementTree as ET

import adsk.core
import adsk.fusion


POLE_DIAMETER = 30.9
DIAMETRAL_CLEARANCE = 0.4
POLE_SURFACE_GAP = 50.0
POLE_CENTER_SPACING = POLE_DIAMETER + POLE_SURFACE_GAP
LENGTH = 100.0
WALL = 2.6
BRIDGE_THICKNESS = 8.0
LIP_ANGLE = 32.0  # From +X; 244 degree wrap with rounded flexible lips.
HERE = Path(__file__).resolve().parent
LOG = logging.getLogger('PoleSawClip')


def pt(x, y, z=0):
    return adsk.core.Point3D.create(x / 10, y / 10, z / 10)


def radial(cx, radius, angle):
    a = math.radians(angle)
    return pt(cx + radius * math.cos(a), radius * math.sin(a))


def extrude(component, sketch, operation, name):
    if sketch.profiles.count != 1:
        raise RuntimeError('{}: expected one closed profile, found {}'.format(
            name, sketch.profiles.count))
    feature = component.features.extrudeFeatures.addSimple(
        sketch.profiles.item(0), adsk.core.ValueInput.createByString(
            '{} mm'.format(LENGTH)), operation)
    feature.name = name
    sketch.isVisible = False
    if feature.healthState == adsk.fusion.FeatureHealthStates.ErrorFeatureHealthState:
        raise RuntimeError(feature.errorOrWarningMessage)
    return feature


def sleeve(component, cx, name):
    """An exact C section, including semicircular, tangent lip ends."""
    inner = (POLE_DIAMETER + DIAMETRAL_CLEARANCE) / 2
    outer = inner + WALL
    middle = (inner + outer) / 2
    sketch = component.sketches.add(component.xYConstructionPlane)
    sketch.name = name + ' - rounded C section'
    arcs = sketch.sketchCurves.sketchArcs
    sweep = math.radians(180 + 2 * LIP_ANGLE)
    arcs.addByCenterStartSweep(pt(cx, 0), radial(cx, outer, 180 - LIP_ANGLE), sweep)
    arcs.addByCenterStartSweep(radial(cx, middle, LIP_ANGLE),
                               radial(cx, outer, LIP_ANGLE), math.pi)
    arcs.addByCenterStartSweep(pt(cx, 0), radial(cx, inner, LIP_ANGLE), -sweep)
    arcs.addByCenterStartSweep(radial(cx, middle, 180 - LIP_ANGLE),
                               radial(cx, inner, 180 - LIP_ANGLE), math.pi)
    extrude(component, sketch, adsk.fusion.FeatureOperations.NewBodyFeatureOperation, name)


def verify_3mf(path):
    with zipfile.ZipFile(path) as archive:
        models = [n for n in archive.namelist() if n.lower().endswith('.model')]
        if not models:
            raise RuntimeError('3MF contains no model.')
        for name in models:
            root = ET.fromstring(archive.read(name))
            if root.attrib.get('unit', 'millimeter') != 'millimeter':
                raise RuntimeError('Unexpected 3MF units.')
        LOG.info('3MF ZIP/XML verified: %s (%s bytes)', path, path.stat().st_size)


def run(context):
    app = adsk.core.Application.get()
    handler = logging.FileHandler(HERE / 'polesawclip.log', mode='a', encoding='utf-8')
    handler.setFormatter(logging.Formatter('%(asctime)s %(levelname)s %(message)s'))
    LOG.addHandler(handler)
    LOG.setLevel(logging.INFO)
    LOG.propagate = False
    try:
        LOG.info('RUN START: %s', {k: v for k, v in globals().items()
                                  if k.isupper() and isinstance(v, (int, float))})
        inner = (POLE_DIAMETER + DIAMETRAL_CLEARANCE) / 2
        outer = inner + WALL
        if not (0 < LIP_ANGLE < 60 and LENGTH > 0 and WALL > 0
                and DIAMETRAL_CLEARANCE >= 0
                and 2 * outer < POLE_CENTER_SPACING
                and 0 < BRIDGE_THICKNESS < inner):
            raise ValueError('Invalid clip dimensions.')
        doc = app.documents.add(adsk.core.DocumentTypes.FusionDesignDocumentType)
        design = adsk.fusion.Design.cast(app.activeProduct)
        design.designType = adsk.fusion.DesignTypes.ParametricDesignType
        design.unitsManager.distanceDisplayUnits = adsk.fusion.DistanceUnits.MillimeterDistanceUnits
        doc.name = 'PoleSawClip - PETG - 30.9 mm poles'
        occurrence = design.rootComponent.occurrences.addNewComponent(adsk.core.Matrix3D.create())
        component = occurrence.component
        component.name = 'PoleSawClip - complete printable PETG object'
        for cx, name in [(-POLE_CENTER_SPACING / 2, 'Left snap sleeve'),
                         (POLE_CENTER_SPACING / 2, 'Right snap sleeve')]:
            sleeve(component, cx, name)
        # End the bridge inside each wall, without intruding into either bore.
        end_x = POLE_CENTER_SPACING / 2 - inner - WALL / 2
        sketch = component.sketches.add(component.xYConstructionPlane)
        sketch.name = 'Joining bridge section'
        sketch.sketchCurves.sketchLines.addTwoPointRectangle(
            pt(-end_x, -BRIDGE_THICKNESS / 2), pt(end_x, BRIDGE_THICKNESS / 2))
        extrude(component, sketch, adsk.fusion.FeatureOperations.JoinFeatureOperation,
                'Full length joining bridge')
        if component.bRepBodies.count != 1:
            raise RuntimeError('Expected one connected printable body.')
        body = component.bRepBodies.item(0)
        body.name = 'PETG twin pole clip'
        grey = design.appearances.addByCopy(body.appearance, 'PoleSawClip - grey PETG')
        for property_id in ('opaque_albedo', 'generic_diffuse', 'metal_f0'):
            color_property = adsk.core.ColorProperty.cast(
                grey.appearanceProperties.itemById(property_id))
            if color_property:
                color_property.value = adsk.core.Color.create(128, 128, 128, 255)
                break
        else:
            raise RuntimeError('Unable to set grey PETG appearance.')
        body.appearance = grey
        LOG.info('Applied grey PETG appearance (RGB 128, 128, 128).')
        if not body.isSolid:
            raise RuntimeError('Clip is not a closed solid.')
        bounds = body.boundingBox
        measured = [(getattr(bounds.maxPoint, a) - getattr(bounds.minPoint, a)) * 10
                    for a in ('x', 'y', 'z')]
        expected_width = POLE_CENTER_SPACING + 2 * outer
        if abs(measured[0] - expected_width) > 0.02 or abs(measured[2] - LENGTH) > 0.02:
            raise RuntimeError('Bounding dimensions failed: {}'.format(measured))
        throat = 2 * ((inner + WALL / 2) * math.cos(math.radians(LIP_ANGLE)) - WALL / 2)
        LOG.info('VERIFIED: one solid; envelope XYZ mm=%s; bore=%s; centers=%s; '
                 'rounded-lip throat=%s; volume mm3=%s', measured, 2 * inner,
                 POLE_CENTER_SPACING, throat, body.volume * 1000)
        component.attributes.add('Print', 'Material', 'PETG')
        component.attributes.add('Print', 'Settings',
                                 '0.20 mm layers; 5 walls; 30% gyroid; axis vertical')
        app.activeViewport.fit()
        adsk.doEvents()
        if not app.activeViewport.saveAsImageFile(str(HERE / 'mockup.png'), 1600, 1200):
            raise RuntimeError('Preview capture failed.')
        manager = design.exportManager
        options = manager.createC3MFExportOptions(occurrence, str(HERE / 'polesawclip.3mf'))
        options.meshRefinement = adsk.fusion.MeshRefinementSettings.MeshRefinementHigh
        options.sendToPrintUtility = False
        if not manager.execute(options):
            raise RuntimeError('Fusion 3MF export failed.')
        verify_3mf(HERE / 'polesawclip.3mf')
        LOG.info('RUN COMPLETE')
        print(
            'Created PoleSawClip and exported polesawclip.3mf beside the script.\n'
            'Bores: 31.3 mm; pole surface gap: 50 mm; centers: 80.9 mm; length: 100 mm.\n'
            'Open in Bambu Studio, choose PETG, and print with the 100 mm axis vertical.\n'
            'Fit-test before hanging. This clip bundles poles; it is not a saw hanger.')
    except Exception:
        error = traceback.format_exc()
        LOG.error(error)
        raise
    finally:
        handler.flush()
        handler.close()
        LOG.removeHandler(handler)
