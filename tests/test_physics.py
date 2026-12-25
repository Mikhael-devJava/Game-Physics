import math, pathlib, sys, unittest
sys.path.insert(0, str(pathlib.Path(__file__).parents[1] / "game-physics" / "scripts"))
import physics as f

class PhysicsTests(unittest.TestCase):
    def test_jump(self):
        v = f.jump_speed(0.5)
        self.assertAlmostEqual(v * v / (2 * f.G), 0.5)

    def test_quadratic_braking(self):
        self.assertAlmostEqual(f.braking_distance(6, .8), 4 * f.braking_distance(3, .8))

    def test_impulse_restitution(self):
        m, M, v, e = 3, 75, 8, .2
        j = f.impulse(m, M, v, e)
        self.assertAlmostEqual(j / M - (v - j / m), e * v)
        self.assertEqual(f.impulse(m, M, -1), 0)

    def test_launch_accuracy(self):
        for ang in f.launch_angles(10, 2, 15):
            t = 10 / (15 * math.cos(ang))
            self.assertAlmostEqual(15 * math.sin(ang) * t - f.G * t * t / 2, 2)

    def test_unreachable(self):
        self.assertIsNone(f.launch_angles(1000, 0, 5))

if __name__ == "__main__":
    unittest.main()
