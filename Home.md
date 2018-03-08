Welcome to the magos-linux wiki!

[Документация на русском языке](https://github.com/magos-linux/magos-linux/wiki/%D0%93%D0%BB%D0%B0%D0%B2%D0%BD%D0%B0%D1%8F-%D1%81%D1%82%D1%80%D0%B0%D0%BD%D0%B8%D1%86%D0%B0)

[Documentation - Yandex Translator](https://translate.yandex.com/web?url=https%3A%2F%2Fgithub.com%2Fmagos-linux%2Fmagos-linux%2Fwiki%2F%D0%93%D0%BB%D0%B0%D0%B2%D0%BD%D0%B0%D1%8F-%D1%81%D1%82%D1%80%D0%B0%D0%BD%D0%B8%D1%86%D0%B0&lang=ru-en)

[Documentation - Google Translator](https://translate.google.com/translate?act=url&depth=1&hl=ru&ie=UTF8&sl=ru&sp=nmt4&tl=en&u=https://github.com/magos-linux/magos-linux/wiki/%25D0%2593%25D0%25BB%25D0%25B0%25D0%25B2%25D0%25BD%25D0%25B0%25D1%258F-%25D1%2581%25D1%2582%25D1%2580%25D0%25B0%25D0%25BD%25D0%25B8%25D1%2586%25D0%25B0)

### How to make MagOS-Linux with English on default

1. delete these files and folders:

      boot/grub/grub_ru.cfg  
      boot/grub4dos/local  
      boot/syslinux/local  
      boot/magos/linux/ru_RU.UTF-8  
      boot/magos/windows/ru.nls  

2. edit files

      EFI/BOOT/grub.cfg  
      MagOS-Data/MagOS.ini (sections clock, keyboard, i18n)  

### How to add your native language in MagOS-Linux on default

1. please remove and edit files to setup your locale as described in section above

2. download your native language module from [our server](http://magos.sibsau.ru/repository/modules/2016.64/optional/international/) and place it to MagOS/modules or to MagOS-Data/modules

3. change lang=en to lang=_your_locale_ parameter in this file: boot/grub4dos/menu.lst
