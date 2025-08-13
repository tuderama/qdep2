# Gunakan base image Tomcat 7 resmi dari Docker Hub
FROM tomcat:7-jdk8

# Hapus aplikasi default ROOT agar tidak bentrok
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Salin file .war ke direktori webapps dengan nama ROOT.war agar aplikasi bisa langsung diakses di /
COPY training-qdep.war /usr/local/tomcat/webapps/ROOT.war

# Expose port 8080 (default Tomcat)
EXPOSE 8080

# Perintah default menjalankan Tomcat (sudah ada di base image)
CMD ["catalina.sh", "run"]