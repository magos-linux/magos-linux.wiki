# PFS UTILS
Альтернативный набор утилит для работы с модулями. Развивается совместно с проектом Puppyrus. Форум проекта [здесь](http://forum.puppyrus.org/index.php?board=172.0), код [тут](https://github.com/pfs-utils/pfs-utils-cli).
Утилиты отличает расширенный, относительно скриптов Магос, функционал и минимальная привязка к конкретному дистрибутиву.
Все утилиты имеют встроенный --help и небольшую общую справочную страничку (man pfs-utils).
## Контейнер - два и более модулей объединенных в один.
        Технически это тот же squashfs модуль, только он содержит списки файлов и пустых каталогов для каждого
        подмодуля. Это позволяет в любой момент разобрать контейнер на составляющие или извлечь произвольный 
        сабмодуль. Собрать контейнер можно как из модулей так и из каталогов. Смотрите mkpfs.
## Утилиты.
### aufs-n - вывод детальной информации о корневой aufs
        aufs-n        - вывод в удобном для чтения виде
        aufs-n N      - вернет точку монтирования слоя "N" 
        aufs-n --raw  - полный вывод в удобном для конвейерной обработки виде
        aufs-n --raw  '$n $source'   - вернет значения только указанных переменных (см.--help)

### mkpfs - создание модуля
        mkpfs <список источников> -o out.xzm
        Примеры:
        mkpfs ./dir                      -создаст dir.pfs из dir
        mkpfs 1.xzm 2.xzm -o 3.xzm       -соберет 1.xzm и 2.xzm в контейнер 3.xzm
        mkpfs * -o ./big.xzm             -соберет все папки, модули, образы (img) из текущего каталога в 
                                          один контейнер - big.xzm

### mountfile - вспомогательный скрипт, монтирует модули
        mountfile <file> (куда то в /mnt/+...)                                                                                                        
        или                                                                                        
        mountfile <file> <mount point> 
### pfs - библиотека функций для pfs-utils; функции могут быть использованы отдельно в консоли или в ваших скриптах

        pfs <function> <pars>
        или 
        source /path/to/scripts/pfs ; <function> <pars>
        
        Доступные функции, которые могут быть полезны:
        exitmsg - выход из скрипта с сообщением и кодом завершения
        allow_only_root - проверка на рута
        mklist - создание списка файлов и пустых каталогов (как в контейнерах)
        checksfsxzb - проверка системы на поддержку squashfs
        fs_type - тип fs файла (squashfs, ext2-4 и т.д.)
        mkaufs - создание aufs для утилит mkpfs, pfsextract
        delaufs - удаление aufs
        addlayer  - добавление слоя к aufs
        mksqmod - создание модуля (обертка к mksquashfs)
        pfs_update_caches - обновление кэшей и прочие мелочи, которые необходимо выполнять после подключения и отключения модулей
        lsblocked - показать список модулей, которые невозможно отключить
### pfsdepends - зависимости модулей 
        (нам пока не интересно)

### pfsextract - распаковщик для модулей pfs
        pfsextract file.pfs - если модуль составной - разобрать на составляющие модули в папку ./file 
        pfsextract file.pfs - если модуль простой - распаковать
        pfsextract file.pfs pack1 pack2 - извлечь из file.pfs только модули pack1 и pack2
        
### pfsfind util - поиск файлов в aufs (какой файл в каком модуле лежит)
        pfsfind  filename        - find "filename"  формат удобный для чтения
        pfsfind  filename --raw  - find "filename"  формат для конвейеров
        pfsfind  filename --raw  '$n $module'   - только нужные поля (см.--help)
        
### pfsload - подключение модулей (аналог - activate)
        pfsload  файл.xzm - подключить модуль
        pfsload -r файл.xzm - подключить модуль предварительно скопировав в RAM
        pfsload ./dir - подключиьт каталог (слоем в ауфс аналогично модулю)
        
### pfsrebuild - сборка нового модуля по списку файлов из уже подключенного к aufs.
        pfsrebuild <PACKAGE> <args for mkpfs>
        списки берутся из подключенного модуля, а файлы из aufs, то есть в новый модуль попадут обновленные файлы.
 
### pfsuninstall - удаление файлов модуля из системы, дейс вие обратное pfsextract -i модуль.xzm 
        pfsuninstall <module>

### pfsunload - отключение модуля (аналог deactivate)
        действие обратное pfsload
        pfsunload <module>
### runpfsload-*, runpfsunload-* - скрипты которые выполняются после подключения/отключения модулей
        специфичны для каждого дистрибутива
        должны находиться в том же каталоге что и pfsload/pfsunload
        и принадлежать руту
### sync2layer - this util move the files from upper system aufs layer to second layer
        It helps you to clear tmpfs diskspace, or to save changes

        sync2layer <newlayer>   - create new layer and move files
        sync2layer              - move files to existing second aufs layer

If <newlayer> name has no extintion, sync2layer create directory-layer.
If <newlayer> has extintion ".rom" sync2layer create fs in file layer (ext3)
### unmountfile
