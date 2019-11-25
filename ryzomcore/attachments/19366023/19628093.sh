#!/bin/bash

SVNBIN="/usr/bin/svn"
GITBIN="/usr/bin/git"
CVSBIN="/usr/bin/cvs"
DPUTBIN="/usr/bin/dput"

if [ -z "$1" ]
then
  echo "Usage: $0 <directory> <source package> <version to compile> <distribution> [minor]"
  exit $E_BADARGS
fi

if [[ "$1" =~ ^[a-z]+$ ]]
then
  DIR="$1"
else
  echo "software needs to use valid characters"
  exit $E_BADARGS
fi

if [[ "$2" =~ ^[a-z-]+$ ]]
then
  SOFTWARE="$2"
else
  echo "software needs to use valid characters"
  exit $E_BADARGS
fi

if [[ "$3" =~ ^[0-9]+\.[0-9]+\.[0-9]+.*$ ]]
then
  VERSION="$3"
else
  echo "version needs to use the x.y.z format"
  exit $E_BADARGS
fi

if [[ "$4" =~ ^[a-z]+$ ]]
then
  DISTRIB="$4"
  VERSION="$VERSION~$4"
else
  echo "distribution needs to use plain ASCII format"
  exit $E_BADARGS
fi

if [[ "$5" =~ ^[0-9]+$ ]]
then
  DVERSION="$5"
else
  DVERSION="0"
fi

VERSION="$VERSION$DVERSION"

echo "Preparing $SOFTWARE $VERSION for distribution $DISTRIB"

if [ -d "$DIR" ]
then
  cd $DIR
else
  echo "$DIR doesn't exist"
  exit $E_BADARGS
fi

if [[ -d ".svn" && -e "$SVNBIN" ]]
then
  echo "Updating SVN sources..."
  $SVNBIN up
  EXPORTCMD="$SVNBIN export . ../$SOFTWARE-$VERSION"
elif [[ -d ".git" && -e "$GITBIN" ]]
then
  echo "Updating SVN sources..."
  $SVNBIN pull
  EXPORTCMD="git-checkout-index -a --prefix=../$SOFTWARE-$VERSION/"
elif [[ -d ".cvs" && -e "$CVSBIN" ]]
then
  echo "Updating CVS sources..."
  $CVSBIN update
  EXPORTCMD="cvs export . ../$SOFTWARE-$VERSION"
else
  EXPORTCMD="cp -r . ../$SOFTWARE-$VERSION"
fi

# copying backuped changelog
if [ -e "../$SOFTWARE-$DISTRIB-changelog" ]
then
  cp "../$SOFTWARE-$DISTRIB-changelog" debian/changelog
fi

# adding the new version to changelog
dch -b -v $VERSION -D $DISTRIB

# returning the line with the version
LAST_VERSION=`grep $VERSION debian/changelog`

# checking if it has been found
if [ -z "$LAST_VERSION" ]
then
  echo "Aborted by user..."
  exit $E_BADARGS
fi

# delete temporary files
rm -rf CMakeLists.txt.user
rm -rf debian/*.substvars
rm -rf debian/*.log
rm -rf debian/*.debhelper
rm -rf debian/tmp
rm -rf debian/files

# backup changelog
cp debian/changelog "../$SOFTWARE-$DISTRIB-changelog"

# delete directory if found
if [ -e "../$SOFTWARE-$VERSION" ]
then
  rm -rf ../$SOFTWARE-$VERSION
fi

# copy/export files to new directory
$EXPORTCMD

if [ -e "../$SOFTWARE-$VERSION" ]
then
  # if debian directory is not part of the export manually copy it
  if [ ! -d ../$SOFTWARE-$VERSION/debian ]
  then
    cp -r debian ../$SOFTWARE-$VERSION
  fi
  cd ../$SOFTWARE-$VERSION
fi

# creating files needed for packaging
debuild -S

cd ..

# uploading the needed files
if [ -e $DPUTBIN ]
then
  read -p "Do you want to upload $SOFTWARE $VERSION sources on your PPA now ? [y/n] " -n 1 confirm
  echo ""

  if [ "$confirm" = "y" ]
  then
    $DPUTBIN ppa:$USER/ppa $SOFTWARE"_"$VERSION"_source.changes"
  fi
else
  echo "Can't upload $SOFTWARE $VERSION sources on your PPA because you don't have dput installed"
fi
