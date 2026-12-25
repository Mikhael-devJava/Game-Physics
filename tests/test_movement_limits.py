import pathlib
import sys
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).parents[1] / "game-physics" / "scripts"))
import physics


class MovementLimits(unittest.TestCase):
    def test_jump_zero_height(self):
        self.assertEqual(physics.jump_speed(0), 0)
        with self.assertRaises(ValueError):
            physics.jump_speed(-1)

    def test_braking_invalid_parameters(self):
        self.assertEqual(physics.braking_distance(0, 0.5), 0)
        for speed, friction in [(-1, 0.5), (1, 0), (1, -1)]:
            with self.assertRaises(ValueError):
                physics.braking_distance(speed, friction)

    def test_landing_invalid_parameters(self):
        for mass, height, distance in [(0, 1, 1), (1, -1, 1), (1, 1, 0)]:
            with self.assertRaises(ValueError):
                physics.landing_force(mass, height, distance)
        self.assertAlmostEqual(physics.landing_force(2, 0, 1), 2 * physics.G)