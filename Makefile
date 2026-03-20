CXX      = g++
CXXFLAGS = -O2 -Wall -Wextra

all: Raytracing

Raytracing: Raytracing.o ppm.o
	$(CXX) $(CXXFLAGS) -o Raytracing Raytracing.o ppm.o -lm

Raytracing.o: Raytracing.cpp Raytracing.hpp ppm.hpp
	$(CXX) $(CXXFLAGS) -c Raytracing.cpp

ppm.o: ppm.cpp ppm.hpp
	$(CXX) $(CXXFLAGS) -c ppm.cpp

clean:
	rm -f Raytracing.o ppm.o Raytracing