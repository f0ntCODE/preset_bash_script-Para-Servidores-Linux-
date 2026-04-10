#!/bin/bash

echo "|***INICIALIZANDO CONFIGURAÇÃO PRÉ-DETERMINADA PARA INFRAESTRUTURA***|"

echo -e "|==CRIANDO DIRETÓRIOS...==|\n \n"
mkdir /publico /adm /ven /sec #criando diretórios na raiz

#criação de grupos

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo -e "\n|==CRIANDO USUÁRIOS PADRÃO...==|\n\n"

#criação de usuarios e tribuição em seus próprios grupos
#adm
useradd carlos -c "Carlos Adriano" -s /bin/bash -m -G GRP_ADM -p $(openssl passwd -6 Senha123)
passwd -x 10 carlos

useradd maria -c "Maria Menezes" -s /bin/bash -m -G GRP_ADM -p $(openssl passwd -6 Senha123)
passwd -x 10 maria

useradd joao -c "Joao Gustavo" -s /bin/bash -m -G GRP_ADM -p $(openssl passwd -6 Senha123)
passwd -x 10 joao

#ven

useradd debora -c "Debora Azevedo" -s /bin/bash -m -G GRP_VEN -p $(openssl passwd -6 Senha123)
passwd -x 10 debora

useradd sebastiana -c "Sebastiana Oliveira" -s /bin/bash -m -G GRP_VEN -p $(openssl passwd -6 Senha123)
passwd -x 10 sebastiana

useradd roberto -c "Roberto Caetano" -s /bin/bash -m -G GRP_VEN -p $(openssl passwd -6 Senha123)
passwd -x 10 roberto

#sec

useradd josefina -c "Josefina Lavrov" -s /bin/bash -m -G GRP_SEC -p $(openssl passwd -6 Senha123)
passwd -x 10 josefina

useradd rogerio -c "Rogerio Correia" -s /bin/bash -m -G GRP_SEC -p $(openssl passwd -6 Senha123)
passwd -x 10 rogerio

useradd amanda -c "Amanda Salah" -s /bin/bash -m -G GRP_SEC -p $(openssl passwd -6 Senha123)
passwd -x 10 amanda

echo -e "\n|==ATRIBUINDO PERMISSÕES AOS USUÁRIOS...==|\n\n"
#controle de permissões

chmod 777 /publico
chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 770 /adm /ven /sec

echo -e "\n|==CONCLUÍDO==|\n\n"

echo "            *"
echo " *        *"
echo "  *     *"
echo "   *  *"
echo -e "    *\n"
