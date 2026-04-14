const mysql = require('mysql2/promise');
const { exec } = require('child_process');
const util = require('util');
const execPromise = util.promisify(exec);
const fs = require('fs').promises;
const ARQUIVO_BACKUP = 'backup_escola.sql';
require('dotenv').config();
const mysqldump = require('mysqldump');

// CONFIGURAÇÃO DE CONEXAO
// CONFIGURAR O ENV ANTES DE USAR NATAN
async function conectar() {
        
        const conn = await mysql.createConnection({
            "host": process.env.DB_HOST,
            "port": process.env.DB_PORT,
            "database": process.env.DB_NAME,
            "user": process.env.DB_USER,
            "password": process.env.DB_PASSWORD,
             multipleStatements: true,
            
        });
        return conn;

    }

//CONSULTAS

async function listarAlunos(conn) {
    console.log('\n--- Lista de Alunos ---');
    const [linhas] = await conn.execute('SELECT id_aluno, nome, email, sexo FROM ALUNOS');
    linhas.forEach(linha => {
        console.log(`[${linha.id_aluno}] Nome: ${linha.nome} | Email: ${linha.email}`);
    });
}

async function listarDisciplinas(conn) {
    console.log('\n--- Lista de Disciplinas ---');
    const [linhas] = await conn.execute('SELECT id_disciplina, nomeDisciplina FROM DISCIPLINA');
    linhas.forEach(linha => {
        console.log(`[${linha.id_disciplina}] Disciplina: ${linha.nomeDisciplina}`);
    });
}

async function listarMatriculasSemestre(conn, semestre) {
    console.log(`\n--- Matrículas do Semestre: ${semestre} ---`);
    const query = `
        SELECT m.id_matricula, a.nome, c.nome_curso, m.data_matricula 
        FROM MATRICULAS m
        JOIN ALUNOS a ON m.id_aluno = a.id_aluno
        JOIN CURSOS c ON m.id_curso = c.id_curso
        WHERE m.semestre = ?;
    `;
    const [linhas] = await conn.execute(query, [semestre]);
    linhas.forEach(linha => {
        // Formatando a data apenas para exibiçao
        const dataFormatada = linha.data_matricula.toISOString().split('T')[0];
        console.log(`Matrícula ${linha.id_matricula}: ${linha.nome} -> ${linha.nome_curso} em ${dataFormatada}`);
    });
}

async function consultarMatriculasAluno(conn, id_aluno) {
    console.log(`\n--- Matrículas do Aluno ID: ${id_aluno} ---`);
    const query = `
        SELECT m.semestre, c.nome_curso, m.data_matricula 
        FROM MATRICULAS m
        JOIN CURSOS c ON m.id_curso = c.id_curso
        WHERE m.id_aluno = ?;
    `;
    const [linhas] = await conn.execute(query, [id_aluno]);
    
    if (linhas.length === 0) {
        console.log('Nenhuma matrícula encontrada para este aluno.');
    } else {
        linhas.forEach(linha => {
            const dataFormatada = linha.data_matricula.toISOString().split('T')[0];
            console.log(`Semestre ${linha.semestre} | Curso: ${linha.nome_curso} | Data: ${dataFormatada}`);
        });
    }
 
}




//  TRANSAÇAO MATRICULA (COMMIT / ROLLBACK / FOR UPDATE)

async function matricularAluno(conn, id_aluno, id_curso, semestre) {
    console.log(`\n--- Iniciando Transação de Matrícula (Aluno: ${id_aluno}, Curso: ${id_curso}) ---`);
    
    try {
        // Desabilita o autocommit e inicia a transação manualmente
        await conn.beginTransaction();

        //  Verifica se o aluno existe
        const [alunos] = await conn.execute('SELECT id_aluno FROM ALUNOS WHERE id_aluno = ?', [id_aluno]);
        if (alunos.length === 0) {
            throw new Error(`O Aluno com ID ${id_aluno} não existe.`);
        }

        //  Trava a linha do curso (FOR UPDATE) e checa vagas
        const [cursos] = await conn.execute('SELECT vagas FROM CURSOS WHERE id_curso = ? FOR UPDATE', [id_curso]);
        if (cursos.length === 0) throw new Error(`Curso ${id_curso} não existe.`);
        if (cursos[0].vagas <= 0) throw new Error(`Sem vagas no curso ${id_curso}.`);


        //  Deduz a vaga do curso
        await conn.execute('UPDATE CURSOS SET vagas = vagas - 1 WHERE id_curso = ?', [id_curso]);

        //  Insere a matricula em MATRICULAS
        const dataAtual = new Date().toISOString().split('T')[0]; 
        
        const queryInsert = `
            INSERT INTO MATRICULAS (id_aluno, id_curso, data_matricula, semestre) 
            VALUES (?, ?, ?, ?)
        `;
        await conn.execute(queryInsert, [id_aluno, id_curso, dataAtual, semestre]);

        //  Confirma a transação com COMMIT
        await conn.commit();
        console.log('Sucesso! Matrícula inserida e Commit realizado.');

    } catch (error) {
        // Se der erro em qualquer passo acima desfaz tudo
        await conn.rollback();
        console.log(`Transação cancelada (Rollback). Detalhes: ${error.message}`);
    }
}





// TRANSAÇAO  CANCELAMENTO DE MATRICULA

