TCLI_TOKEN := ""

VERSION_SCRIPTENGINE := "r11"
VERSION_CONFIGURATIONMANAGER := "18.4.1"

prepare:
    just _download_icon scriptengine https://avatars.githubusercontent.com/u/39589027
    magick mogrify -resize 256x256 scriptengine/icon.png
    cp scriptengine/icon.png configurationmanager/icon.png

build: prepare
    just _build_mod scriptengine https://github.com/BepInEx/BepInEx.Debug/releases/download/{{VERSION_SCRIPTENGINE}}/ScriptEngine_{{VERSION_SCRIPTENGINE}}.zip
    just _build_mod configurationmanager https://github.com/BepInEx/BepInEx.ConfigurationManager/releases/download/v{{VERSION_CONFIGURATIONMANAGER}}/BepInEx.ConfigurationManager_BepInEx5_v{{VERSION_CONFIGURATIONMANAGER}}.zip


publish:
    # tcli publish --config-path scriptengine/thunderstore.toml --file out/jakobhellermann-BepinExScriptEngine-0.1.0.zip --token {{TCLI_TOKEN}}
    # tcli publish --config-path configurationmanager/thunderstore.toml --file out/jakobhellermann-BepInExConfigurationManager-{{VERSION_CONFIGURATIONMANAGER}}.zip --token {{TCLI_TOKEN}}

clean:
    rm out -fr
    rm */build -fr

_build_mod path url:
    mkdir -p {{path}}/build

    echo {{url}}
    curl --fail --location --silent {{url}} --output {{path}}/build/mod.zip
    unzip -o {{path}}/build/mod.zip -d {{path}}/build/mod

    tcli build --config-path {{path}}/thunderstore.toml

_download_icon path url:
    curl --silent {{url}} --output {{path}}/icon.png
