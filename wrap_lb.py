import sys, os, re
sys.stdout.reconfigure(encoding='utf-8')

files_to_fix = [
    r"c:\SIH-App\lib\features\booking\views\bulk_booking_success_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\final_estimation_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\bulk_booking_payment_success_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\bulk_booking_reject_estimation_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\bulk_booking_review_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\advance_payment_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_finding_workers_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_payment_successful_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_select_payment_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_work_completed_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_work_in_progress_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\emergency_worker_assigned_screen.dart",
    r"c:\SIH-App\lib\features\booking\views\select_services_screen.dart",
]

def wrap_lb(filepath):
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    if 'ListenableBuilder' in content:
        return False
        
    # Replace return Scaffold
    pattern = r"    return Scaffold\("
    replacement = r"    return ListenableBuilder(\n      listenable: languageProvider,\n      builder: (context, _) {\n        return Scaffold\("
    
    # We only replace the first Scaffold, which is the build method return
    new_content, n = re.subn(pattern, replacement, content, count=1)
    
    if n > 0:
        # Need to fix the closing brace
        # Find the first closing of the Scaffold
        
        # In dart format, the closing is usually:
        #     );
        #   }
        # 
        #   Widget _build...
        # OR
        #     );
        #   }
        # 
        #   PreferredSizeWidget _build...
        # OR
        #     );
        #   }
        # }
        
        # We search FORWARD from the replaced Scaffold
        
        # Safe way: search for the next method definition after the Scaffold closing.
        
        # For CRLF
        close_widget = "    );\r\n  }\r\n\r\n  Widget"
        new_close_widget = "        );\r\n      },\r\n    );\r\n  }\r\n\r\n  Widget"
        
        close_pref = "    );\r\n  }\r\n\r\n  PreferredSizeWidget"
        new_close_pref = "        );\r\n      },\r\n    );\r\n  }\r\n\r\n  PreferredSizeWidget"
        
        close_eof = "    );\r\n  }\r\n}\r\n"
        new_close_eof = "        );\r\n      },\r\n    );\r\n  }\r\n}\r\n"
        
        # For LF
        close_widget_lf = "    );\n  }\n\n  Widget"
        new_close_widget_lf = "        );\n      },\n    );\n  }\n\n  Widget"
        
        close_pref_lf = "    );\n  }\n\n  PreferredSizeWidget"
        new_close_pref_lf = "        );\n      },\n    );\n  }\n\n  PreferredSizeWidget"
        
        close_eof_lf = "    );\n  }\n}\n"
        new_close_eof_lf = "        );\n      },\n    );\n  }\n}\n"
        
        found = False
        
        # We need to find the FIRST match of these strings AFTER the Scaffold
        scaffold_idx = new_content.find("return Scaffold(")
        
        # Find all occurrences of the closing strings and replace the FIRST one that is after scaffold_idx
        for old_str, new_str in [
            (close_widget, new_close_widget), 
            (close_pref, new_close_pref), 
            (close_eof, new_close_eof),
            (close_widget_lf, new_close_widget_lf), 
            (close_pref_lf, new_close_pref_lf), 
            (close_eof_lf, new_close_eof_lf)
        ]:
            idx = new_content.find(old_str, scaffold_idx)
            if idx != -1:
                # We want to find the MINIMUM index across all patterns
                found = True
                pass
                
        if found:
            # Let's find the absolute earliest matching closing
            best_idx = len(new_content)
            best_old = None
            best_new = None
            
            for old_str, new_str in [
                (close_widget, new_close_widget), 
                (close_pref, new_close_pref), 
                (close_eof, new_close_eof),
                (close_widget_lf, new_close_widget_lf), 
                (close_pref_lf, new_close_pref_lf), 
                (close_eof_lf, new_close_eof_lf)
            ]:
                idx = new_content.find(old_str, scaffold_idx)
                if idx != -1 and idx < best_idx:
                    best_idx = idx
                    best_old = old_str
                    best_new = new_str
            
            if best_old is not None:
                new_content = new_content[:best_idx] + best_new + new_content[best_idx + len(best_old):]
                
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(new_content)
                return True
                
    return False

for f in files_to_fix:
    if wrap_lb(f):
        print(f"WRAPPED {os.path.basename(f)}")
    else:
        print(f"SKIPPED {os.path.basename(f)}")
