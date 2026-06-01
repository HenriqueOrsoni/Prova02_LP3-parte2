package br.edu.senac.produtoservice.config;

import ch.vorburger.mariadb4j.DB;
import ch.vorburger.mariadb4j.springframework.MariaDB4jSpringService;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Primary;
import org.springframework.core.io.ClassPathResource;

import javax.sql.DataSource;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.Statement;

@Configuration
public class EmbeddedMariaDbConfig {

    @Bean
    public MariaDB4jSpringService mariaDB4jSpringService() {
        MariaDB4jSpringService service = new MariaDB4jSpringService();
        service.getConfiguration().setPort(3306);
        return service;
    }

    @Bean
    @Primary
    public DataSource dataSource(MariaDB4jSpringService mariaDB4jSpringService) throws Exception {
        DB db = mariaDB4jSpringService.getDB();
        
        // Garante a criação do banco de dados
        db.createDB("testespring");

        // Criamos a DataSource principal com as credenciais oficiais da apostila.
        // O MariaDB4j inicia por padrão com '--skip-grant-tables', o que permite conectar com 
        // qualquer usuário e senha. Assim, o login 'root' e senha 'mysql4@11' funcionarão out-of-the-box.
        com.mysql.cj.jdbc.MysqlDataSource mysqlDataSource = new com.mysql.cj.jdbc.MysqlDataSource();
        mysqlDataSource.setUrl("jdbc:mysql://localhost:3306/testespring?allowMultiQueries=true");
        mysqlDataSource.setUser("root");
        mysqlDataSource.setPassword("mysql4@11");
        DataSource dataSource = mysqlDataSource;

        // Carrega e executa o script_banco.sql contendo tabelas e stored procedures
        try {
            ClassPathResource resource = new ClassPathResource("script_banco.sql");
            
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(resource.getInputStream(), StandardCharsets.UTF_8));
                 Connection conn = dataSource.getConnection(); 
                 Statement stmt = conn.createStatement()) {
                
                StringBuilder sb = new StringBuilder();
                String line;
                boolean insideProcedure = false;
                
                while ((line = reader.readLine()) != null) {
                    String trimmed = line.trim();
                    
                    // Ignora comentários e as linhas de delimitador do MySQL CLI
                    if (trimmed.startsWith("--") || trimmed.toLowerCase().startsWith("delimiter")) {
                        continue;
                    }
                    
                    sb.append(line).append("\n");
                    
                    if (trimmed.toLowerCase().contains("create procedure")) {
                        insideProcedure = true;
                    }
                    
                    if (insideProcedure) {
                        // Procedures terminam com $$
                        if (trimmed.endsWith("$$") || trimmed.contains("$$")) {
                            String sql = sb.toString().replace("$$", "").trim();
                            if (!sql.isEmpty()) {
                                stmt.execute(sql);
                            }
                            sb.setLength(0);
                            insideProcedure = false;
                        }
                    } else {
                        // Instruções SQL normais terminam com ponto e vírgula
                        if (trimmed.endsWith(";")) {
                            String sql = sb.toString().trim();
                            if (!sql.isEmpty()) {
                                stmt.execute(sql);
                            }
                            sb.setLength(0);
                        }
                    }
                }
                
                // Executa qualquer instrução restante no buffer
                String remaining = sb.toString().trim();
                if (!remaining.isEmpty()) {
                    stmt.execute(remaining);
                }
                
                System.out.println("Embedded MariaDB: script_banco.sql executed and database initialized successfully!");
            }
        } catch (Exception e) {
            System.err.println("Embedded MariaDB: Error while running script_banco.sql: " + e.getMessage());
            e.printStackTrace();
        }

        return dataSource;
    }
}
