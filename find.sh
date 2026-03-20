#!/bin/bash

find ~/Downloads -type f -size +100M -print0 | xargs -0 ls -lhtD '%Y-%m-%d %H:%M:%S'