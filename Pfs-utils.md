# PFS UTILS
Альтернативный набор утилит для работы с модулями. Развивается совместно с проектом Puppyrus. Форум проекта [здесь](http://forum.puppyrus.org/index.php?board=172.0), код [тут](https://github.com/pfs-utils/pfs-utils-cli).
Утилиты отличает расширенный, относительно скриптов Магос, функционал и минимальная привязка к конкретному дистрибутиву.
Все утилиты имеют встроенный --help и небольшую общую справочную страничку (man pfs-utils).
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

sync2layer -- this util move the files from upper system aufs layer to second layer
It helps you to clear tmpfs diskspace, or to save changes

Usage:
sync2layer <newlayer>   - create new layer and move files
sync2layer              - move files to existing second aufs layer

If <newlayer> name has no extintion, sync2layer create directory-layer.
If <newlayer> has extintion ".rom" sync2layer create fs in file layer (ext3)

