# base-hunting

RusherHack plugin that walks an expanding square spiral to sweep chunks, with named saves (`*spiral save|load|list|delete`).

Supported Minecraft versions: **1.21.4**, **1.21.11**, **26.4.1**.

## Building

```
./gradlew buildAll        # every version, jars end up in build/libs
./gradlew build-26.4.1    # one version (also build-1.21.4, build-1.21.11)
```

Java 25 runs Gradle; 1.21.x targets compile with Java 21.

## Installing

Copy the jar for your Minecraft version into `.minecraft/rusherhack/plugins` and start the game with
`-Drusherhack.enablePlugins=true`.
