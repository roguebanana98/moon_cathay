"""R2 uses installed native templates; no generated/edited TWUI is shipped."""
import json
from packlib import *
paths=['ui/templates/panel_frame.twui.xml','ui/templates/square_medium_text_button.twui.xml']
_,entries=index(GAME/'data/ui3.pack')
assert all(p in entries for p in paths)
(ROOT/'build/native-ui-reference.json').write_text(json.dumps({'revision':'r2-native-ui','paths':paths,'native_template_presence_checked':True,'custom_xml_packaged':False,'panel_created_only_on_click':True,'launcher_delay_seconds':2,'native_engine_tested':False},indent=2))
print('R2: native UI references verified; zero custom XML templates to package')
