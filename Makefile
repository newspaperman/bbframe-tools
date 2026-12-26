CXX ?= g++
CXXFLAGS ?= -O2 -Wall -Wextra
PREFIX ?= /usr/local

.PHONY: clean all install
all : pts2bbf bbfudpdecap

bbfudpdecap: bbfudpdecap.cpp
	$(CXX) $(CXXFLAGS) -o $@ $<

pts2bbf: pts2bbf.cpp
	$(CXX) $(CXXFLAGS) -o $@ $<

clean:
	rm -f pts2bbf bbfudpdecap

install: all
	install -Dm755 pts2bbf $(DESTDIR)$(PREFIX)/bin/pts2bbf
	install -Dm755 bbfudpdecap $(DESTDIR)$(PREFIX)/bin/bbfudpdecap
