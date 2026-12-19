package com.nibbling.server.config;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.core.io.Resource;
import org.springframework.core.io.support.PathMatchingResourcePatternResolver;
import org.springframework.stereotype.Component;

import javax.sql.DataSource;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Objects;

/**
 * Runs every SQL file in src/main/resources/data/ on startup, in filename order
 * (00_..., 01_..., 02_...). Hibernate has already created the tables by then,
 * and ApplicationRunners finish before ApplicationReadyEvent, so questions are
 * in place before DailyChallengePlanner plans the upcoming days.
 *
 * Each file runs in its own transaction: if one fails it's rolled back and
 * logged, and the server still starts.
 *
 * The whole file is sent as one JDBC statement on purpose. Spring's
 * ScriptUtils splits on ';' and doesn't understand Postgres $q$...$q$ quoting,
 * but the Postgres driver does.
 *
 * Add questions by adding a new file (e.g. 03_questions_week5.sql) in the
 * same format. Toggle with SEED_ON_STARTUP=false.
 */
@Component
public class DataSeeder implements ApplicationRunner {

    private static final Logger log = LoggerFactory.getLogger(DataSeeder.class);

    private final DataSource dataSource;
    private final boolean enabled;
    private final String locations;

    public DataSeeder(DataSource dataSource,
                      @Value("${app.seed.enabled:true}") boolean enabled,
                      @Value("${app.seed.locations:classpath:data/*.sql}") String locations) {
        this.dataSource = dataSource;
        this.enabled = enabled;
        this.locations = locations;
    }

    @Override
    public void run(ApplicationArguments args) {
        if (!enabled) {
            log.info("Seed data skipped (app.seed.enabled=false)");
            return;
        }

        Resource[] files;
        try {
            files = new PathMatchingResourcePatternResolver().getResources(locations);
        } catch (IOException e) {
            log.error("Could not list seed files at {}", locations, e);
            return;
        }
        Arrays.sort(files, Comparator.comparing(f -> Objects.requireNonNullElse(f.getFilename(), "")));

        for (Resource file : files) {
            runFile(file);
        }
    }

    private void runFile(Resource file) {
        String name = file.getFilename();
        String sql;
        try (InputStream in = file.getInputStream()) {
            sql = new String(in.readAllBytes(), StandardCharsets.UTF_8);
        } catch (IOException e) {
            log.error("Could not read seed file {}", name, e);
            return;
        }
        if (sql.isBlank()) {
            return;
        }

        try (Connection connection = dataSource.getConnection()) {
            boolean autoCommit = connection.getAutoCommit();
            connection.setAutoCommit(false);
            try (Statement statement = connection.createStatement()) {
                statement.execute(sql);
                connection.commit();
                log.info("Seed file {} loaded", name);
            } catch (SQLException e) {
                connection.rollback();
                log.error("Seed file {} failed and was rolled back: {}", name, e.getMessage());
            } finally {
                connection.setAutoCommit(autoCommit);
            }
        } catch (SQLException e) {
            log.error("Could not open a database connection for seed file {}", name, e);
        }
    }
}
