#!/bin/bash

# ANSI escape codes for text decoration
RESET='\033[0m'
BOLD='\033[1m'
UNDERLINE='\033[4m'
UNDERCURL='\033[4:3m'
DOUBLE_UNDERLINE='\033[4:2m'
DOTTED_UNDERLINE='\033[4:5m'
DASHED_UNDERLINE='\033[4:6m'

# Colors for testing with different foreground/background combinations
RED='\033[31m'
GREEN='\033[32m'
BLUE='\033[34m'
YELLOW='\033[33m'
MAGENTA='\033[35m'
CYAN='\033[36m'
BG_BLACK='\033[40m'
BG_WHITE='\033[47m'
BG_GRAY='\033[48;5;240m'

# Color codes for setting underline/undercurl colors
# Format: \033[58;5;COLORm (where COLOR is 0-255)
#     or: \033[58;2;R;G;Bm (where R, G, and B are 0-255)
# Note: Support varies by terminal (Kitty, WezTerm, iTerm2 work best)
RED_UNDERLINE='\033[58;5;1m'
GREEN_UNDERLINE='\033[58;5;2m'
BLUE_UNDERLINE='\033[58;5;4m'
YELLOW_UNDERLINE='\033[58;5;3m'
PURPLE_UNDERLINE='\033[58;5;5m'
CYAN_UNDERLINE='\033[58;5;6m'
ORANGE_UNDERLINE='\033[58;5;208m'
PINK_UNDERLINE='\033[58;5;13m'
RGB_GREEN_UNDERLINE='\033[58;2;0;255;0m'

# Reset underline color
RESET_UNDERLINE_COLOR='\033[59m'

clear
echo "====================================="
echo "  TERMINAL UNDERLINE/UNDERCURL TEST  "
echo "====================================="
echo ""
echo "=== TERMINAL TYPE ==="
echo "\$TERM = $TERM"
echo ""

echo "=== BASIC STYLES ==="
echo -e "Normal text${RESET}"
echo -e "${UNDERLINE}Single underline (4m)${RESET}"
echo -e "${DOUBLE_UNDERLINE}Double underline (4:2m)${RESET}"
echo -e "${UNDERCURL}Undercurl (4:3m)${RESET}"
echo -e "${DOTTED_UNDERLINE}Dotted underline (4:5m)${RESET}"
echo -e "${DASHED_UNDERLINE}Dashed underline (4:6m)${RESET}"
echo ""

echo "=== WITH BOLD COMBINATION ==="
echo -e "${BOLD}${UNDERLINE}Bold + Single underline${RESET}"
echo -e "${BOLD}${DOUBLE_UNDERLINE}Bold + Double underline${RESET}"
echo -e "${BOLD}${UNDERCURL}Bold + Undercurl${RESET}"
echo ""

echo "=== WITH COLORS ==="
echo -e "${RED}${UNDERLINE}Red + Single underline${RESET}"
echo -e "${GREEN}${UNDERCURL}Green + Undercurl${RESET}"
echo -e "${BLUE}${DOUBLE_UNDERLINE}Blue + Double underline${RESET}"
echo -e "${YELLOW}${DOTTED_UNDERLINE}Yellow + Dotted underline${RESET}"
echo -e "${MAGENTA}${DASHED_UNDERLINE}Magenta + Dashed underline${RESET}"
echo ""

echo "=== WITH BACKGROUND COLORS ==="
echo -e "${BG_BLACK}${UNDERLINE}Black BG + Single underline${RESET}"
echo -e "${BG_WHITE}${RED}${UNDERCURL}White BG + Red + Undercurl${RESET}"
echo -e "${BG_GRAY}${CYAN}${DOUBLE_UNDERLINE}Gray BG + Cyan + Double underline${RESET}"
echo ""

echo "=== MULTI-LINE TEST ==="
echo -e "${UNDERLINE}Line 1: Single underline\nLine 2: Still underlined\nLine 3: Ends here${RESET}"
echo ""
echo -e "${UNDERCURL}Line 1: Undercurl text\nLine 2: Continues undercurled\nLine 3: Last line${RESET}"
echo ""

echo "=== MIXED FORMATTING IN ONE LINE ==="
echo -e "Normal ${UNDERLINE}Underlined${RESET} Normal ${UNDERCURL}Undercurled${RESET} Normal ${DOUBLE_UNDERLINE}Double${RESET}"
echo -e "Start ${RED}${UNDERLINE}Red Underlined${RESET} middle ${GREEN}${UNDERCURL}Green Undercurled${RESET} end"
echo ""

echo "=== MIXED TEXT/UNDERLINE COLORS==="
echo -e "${ORANGE_UNDERLINE}${UNDERLINE}Uncolored text with orange underline${RESET_UNDERLINE_COLOR}${RESET}"
echo -e "${BLUE}${RED_UNDERLINE}${UNDERLINE}Blue text with red underline${RESET_UNDERLINE_COLOR}${RESET}"
echo -e "${GREEN}${CYAN_UNDERLINE}${UNDERCURL}Green text with cyan undercurl${RESET_UNDERLINE_COLOR}${RESET}"
echo -e "Uncolored Text with just a ${RED_UNDERLINE}${UNDERCURL}hihglited${RESET_UNDERLINE_COLOR}${RESET} misspelling"
echo -e "${YELLOW}Yellow Text with a ${PURPLE_UNDERLINE}${DOUBLE_UNDERLINE}single${RESET_UNDERLINE_COLOR}${RESET}${YELLOW} purple double underlined word${RESET}"
echo -e "${RGB_GREEN_UNDERLINE}${DOTTED_UNDERLINE}RGB-specified green dotted underline${RESET_UNDERLINE_COLOR}${RESET}"
echo ""

#echo "=== REAL-WORLD EXAMPLES ==="
#echo -e "${UNDERLINE}https://example.com/path/to/resource${RESET}"
#echo -e "${UNDERCURL}Misspelled wordt in this sentnce${RESET}"
#echo -e "File: ${UNDERLINE}document.txt${RESET}, Size: ${DOUBLE_UNDERLINE}1.5MB${RESET}"
#echo -e "Error: ${RED}${UNDERCURL}Failed to connect to server${RESET}"
#echo ""
#
#echo "=== TERMINAL SUPPORT CHECK ==="
#echo "Your terminal capabilities:"
#echo -n "Single underline (4m): "
#echo -e "${UNDERLINE}✓ Supported${RESET}"
#echo -n "Double underline (4:2m): "
#echo -e "${DOUBLE_UNDERLINE}✓ Possibly supported${RESET}"
#echo -n "Undercurl (4:3m): "
#echo -e "${UNDERCURL}✓ If you see wavy line${RESET}"
#echo -n "Dotted underline (4:5m): "
#echo -e "${DOTTED_UNDERLINE}✓ Possibly supported${RESET}"
#echo -n "Dashed underline (4:6m): "
#echo -e "${DASHED_UNDERLINE}✓ Possibly supported${RESET}"

echo "================="
echo "  TEST COMPLETE  "
echo "================="
echo ""

