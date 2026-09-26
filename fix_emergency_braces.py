import os

files_to_fix = [
    r"c:\SIH-App\lib\features\booking\views\emergency_payment_successful_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_select_payment_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_work_completed_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_work_in_progress_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_worker_assigned_screen.dart",
]

for filepath in files_to_fix:
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # We are looking for:
    #     );
    #   }
    # 
    #   PreferredSizeWidget _buildAppBar(BuildContext context) {
    # 
    # To be replaced with:
    #         );
    #       },
    #     );
    #   }
    # 
    #   PreferredSizeWidget _buildAppBar(BuildContext context) {
    
    old_crlf = "    );\r\n  }\r\n\r\n  PreferredSizeWidget _buildAppBar(BuildContext context) {"
    new_crlf = "        );\r\n      },\r\n    );\r\n  }\r\n\r\n  PreferredSizeWidget _buildAppBar(BuildContext context) {"
    
    old_lf = "    );\n  }\n\n  PreferredSizeWidget _buildAppBar(BuildContext context) {"
    new_lf = "        );\n      },\n    );\n  }\n\n  PreferredSizeWidget _buildAppBar(BuildContext context) {"
    
    original = content
    if old_crlf in content:
        content = content.replace(old_crlf, new_crlf)
        print(f"Fixed CRLF in {os.path.basename(filepath)}")
    elif old_lf in content:
        content = content.replace(old_lf, new_lf)
        print(f"Fixed LF in {os.path.basename(filepath)}")
    
    if content != original:
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(content)
