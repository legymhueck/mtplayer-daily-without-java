#!/bin/sh
cd /opt/MTPlayer/

if [ -d "Java" ]; then
  ./Java/bin/java -jar MTPlayer.jar "$@"
elif [ -d "java" ]; then
  ./java/bin/java -jar MTPlayer.jar "$@"
elif [ -n "$JAVA_HOME" ]; then
  $JAVA_HOME/bin/java -jar MTPlayer.jar "$@"
else
  java -jar MTPlayer.jar "$@"
fi
