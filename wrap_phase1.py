import sys, os
sys.stdout.reconfigure(encoding='utf-8')

files_to_fix = [
    r"c:\SIH-App\lib\features\customer\views\ai_recommended_workers_screen.dart",
    r"c:\SIH-App\lib\features\customer\views\ai_worker_matching_screen.dart",
    r"c:\SIH-App\lib\features\customer\views\choose_worker_screen.dart",
    r"c:\SIH-App\lib\features\customer\views\worker_details_screen.dart",
    r"c:\SIH-App\lib\features\customer\views\worker_profile_screen.dart"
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
        
    # find the open brace of build
    brace_idx = content.find('{', start_idx)
    
    # now brace counting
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
        
    end_idx = i # this is the index of the closing '}' of build method.
    
    # Let's find the `return Scaffold(`
    scaffold_idx = content.find('return Scaffold(', brace_idx, end_idx)
    if scaffold_idx == -1:
        return False
        
    # We'll just replace `return Scaffold(`
    new_content = content[:scaffold_idx] + "return ListenableBuilder(\n      listenable: languageProvider,\n      builder: (context, _) {\n        return Scaffold(" + content[scaffold_idx + len("return Scaffold("):end_idx]
    
    # Look backwards from end_idx to find `);` which is the return statement end
    ret_end = new_content.rfind(');', scaffold_idx)
    
    if ret_end != -1:
        # replace `);` with `);\n      },\n    );`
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
