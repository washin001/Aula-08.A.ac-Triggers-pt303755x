-- Questão 01: Trigger lost_credits
-- Atualiza os créditos totais do aluno quando um curso é removido

CREATE TRIGGER dbo.lost_credits
ON dbo.aluno_curso
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;
    
    UPDATE a
    SET a.creditos_totais = a.creditos_totais - c.creditos_curso
    FROM dbo.aluno a
    INNER JOIN deleted d ON a.id_aluno = d.id_aluno
    INNER JOIN dbo.curso c ON d.id_curso = c.id_curso;
END;
GO
