#!/bin/bash

echo "Iniciando a criação de estrutura de pastas, grupos e usuários!!"

mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

useradd carlos -c "Carlos Silva" -m -s /bin/bash -G GRP_ADM -p $(openssl passwd -6 Senha123)
passwd carlos -e

useradd maria -c "Maria Antonia" -m -s /bin/bash -G GRP_ADM -p $(openssl passwd -6 Senha123)
passwd maria -e

useradd joao -c "Joao Andrade" -m -s /bin/bash -G GRP_ADM -p $(openssl passwd -6 Senha123)
passwd joao -e

useradd debora -c "Debora Santos" -m -s /bin/bash -G GRP_VEN -p $(openssl passwd -6 Senha123)
passwd debora -e

useradd sebastiana -c "Sebastiana Ventura" -m -s /bin/bash -G GRP_VEN -p $(openssl passwd -6 Senha123)
passwd sebastiana -e

useradd roberto -c "Roberto Dinamite" -m -s /bin/bash -G GRP_VEN -p $(openssl passwd -6 Senha123)
passwd roberto -e

useradd josefina -c "Josefina Fines" -m -s /bin/bash -G GRP_SEC -p $(openssl passwd -6 Senha123)
passwd josefina -e

useradd amanda -c "Amanda Correa" -m -s /bin/bash -G GRP_SEC -p $(openssl passwd -6 Senha123)
passwd amanda -e

useradd rogerio -c "Rogerio Freitas" -m -s /bin/bash -G GRP_SEC -p $(openssl passwd -6 Senha123)
passwd rogerio -e

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 777 /publico
chmod 770 /adm
chmod 770 /ven
chmod 770 /sec

