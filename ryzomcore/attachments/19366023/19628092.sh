#!/bin/sh

echo "Updating..."
hg pull
hg update

echo "Generating changelogs..."
hg log -M --style code/changelog.template > code/ChangeLog
