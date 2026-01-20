import os

# --- Configuration ---
# The text to add to the top of every JSP file
JSP_DIRECTIVE = '<%@ page contentType="text/html;charset=UTF-8" language="java" %>\n'

def convert_html_to_jsp():
    # Get the current working directory
    current_folder = os.getcwd()
    
    print(f"--- Starting Conversion in: {current_folder} ---")
    
    # Loop through all files in the directory
    count = 0
    for filename in os.listdir(current_folder):
        if filename.endswith(".html"):
            
            # 1. Read the HTML content
            with open(filename, 'r', encoding='utf-8') as file:
                content = file.read()
            
            # 2. Update internal links (simple replace)
            # Replaces .html" with .jsp"
            new_content = content.replace('.html"', '.jsp"')
            # Replaces .html' with .jsp' (for single quote styles)
            new_content = new_content.replace(".html'", ".jsp'")
            
            # 3. Add the JSP directive at the top
            final_content = JSP_DIRECTIVE + new_content
            
            # 4. Create the new filename
            new_filename = filename.replace('.html', '.jsp')
            
            # 5. Write the new .jsp file
            with open(new_filename, 'w', encoding='utf-8') as new_file:
                new_file.write(final_content)
                
            print(f"✅ Converted: {filename} -> {new_filename}")
            count += 1

    print("-" * 30)
    print(f"🎉 Success! {count} files converted.")
    print("ℹ️  Original .html files were kept as backups.")

if __name__ == "__main__":
    convert_html_to_jsp()