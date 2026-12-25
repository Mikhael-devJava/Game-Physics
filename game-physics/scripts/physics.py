"""Reference calculations in SI units."""
import math

G = 9.81

def jump_speed(h):
    if h < 0:
        raise ValueError("h must be nonnegative")
    return math.sqrt(2 * G * h)

def braking_distance(v, mu):
    if v < 0 or mu <= 0:
        raise ValueError("v must be nonnegative and mu must be positive")
    return v * v / (2 * mu * G)

def landing_force(m, h, d):
    if m <= 0 or h < 0 or d <= 0:
        raise ValueError("m and d must be positive and h nonnegative")
    return m * G * (1 + h / d)

def impulse(effective_mass, target_mass, relative_speed, e=0.2):
    if relative_speed <= 0:
        return 0.0
    return (1 + e) * (effective_mass * target_mass / (effective_mass + target_mass)) * relative_speed

def capture_point(x, v, h):
    return x + v * math.sqrt(h / G)

def launch_angles(x, y, v):
    """(low, high) in radians, or None when unreachable. Requires x > 0."""
    disc = v**4 - G * (G * x * x + 2 * y * v * v)
    if disc < 0:
        return None
    return tuple(math.atan((v * v + s * math.sqrt(disc)) / (G * x)) for s in (-1, 1))
