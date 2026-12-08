import mysql.connector
from flask import Flask, render_template, request, redirect

app = Flask(__name__)

conexao = mysql.connector.connect(
    host="localhost",
    port=3306,
    user="",
    password="",
    database="sistema_ambiental"
)

cursor = conexao.cursor()

cursor.execute("SELECT 1")

print(cursor.fetchone())

@app.route("/")
def inicio():

    cursor = conexao.cursor(dictionary=True)

    cursor.execute("""
        SELECT *
        FROM unidade_conservacao
    """)

    unidades = cursor.fetchall()

    return render_template(
        "index.html",
        unidades=unidades
    )

@app.route("/unidade/<int:id_unidade>")
def detalhes(id_unidade):

    cursor = conexao.cursor(dictionary=True)

    cursor.execute("""
    SELECT
        uc.*,
        i.nome_inst,
        i.estado,
        i.esfera

    FROM unidade_conservacao uc

    JOIN instituicao i
        ON uc.inst_id = i.id_inst

    WHERE uc.id_unidade = %s
""", (id_unidade,))

    unidade = cursor.fetchone()

    cursor.execute("""
    SELECT m.nome_municipio

    FROM municipio m

    JOIN unidade_municipio um
        ON m.id_municipio = um.id_municipio

    WHERE um.id_unidade = %s

    ORDER BY m.nome_municipio
""", (id_unidade,))
    
    municipios = cursor.fetchall()

    cursor.execute("""
    SELECT *
    FROM comunicacao
    WHERE uc_ref = %s
    ORDER BY data_hora DESC
""", (id_unidade,))
    
    comunicacoes = cursor.fetchall()

    print(unidade)

    return render_template(
        "detalhes.html",
        unidade=unidade,
        municipios=municipios,
        comunicacoes=comunicacoes
    )

@app.route(
    "/unidade/<int:id_unidade>/comunicar",
    methods=["GET", "POST"]
)
def formulario(id_unidade):
    
    if request.method == "POST":

        titulo = request.form["titulo"]
        email = request.form["email"]
        descricao = request.form["descricao"]

        cursor = conexao.cursor()

        cursor.execute("""
            INSERT INTO comunicacao
            (
                titulo,
                descricao,
                data_hora,
                email_comunicante,
                uc_ref,
                status_msg
             )
             VALUES
             (
                %s,
                %s,
                NOW(),
                %s,
                %s,
                0
             )
            """,
             (
                titulo,
                descricao,
                email,
                id_unidade
            )
        )

        conexao.commit()

        return redirect(f"/unidade/{id_unidade}")

    cursor = conexao.cursor(dictionary=True)
    
    cursor.execute("""
        SELECT *
        FROM unidade_conservacao
        WHERE id_unidade = %s
    """, (id_unidade,))

    unidade = cursor.fetchone()

    return render_template(
        "comunicar.html",
        unidade=unidade
    )

if __name__ == "__main__":
    app.run(debug=True)