### Базовое описание основных принципов

Поддерживаемые расширения:

    *.ROM - RO слой
    *.RWM - RW слой
    *.XZM - RO слой с squashfs 

    *.RWM.ENC - RW слой криптованый
    *.ROM.ENC - RO слой криптованый

Ввиду множественности параметров ядра стоит ввести префикс параметров '**uird**'  (unified init ram disk): 

    uird.basecfg=
    uird.config=
    uird.from=
    uird.cache=
    uird.copy2ram=
    uird.copy2cache=
    uird.ramsize=
    uird.bext=xzm,rwm,rom,enc
    uird.load=
    uird.noload=
    uird.home=
    uird.sgnfile=
    uird.base=
    uird.modules=
    uird.changes=
    uird.machines=


Для структуризации вводится 2 уровня:

    base - попадают модули базовой системы
    modules - попадают дополнительные модули (пользовательские и т.д.)

Для уровней вводится 2 параметра:

    uird.base=path/base;base.iso;http://path2/base 
    uird.modules=path/modules;http://path/modules/user1


### Структура конфигурационного файла

    [/path/basecfg.ini]
    uird.base=/MagOS/base
    uird.modules=/MagOS/modules
    uird.changes=/MagOS-Data/changes
    uird.cache=/MagOS-Data/cache
    uird.machines=/MagOS-Data/machines
    uird.home=/MagOS-Data/homes
    
### Реализация

В основе реализации лежит набор скриптов инициализации dracut и скрипты uird (livekitlib+uird-init).

    cmdline-hook: parse_root-uird.sh (проверяет параметр root=uird)
    mount-hook: mount-uird.sh (выполняет скрипт uird-init)

* [livekitlib](https://github.com/magos-linux/magos-linux/blob/neobht-dracut/make_initrd/dracut_modules/97uird/livekit/livekitlib) - содержит библиотеку функций системы инициализации.
* [uird-init](https://github.com/magos-linux/magos-linux/blob/neobht-dracut/make_initrd/dracut_modules/97uird/livekit/uird-init) - последовательно выполняет набор функций из livekitlib и осуществляет каскадно-блочное монтирование модулей системы в единый корень AUFS в директорию указанную в переменной dracut $NEWROOT.