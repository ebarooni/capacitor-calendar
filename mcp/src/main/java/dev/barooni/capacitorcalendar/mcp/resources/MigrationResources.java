package dev.barooni.capacitorcalendar.mcp.resources;

import io.quarkiverse.mcp.server.Resource;
import io.quarkiverse.mcp.server.RequestUri;
import io.quarkiverse.mcp.server.TextResourceContents;
import java.io.InputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;

public class MigrationResources {

    @Resource(
        uri = "docs://migration/9",
        description = "Breaking changes of @ebarooni/capacitor-calendar 9.0.0 and how to migrate from 8.x: " +
                      "Capacitor 9, iOS 16, Android API 26, and the changed result shapes of listCalendars, getDefaultCalendar, checkAllPermissions, requestAllPermissions, deleteEventsById and deleteRemindersById."
    )
    TextResourceContents migration9(final RequestUri uri) {
        String content = loadDoc("docs/migration-9.md");
        return TextResourceContents.create(uri.value(), content);
    }

    private String loadDoc(final String path) {
        try (InputStream is = getClass().getClassLoader().getResourceAsStream(path)) {
            if (is == null) {
                return "# Not Found\n\nNo documentation found for path: " + path;
            }
            return new String(is.readAllBytes(), StandardCharsets.UTF_8);
        } catch (IOException e) {
            return "# Error\n\nFailed to load documentation: " + e.getMessage();
        }
    }
}
