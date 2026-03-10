# Grid Exercise without Research

This project was a small exercise created during the semester break within a couple days to become familiar with GDScript.

## Goal

The goal of this exercise was to implement a grid-based movement system using only my own mathematical reasoning, without using search engines or AI tools.

## Implementation

I first implemented my own adjustable rectangular grid and the movement on it. All calculations and helper functions were written from scratch without external references.

Unfortunately, I was not using Git at that time, so this development process is not documented in the repository.

Afterwards, I attempted to extend the system to support a hexagonal grid. At this point I reached the limits of my own knowledge and started consulting the Godot documentation. During this process I discovered that Godot already provides helper functions for its own grid node, which made my own grid and some of my helper functions unnecessary. I therefore replaced parts of my implementation with the built-in functions.

## Current State

Due to time limitations the project remains an unfinished prototype for turn-based movement on a hexagonal grid.

At the moment the system supports:
- only one player character
- hexagonal grid movement
- basic obstacle/ map edge check
- save system for selected actions

However, the internal data structures were already designed with scalability in mind. The code is written in a reusable way so that adding multiple characters or enemies would be straightforward.

Even though the prototype is incomplete, the project reflects my general approach to programming: designing systems with future extensibility in mind.
