import sys
import os

def pad_mem_file(input_file, output_file):
    try:
        with open(input_file, 'r') as f:
            lines = f.readlines()
        
        # Clean up lines and remove any empty ones
        lines = [line.strip() for line in lines if line.strip()]
        
        target_lines = 1024
        current_lines = len(lines)
        
        if current_lines < target_lines:
            # Pad the remaining lines with 32-bit zeros
            padding = ['00000000'] * (target_lines - current_lines)
            lines.extend(padding)
        elif current_lines > target_lines:
            print(f"Warning: Input file '{input_file}' has {current_lines} lines, which exceeds the {target_lines} line limit.")
        
        # Ensure the output directory exists
        os.makedirs(os.path.dirname(output_file), exist_ok=True)
        
        # Write the exact 1024 lines to the output file
        with open(output_file, 'w') as f:
            for line in lines:
                f.write(f"{line}\n")
                
        print(f"Success: Padded {input_file} ({current_lines} lines) to {target_lines} lines -> {output_file}")
        
    except FileNotFoundError:
        print(f"Error: Could not find input file '{input_file}'")
        sys.exit(1)
    except Exception as e:
        print(f"An unexpected error occurred: {e}")
        sys.exit(1)

if __name__ == "__main__":
    # Ensure the user provides exactly two arguments
    if len(sys.argv) != 3:
        print("Usage: python bin2mem.py <input.hex> <output.txt>")
        sys.exit(1)
        
    input_hex = sys.argv[1]
    output_txt = sys.argv[2]
    
    pad_mem_file(input_hex, output_txt)