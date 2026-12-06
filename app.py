
from flask import Flask, jsonify, request
import mysql.connector
from mysql.connector import Error, IntegrityError
from config import DB_CONFIG

app = Flask(__name__)


# CONEXION A MYSQL
def obtener_conexion():
    return mysql.connector.connect(**DB_CONFIG)


# RUTA PRINCIPAL
@app.route('/', methods=['GET'])
def inicio():
    return jsonify({
        'mensaje': 'API REST Delgado Abogados funcionando'
    }), 200


# PROBAR CONEXION
@app.route('/api/conexion', methods=['GET'])
def probar_conexion():
    conexion = None

    try:
        conexion = obtener_conexion()

        return jsonify({
            'mensaje': 'Conexion exitosa con MySQL',
            'base_datos': 'delgado_abogados'
        }), 200

    except Error as error:
        return jsonify({'error': str(error)}), 500

    finally:
        if conexion and conexion.is_connected():
            conexion.close()


# CONSULTAR TODOS LOS EXPEDIENTES
@app.route('/api/expedientes', methods=['GET'])
def consultar_expedientes():
    conexion = None
    cursor = None

    try:
        conexion = obtener_conexion()
        cursor = conexion.cursor(dictionary=True)

        cursor.execute("""
            SELECT * FROM vista_expedientes_completos
        """)

        expedientes = cursor.fetchall()

        return jsonify(expedientes), 200

    except Error as error:
        return jsonify({'error': str(error)}), 500

    finally:
        if cursor:
            cursor.close()
        if conexion and conexion.is_connected():
            conexion.close()


# CONSULTAR UN EXPEDIENTE POR ID
@app.route('/api/expedientes/<int:id>', methods=['GET'])
def consultar_expediente(id):
    conexion = None
    cursor = None

    try:
        conexion = obtener_conexion()
        cursor = conexion.cursor(dictionary=True)

        cursor.execute("""
            SELECT * FROM expedientes
            WHERE id_expediente = %s
        """, (id,))

        expediente = cursor.fetchone()

        if not expediente:
            return jsonify({
                'mensaje': 'Expediente no encontrado'
            }), 404

        return jsonify(expediente), 200

    except Error as error:
        return jsonify({'error': str(error)}), 500

    finally:
        if cursor:
            cursor.close()
        if conexion and conexion.is_connected():
            conexion.close()


# CREAR UN NUEVO EXPEDIENTE
@app.route('/api/expedientes', methods=['POST'])
def crear_expediente():
    conexion = None
    cursor = None

    datos = request.get_json(silent=True)

    if not datos:
        return jsonify({
            'error': 'Debe enviar los datos en formato JSON'
        }), 400

    campos = [
        'codigo_expediente',
        'conductor',
        'numero_caso',
        'id_aseguradora',
        'id_abogado',
        'id_tipo',
        'id_juzgado',
        'fecha_inicio'
    ]

    faltantes = [
        campo for campo in campos
        if campo not in datos or datos[campo] in (None, '')
    ]

    if faltantes:
        return jsonify({
            'error': 'Faltan campos obligatorios',
            'campos': faltantes
        }), 400

    try:
        conexion = obtener_conexion()
        cursor = conexion.cursor()

        sql = """
            INSERT INTO expedientes (
                codigo_expediente,
                conductor,
                numero_caso,
                id_aseguradora,
                id_abogado,
                id_tipo,
                id_juzgado,
                fecha_inicio,
                fecha_finalizacion,
                formato,
                estado
            )
            VALUES (
                %s, %s, %s, %s, %s, %s,
                %s, %s, %s, %s, %s
            )
        """

        valores = (
            datos['codigo_expediente'],
            datos['conductor'],
            datos['numero_caso'],
            datos['id_aseguradora'],
            datos['id_abogado'],
            datos['id_tipo'],
            datos['id_juzgado'],
            datos['fecha_inicio'],
            datos.get('fecha_finalizacion'),
            datos.get('formato'),
            datos.get('estado', 'Pendiente')
        )

        cursor.execute(sql, valores)
        conexion.commit()

        return jsonify({
            'mensaje': 'Expediente creado correctamente',
            'id_expediente': cursor.lastrowid
        }), 201

    except IntegrityError as error:
        if conexion:
            conexion.rollback()

        return jsonify({
            'error': 'Codigo duplicado o referencia inexistente',
            'detalle': str(error)
        }), 409

    except Error as error:
        if conexion:
            conexion.rollback()

        return jsonify({'error': str(error)}), 500

    finally:
        if cursor:
            cursor.close()
        if conexion and conexion.is_connected():
            conexion.close()



# ACTUALIZAR UN EXPEDIENTE
@app.route('/api/expedientes/<int:id>', methods=['PUT'])
def actualizar_expediente(id):
    conexion = None
    cursor = None
    try:
        datos = request.get_json(silent=True)

        if not datos:
            return jsonify({'error': 'No se recibieron datos'}), 400

        conexion = obtener_conexion()
        cursor = conexion.cursor()

        sql = """
            UPDATE expedientes
            SET codigo_expediente = %s,
                conductor = %s,
                numero_caso = %s,
                id_aseguradora = %s,
                id_abogado = %s,
                id_tipo = %s,
                id_juzgado = %s,
                fecha_inicio = %s,
                formato = %s,
                estado = %s
            WHERE id_expediente = %s
        """

        valores = (
            datos['codigo_expediente'],
            datos['conductor'],
            datos['numero_caso'],
            datos['id_aseguradora'],
            datos['id_abogado'],
            datos['id_tipo'],
            datos['id_juzgado'],
            datos['fecha_inicio'],
            datos.get('formato'),
            datos['estado'],
            id
        )

        cursor.execute(sql, valores)

        if cursor.rowcount == 0:
            return jsonify({'error': 'Expediente no encontrado o sin cambios'}), 404

        conexion.commit()

        return jsonify({
            'mensaje': 'Expediente actualizado correctamente'
        }), 200

    except Exception as error:
        if conexion and conexion.is_connected():
            conexion.rollback()
        return jsonify({'error': str(error)}), 500

    finally:
        if cursor:
            cursor.close()
        if conexion and conexion.is_connected():
            conexion.close()


# ELIMINAR UN EXPEDIENTE
@app.route('/api/expedientes/<int:id>', methods=['DELETE'])
def eliminar_expediente(id):
    conexion = None
    cursor = None

    try:
        conexion = obtener_conexion()
        cursor = conexion.cursor()

        sql = "DELETE FROM expedientes WHERE id_expediente = %s"
        cursor.execute(sql, (id,))

        if cursor.rowcount == 0:
            return jsonify({'error': 'Expediente no encontrado'}), 404

        conexion.commit()

        return jsonify({
            'mensaje': 'Expediente eliminado correctamente'
        }), 200

    except Exception as error:
        if conexion and conexion.is_connected():
            conexion.rollback()
        return jsonify({'error': str(error)}), 500

    finally:
        if cursor:
            cursor.close()
        if conexion and conexion.is_connected():
            conexion.close()

            
if __name__ == '__main__':
    app.run(debug=True)

