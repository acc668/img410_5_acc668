# Project 5: Raytracing

A recursive raytracer written in C++ that renders scenes with Phong shading,
shadows, and mirror reflections (with optional refraction).

# Author(s)

- Alexandra Curry <acc668@nau.edu>

# Usage

Build the program:

```
make
```

Run the raytracer:

```
./illumination <width> <height> <input.scene> <output.ppm>
```

- `width` and `height` are the pixel dimensions of the output image
- `input.scene` is the scene description file
- `output.ppm` is the output image in PPM format

Example:

```
./illumination 1000 1000 test.scene output.ppm
```

# Known Issues

- Refraction is implemented but not validated against a reference renderer;
  results may differ from physically accurate expectations.
- The raytracer uses a fixed camera at the origin looking down the -Z axis;
  arbitrary camera placement is not supported.
- There is no anti-aliasing; diagonal edges may appear jagged at low
  resolutions.
- The maximum recursion depth is fixed at 6 bounces.