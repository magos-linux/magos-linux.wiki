# Базовое описание основных принципов

Названия расширений такие:

    *.ROM - RO слой
    *.RWM - RW слой
    *.XZM - RO слой с squashfs 

Используется приставка расширения *.ENC :

    *.RWM.ENC - RW слой криптованый
    *.ROM.ENC - RO слой криптованый

Ввиду множественности параметров ядра стоит ввести префикс параметров '**uird**'  (unified init ram disk): 

    uird.from=
    uird.repository=
    uird.cache=
    uird.copy2ram=
    uird.copy2rep=
    uird.ramsize=
    uird.bext=xzm,rwm,rom,enc
    uird.load=
    uird.noload=
    uird.home=
    uird.desktop=
    uird.xdriver=
    uird.sgnfile=
    uird.base=
    uird.modules=
    uird.basecfg=
    uird.config=

Для структуризации вводится 2 уровня:

    base - попадают модули базовой системы
    modules - попадают дополнительные модули (пользовательские и т.д.)

Для уровней вводится 2 параметра:

    uird.base=path/base;base.iso;http://path2/base 
    uird.modules=path/modules;http://path/modules/user1


# Структура конфигурационного файла, указанного в  uird.basecfg=

    [/etc/sysconfig/magos/repositories]
    base /MagOS/base;http://magos.sibsau.ru/repository/netlive/2012/MagOS/base
    modules /MagOS/modules
    cache /MagOS-Data/changes
    home /MagOS-Data/homes