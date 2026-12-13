
package com.classroom.ksh.service.utils;

import java.io.File;
import java.io.IOException;

import javax.servlet.http.Part;

import org.springframework.stereotype.Component;

@Component
public class SaveFileUtil {

    public String saveFile(Part filePart) {
        try {
            if (filePart != null && filePart.getSize() > 0) {

                // Get the user's home directory.
                String userHome = System.getProperty("user.home");

                // Create the upload directory.
                File uploadDir = new File(userHome, "Downloads" + File.separator + "classroom_uploads_attachments");

                // Create the directory if it doesn't exist.
                if (!uploadDir.exists()) {
                    boolean created = uploadDir.mkdirs();
                    if (!created) {
                        throw new IOException("Could not create upload directory: " + uploadDir.getAbsolutePath());
                    }
                }

                // Generate a unique filename.
                String fileName = RandomString.generate() + "-" + filePart.getSubmittedFileName();

                File fileToSave = new File(uploadDir, fileName);

                // Save the uploaded image.
                filePart.write(fileToSave.getAbsolutePath());

                return fileName;
            }

            return null;

        } catch (IOException e) {
            System.out.println("Saving File Failed - " + e);
        }

        return null;
    }
}
