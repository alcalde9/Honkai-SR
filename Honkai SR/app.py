from flask import Flask, render_template

app = Flask(__name__)

#código

import mysql.connector 
# Conexión a la base de datos
conexion = mysql.connector.connect(
host="localhost",
user="root",
password="root",
database="base_de_datos_hsr"
)
cursor = conexion.cursor()

def listar_clientes(): #query de consulta de datos
query = "SELECT * FROM review"
cursor.execute(query)
reviews = cursor.fetchall()

def agregar_reseña(reseña, puntuacion): #query para agregar datos
query = "INSERT INTO review (reseña, puntuacion) VALUES (%s, %s)"
cursor.execute(query, (reseña, puntuacion))
conexion.commit()
print("Reseña agregada")

@app.route('/personaje') #integración a flask
def productos():
query = "SELECT * FROM review"
cursor.execute(query)
reviews = cursor.fetchall()
return render_template('personaje.html',reviews=reviews)

name="honkaistarrail"

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/inicar_sesion')
def iniciar_sesion():
    return render_template('inicio_sesion.html')

@app.route('/perfil')
def perfil():
    return render_template('perfil.html')

@app.route('/catalogo_de_personajes')
def catalogo_de_personajes():
    return render_template('catalogo_de_personajes.html')

@app.route('/personaje')
def personaje():
    return render_template('personaje.html')

@app.route('/buscador_de_reseñas')
def buscador_de_reseñas():
    return render_template('buscador_de_reseñas.html')

@app.route('/buscador_de_usuarios')
def buscador_de_usuarios():
    return render_template('buscador_de_usuarios.html')

@app.route('/perfil_de_usuario')
def perfil_de_usuario():
    return render_template('perfil_de_usuario.html')



if __name__ =='__main__':
    app.run(debug=True)
