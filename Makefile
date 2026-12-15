ZIP := hebcal-chatgpt.zip
FILES := plugin.json mcp.json assets/logo.png assets/icon.png

.PHONY: all check clean

all: $(ZIP)

$(ZIP): $(FILES)
	rm -f $@
	zip -X -r $@ $(FILES)

check:
	python3 -m json.tool plugin.json > /dev/null
	python3 -m json.tool mcp.json > /dev/null
	@! grep -n 'REPLACE-WITH' plugin.json || (echo "plugin.json still has placeholders" && exit 1)

clean:
	rm -f $(ZIP)
