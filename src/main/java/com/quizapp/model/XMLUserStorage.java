package com.quizapp.util;

import com.quizapp.model.User;
import org.w3c.dom.Document;
import org.w3c.dom.Element;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.transform.OutputKeys;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;

import java.io.File;

public class XMLUserStorage {

    private static final String XML_DIRECTORY =
            System.getProperty("user.home") + File.separator + "QuizAppData";

    private static final String XML_FILE =
            XML_DIRECTORY + File.separator + "users.xml";


    public static void saveUser(User user, String confirmPassword) {

        try {

            // Create the directory if it does not exist
            File directory = new File(XML_DIRECTORY);

            if (!directory.exists()) {
                directory.mkdirs();
            }

            // Create the XML file object
            File file = new File(XML_FILE);

            // Create XML document builder
            DocumentBuilderFactory factory =
                    DocumentBuilderFactory.newInstance();

            DocumentBuilder builder =
                    factory.newDocumentBuilder();

            Document document;

            // If users.xml already exists, read it
            if (file.exists()) {

                document = builder.parse(file);

            } else {

                // If users.xml does not exist, create a new XML document
                document = builder.newDocument();

                Element root = document.createElement("users");

                document.appendChild(root);
            }

            // Get <users> root element
            Element root = document.getDocumentElement();

            // Create <user>
            Element userElement =
                    document.createElement("user");


            // Create <fullName>
            Element name =
                    document.createElement("fullName");

            name.setTextContent(user.getName());


            // Create <email>
            Element email =
                    document.createElement("email");

            email.setTextContent(user.getEmail());


            // Create <password>
            Element password =
                    document.createElement("password");

            password.setTextContent(user.getPassword());


            // Create <confirmPassword>
            Element confirm =
                    document.createElement("confirmPassword");

            confirm.setTextContent(confirmPassword);


            // Add all fields to <user>
            userElement.appendChild(name);
            userElement.appendChild(email);
            userElement.appendChild(password);
            userElement.appendChild(confirm);


            // Add <user> to <users>
            root.appendChild(userElement);


            // Create transformer
            TransformerFactory transformerFactory =
                    TransformerFactory.newInstance();

            Transformer transformer =
                    transformerFactory.newTransformer();


            // Make XML nicely formatted
            transformer.setOutputProperty(
                    OutputKeys.INDENT,
                    "yes"
            );

            transformer.setOutputProperty(
                    "{http://xml.apache.org/xslt}indent-amount",
                    "4"
            );


            // Convert document into XML file
            DOMSource source =
                    new DOMSource(document);

            StreamResult result =
                    new StreamResult(file);

            transformer.transform(source, result);


            System.out.println(
                    "User successfully saved to XML: "
                    + file.getAbsolutePath()
            );

        } catch (Exception e) {

            System.err.println(
                    "Error while saving user to XML."
            );

            e.printStackTrace();
        }
    }
}
