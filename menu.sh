#!/usr/bin/bash
function empaquetaycomprimeFicherosProyecto()
{
  cd /home/$USER/formulariocitas
  tar cvzf  /home/$USER/formulariocitas.tar.gz app.py script.sql  .env requirements.txt templates/* # Tiene que estar en ese directorio la carpeta de formulario citas y crea un tar
}
function eliminarMySQL()
{
#Para el servicio
sudo systemctl stop mysql.service
#Elimina los paquetes +ficheros de configuración + datos
sudo apt purge mysql-server mysql-client mysql-common mysql-server-core-* mysql-client-core-*
#servidor MySQL se desinstale completamente sin dejar archivos de residuos.
sudo apt autoremove
#Limpia la cache
sudo apt autoclean
#Para cerciorarnos de que queda todo limpio:
#Eliminar los directorios de datos de MySQL:
sudo rm -rf /var/lib/mysql
#Eliminar los archivos de configuración de MySQL:
sudo rm -rf /etc/mysql/
#Eliminar los logs
sudo rm -rf /var/log/mysql
}

function crearNuevaUbicacion()
{
    if [ -d /var/www/formulariocitas ]
    then
        echo -e "Borrando el contenido del direcctorio...\n"
        sudo rm -rf /var/www/formulariocitas
    fi
    echo "Creando directorio..."
    sudo mkdir -p /var/www/formulariocitas
    echo "Cambiando permisos del directorio..."
    sudo chown -R $USER:$USER /var/www/formulariocitas
    echo ""
    read -p "PULSA ENTER PARA CONTINUAR..."
}


function copiarFicherosProyectoNuevaUbicacion()
{
	if [ -d /home/$USER/formulariocitas.tar.gz ]
	then
		cd /var/www/formulariocitas
		sudo tar xvzf /home/$USER/formulariocitas.tar.gz
	fi
}

function instalarMySQL()
{
aux=$(sudo dpkg -s mysql -server | grep "Status: install ok installed")
if [ -z "$aux"]
then
    sudo apt update
    sudo apt install mysql-server
    sudo systemctl start mysql.service
    sudo systemctl status mysql.service
else
        echo -e "mysql-server ya está instalado"
fi
}

function crearusuariobasesdedatos()
{
	touch $HOME/crearusuariobd.sql
	echo "CREATE USER 'lsi'@'localhost' IDENTIFIED BY 'Lsi@123456789';" >> $HOME/crearusuariobd.sql
	echo "GRANT CREATE, ALTER, DROP, INSERT, UPDATE, INDEX, DELETE, SELECT, REFERENCES, RELOAD on *.* TO 'lsi'@'localhost' WITH GRANT OPTION;" >> $HOME/crearusuariobd.sql
	echo "FLUSH PRIVILEGES;" >> $HOME/crearusuariobd.sql
	sudo mysql < $HOME/crearusuariobd.sql

}

function crearbasededatos()
{
	sudo mysql < /var/www/formulariocitas/script.sql
}

function ejecutarEntornoVirtual()
{

	sudo apt update
	sudo apt install python3-pip
	sudo apt install python3-dev
	sudo apt install build-essential
	sudo apt install libssl-dev
	sudo apt install libffi-dev
	sudo apt install python3-setuptools
	sudo apt install python3-venv
	cd /var/www/formulariocitas
	python3 -m venv venv
	source venv/bin/activate
}

function instalarLibreriasEntornoVirtual()
{
	cd /var/www/formulariocitas
	source venv/bin/activate
	sudo apt upgrade python3-pip
	pip install -r requirements.txt

}


function probandotodoconservidordedesarrollodeflask()
{
	cd /var/www/formulariocitas
	source venv/bin/activate
	pip install flask

	python3 app.py # arreglar otro dia porque pone que falta el modulo mysql
}

function instalarNGINX()
{
aux=$(sudo dpkg -s nginx -server | grep "Status: install ok installed")
if [ -z "$aux"]
then
    sudo apt update
    sudo apt install nginx
else
        echo -e "nginx ya está instalado"
fi

}

function salirMenu()
{
echo "Fin del Programa"
}
### Main ###
opcionmenuppal=0
while test $opcionmenuppal -ne 26
do
    #Muestra el menu
    echo -e "0 Empaqueta y comprime los ficheros clave del proyecto"
    echo -e "1 Eliminar la instalación de mysql\n"
    echo -e "2 Crea la nueva ubicación \n"
echo -e "3 \n"
echo -e "4 \n"
echo -e "5 \n"
echo -e "6 \n"
echo -e "7 \n"
echo -e "8 \n"
echo -e "9 \n"
echo -e "10 \n"
echo -e "11 \n"
echo -e "12 \n"
echo -e "13 \n"
echo -e "14 \n"
echo -e "15 \n"
echo -e "16 \n"
echo -e "17 \n"
echo -e "17 \n"
echo -e "18 \n"
echo -e "20 \n"
echo -e "21 \n"
echo -e "22 \n"
echo -e "23 \n"
echo -e "23 \n"
echo -e "25 \n"
    echo -e "26 salir del Menu \n"
    	read -p "Elige una opcion:" opcionmenuppal
    case $opcionmenuppal in
        	0) empaquetaycomprimeFicherosProyecto;;
        	1) eliminarMySQL;;
        	2) crearNuevaUbicacion;;
        	3) copiarFicherosProyectoNuevaUbicacion;;
        	4) instalarMySQL;;
        	5) crearusuariobasesdedatos;;
        	6) crearbasededatos;;
        	7)ejecutarEntornoVirtual;;
        	8) instalarLibreriasEntornoVirtual;;
        	9)probandotodoconservidordedesarrollodeflask;;
        	10)instalarNGINX;;
        	11);;
        	12);;
        	13);;
        	14);;
        	15);;
        	16);;
        	17);;
        	18);;
        	19);;
        	20);;
        	21);;
        	22);;
        	23);;
        	24);;
        	25);;


   	 26) salirMenu;;
   	 *) ;;
    esac
done
exit 0