async function cancelarMatricula(conn, id_matricula) {
    console.log(`\n--- Iniciando Transação de Cancelamento (Matrícula ID: ${id_matricula}) ---`);
    
    try {
        // Inicia a transaçao manualmente
        await conn.beginTransaction();

        //  Localizar a matrícula do aluno
        const [matriculas] = await conn.execute(
            'SELECT id_matricula FROM MATRICULAS WHERE id_matricula = ?', 
            [id_matricula]
        );
        
        // Verifica se a matricula retornou algum resultado
        if (matriculas.length === 0) {
            // Se não existir, forçamos um erro para cair no catch e fazer o rollback
            throw new Error(`A matrícula com ID ${id_matricula} não foi encontrada.`);
        }

        //  Remover a matricula
        await conn.execute(
            'DELETE FROM MATRICULAS WHERE id_matricula = ?', 
            [id_matricula]
        );

        // Confirmar a operaçao com commit
        await conn.commit();
        console.log(`Sucesso! Matrícula ${id_matricula} removida e Commit realizado.`);

    } catch (error) {
        // Se a matrícula nao existir ou ocorrer qualquer erro no banco desfaz tudo
        await conn.rollback();
        console.log(`Transação desfeita (Rollback). Detalhes: ${error.message}`);
    }
}





// FUNÇÃO DE BACKUP
//Usa a bib dumpToFile pois se fosse usar o comando no prompt tinha que passar o caminho
async function fazerBackup() {
    console.log('\n--- Iniciando Backup ---');
    
    try {
        await mysqldump({
            connection: {
                host: process.env.DB_HOST,
                user: process.env.DB_USER,
                password: process.env.DB_PASSWORD,
                database: process.env.DB_NAME,
            },
            dumpToFile: ARQUIVO_BACKUP,
        });
        console.log(`Sucesso! Backup salvo no arquivo: ${ARQUIVO_BACKUP}`);
    } catch (error) {
        console.error(`Erro ao gerar o backup: ${error.message}`);
    }
}


// FUNÇÃO DE RESTAURAÇÃO  
async function restaurarBackup(conn) {
    console.log('\n--- Iniciando Restauração ---');
    
    try {
        const dbName = process.env.DB_NAME;

        // Limpa o banco atual
        console.log(`Limpando todos os dados do banco '${dbName}'...`);
        await conn.query(`DROP DATABASE IF EXISTS \`${dbName}\`;`);
        await conn.query(`CREATE DATABASE \`${dbName}\`;`);
        await conn.query(`USE \`${dbName}\`;`);

        //  Le o arquivo
        console.log('Lendo o arquivo de backup...');
        const scriptSQL = await fs.readFile(ARQUIVO_BACKUP, 'utf8');

        console.log('Injetando os dados restaurados...');
        await conn.query('SET FOREIGN_KEY_CHECKS = 0;');

        // Divide o arquivo em um array de comandos 
        const comandos = scriptSQL.split(/;\s*[\r\n]+/).filter(cmd => cmd.trim() !== '');

        // Executa cada comando individualmente
        for (const comando of comandos) {
            // Remove apenas linhas de comentários q nao sao necessarias 
            const comandoLimpo = comando.replace(/^(#|--).*$/gm, '').trim();
            
            if (comandoLimpo) {
                await conn.query(comandoLimpo);
            }
        }

        await conn.query('SET FOREIGN_KEY_CHECKS = 1;');

        console.log(`Sucesso! Banco de dados restaurado a partir de: ${ARQUIVO_BACKUP}`);
    } catch (error) {
        console.error(`Erro ao restaurar o backup: ${error.message}`);
    }
}




// EXECUCAO PRINCIPAL

const readline = require('readline');

function pergunta(rl, texto) {
    return new Promise(resolve => rl.question(texto, resolve));
}

async function main() {
    const conexao = await conectar();
    const rl = readline.createInterface({ input: process.stdin, output: process.stdout });

    let sair = false;

    while (!sair) {
        console.log('\n=============================');
        console.log('       MENU PRINCIPAL        ');
        console.log('=============================');
        console.log('1. Listar Alunos');
        console.log('2. Listar Disciplinas');
        console.log('3. Listar Matrículas por Semestre');
        console.log('4. Consultar Matrículas de um Aluno');
        console.log('5. Matricular Aluno');
        console.log('6. Cancelar Matrícula');
        console.log('7. Fazer Backup');
        console.log('8. Restaurar Backup');
        console.log('0. Sair');
        console.log('-----------------------------');

        const opcao = await pergunta(rl, 'Escolha uma opção: ');

        switch (opcao.trim()) {
            case '1':
                await listarAlunos(conexao);
                break;

            case '2':
                await listarDisciplinas(conexao);
                break;

            case '3': {
                const semestre = await pergunta(rl, 'Digite o semestre (ex: 2026.1): ');
                await listarMatriculasSemestre(conexao, semestre.trim());
                break;
            }

            case '4': {
                const idAluno = await pergunta(rl, 'Digite o ID do aluno: ');
                await consultarMatriculasAluno(conexao, parseInt(idAluno));
                break;
            }

            case '5': {
                const idAluno = await pergunta(rl, 'ID do aluno: ');
                const idCurso = await pergunta(rl, 'ID do curso: ');
                const semestre = await pergunta(rl, 'Semestre (ex: 2026.1): ');
                await matricularAluno(conexao, parseInt(idAluno), parseInt(idCurso), semestre.trim());
                break;
            }

            case '6': {
                const idMatricula = await pergunta(rl, 'ID da matrícula a cancelar: ');
                await cancelarMatricula(conexao, parseInt(idMatricula));
                break;
            }

            case '7':
                await fazerBackup();
                break;

            case '8':
                await restaurarBackup(conexao);
                break;

            case '0':
                sair = true;
                break;

            default:
                console.log('Opção inválida. Tente novamente.');
        }
    }

    rl.close();
    await conexao.end();
    console.log('\nConexão encerrada.');
}

main();