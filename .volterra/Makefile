.DELETE_ON_ERROR:

SOURCES := $(wildcard *.p12)
PEM_FILES := $(SOURCES:.p12=.pem)
KEY_FILES := $(SOURCES:.p12=.key)

.DEFAULT:
all: $(PEM_FILES) $(KEY_FILES)

%.pem: %.p12
	openssl pkcs12 -provider legacy -provider default -in $< -out $@ -nodes -nokeys

%.key: %.p12
	openssl pkcs12 -provider legacy -provider default -in $< -out $@ -nodes -nocerts
