#!/bin/bash

function addpage()
{
   FNAME="$1"
   NAME=$(echo "$FNAME"| sed s/[.]md$//)
   echo "<hr><a name=\"$NAME\"><p><a href=\"#%D0%93%D0%BB%D0%B0%D0%B2%D0%BD%D0%B0%D1%8F-%D1%81%D1%82%D1%80%D0%B0%D0%BD%D0%B8%D1%86%D0%B0\">В начало</a></p><h1>$(echo $NAME| tr "-" " ")</h1>" >>$TMPF/index.html
   markdown_py -e utf-8 -o html "$FNAME" >>$TMPF/index.html
   echo >>$TMPF/index.html
   rm -f "$FNAME"
}

[ -x /usr/bin/markdown_py ] || urpmi python-markdown
MYPATH=$(readlink -f "$0")
MYPATH=$(dirname "$MYPATH")
TMPF=/tmp/magos_wiki_1

cd $MYPATH
git pull

rm -fr $TMPF
mkdir -p $TMPF/in $TMPF/in2
cp *.md $TMPF/in
if [ -d ../uird ] ;then
   cd ../uird
   git pull
   cp README.md $TMPF/in/UIRD.md
fi
cd $TMPF/in
mv История.md ../in2
mv _Footer.md ../in2
echo "<!DOCTYPE html><title MagOS wiki></title><meta charset=utf-8><html><body><p>v.$(date +%Y-%m-%d)</p>" >$TMPF/index.html

# Вначале упорядоченные
for a in Home.md Главная-страница.md Скачать.md Установка.md Сохранение-данных.md Параметры-загрузки.md UIRD.md Модули.md Структура.md ;do
   [ -f "$a" ] && addpage "$a"
done
# Потом все остальные
for a in *.md ;do
   addpage "$a"
done
# Напоследок историю
cd ../in2
for a in История.md ;do
   addpage "$a"
done
[ -f _Footer.md ] && markdown_py -e utf-8 -o html _Footer.md >>$TMPF/index.html && rm -f _Footer.md

sed -i s=https://github.com/magos-linux/magos-linux/wiki/=\\#= $TMPF/index.html

echo "</body></html>" >> $TMPF/index.html

cd $MYPATH
mv -f $TMPF/index.html index.html
rmdir $TMPF/in $TMPF/in2 $TMPF
