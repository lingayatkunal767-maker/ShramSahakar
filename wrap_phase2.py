import sys, os
sys.stdout.reconfigure(encoding='utf-8')

files_to_fix = [
    r"c:\SIH-App\lib\features\customer\views\manual_booking_screen.dart",
    r"c:\SIH-App\lib\features\customer\views\manual_booking_form_screen.dart",
    r"c:\SIH-App\lib\features\customer\views\manual_confirm_visit_screen.dart",
    r"c:\SIH-App\lib\features\customer\views\manual_request_sent_screen.dart",
    r"c:\SIH-App\lib\features\customer\views\manual_worker_profile_screen.dart",
    r"c:\SIH-App\lib\features\customer\views\manual_final_payment_screen.dart",
    r"c:\SIH-App\lib\features\customer\views\manual_invoice_screen.dart"
]

def wrap_lb(filepath):
    if not os.path.exists(filepath):
        return False
        
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    if 'ListenableBuilder' in content:
        return False
        
    start_idx = content.find('Widget build(BuildContext context) {')
    if start_idx == -1:
        return False
        
    brace_idx = content.find('{', start_idx)
    
    depth = 1
    i = brace_idx + 1
    while i < len(content):
        if content[i] == '{':
            depth += 1
        elif content[i] == '}':
            depth -= 1
            if depth == 0:
                break
        i += 1
        
    end_idx = i
    
    scaffold_idx = content.find('return Scaffold(', brace_idx, end_idx)
    if scaffold_idx == -1:
        return False
        
    new_content = content[:scaffold_idx] + "return ListenableBuilder(\n      listenable: languageProvider,\n      builder: (context, _) {\n        return Scaffold(" + content[scaffold_idx + len("return Scaffold("):end_idx]
    
    ret_end = new_content.rfind(');', scaffold_idx)
    
    if ret_end != -1:
        new_content = new_content[:ret_end] + ");\n      },\n    );" + new_content[ret_end + 2:]
    
    new_content += content[end_idx:]
    
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(new_content)
    return True

for f in files_to_fix:
    if wrap_lb(f):
        print(f"WRAPPED {os.path.basename(f)}")
    else:
        print(f"SKIPPED {os.path.basename(f)}")
