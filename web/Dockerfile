# Runs the Web Forms project on Mono with the XSP web server.
# This is for trying the portal without Windows. The project itself is a
# normal .NET Framework 4.7.2 web application for Visual Studio and IIS.
FROM mono:6.12

# The image is based on Debian 10, whose packages have moved to the archive.
RUN sed -i \
        -e 's|http://deb.debian.org/debian-security|http://archive.debian.org/debian-security|' \
        -e 's|http://deb.debian.org/debian|http://archive.debian.org/debian|' \
        -e '/buster-updates/d' /etc/apt/sources.list \
    && apt-get -o Acquire::Check-Valid-Until=false update \
    && apt-get install -y --no-install-recommends mono-xsp4 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY GUCera1/ /app/

# Compile the code-behind into bin/GUCera1.dll, as Visual Studio would,
# then remove the sources and project files from the served folder.
RUN mkdir -p bin \
    && mcs -nologo -optimize+ -target:library -out:bin/GUCera1.dll \
        -r:System.Web.dll -r:System.Data.dll -r:System.Configuration.dll \
        $(find . -name '*.cs') \
    && find . -name '*.cs' -delete \
    && rm -rf Code Properties GUCera1.csproj Web.Debug.config Web.Release.config

# IIS never serves the bin folder. XSP would, so requests for it are denied here.
RUN printf '%s\n' '<?xml version="1.0"?>' '<configuration><system.web><authorization><deny users="*" /></authorization></system.web></configuration>' > bin/Web.config

RUN useradd --system --home /app portal && chown -R portal /app
USER portal

EXPOSE 8080
CMD ["xsp4", "--port", "8080", "--address", "0.0.0.0", "--root", "/app", "--nonstop"]
