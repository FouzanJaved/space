# Check disk space before starting
echo "=== Checking Disk Space ==="
DISK_USAGE=$(df / --output=pcent | tail -1 | tr -d ' %')
if [ "$DISK_USAGE" -gt 90 ]; then
    echo "WARNING: Disk is $DISK_USAGE% full!"
    echo "Recommended to free up space before continuing."
    echo ""
    echo "Quick cleanup commands:"
    echo " sudo apt clean"
    echo " sudo journalctl --vacuum-time=1d"
    echo " sudo rm -rf /tmp/*"
    echo ""
    read -p "Continue anyway? (y/n): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
    SKIP_BACKUPS=true
else
    SKIP_BACKUPS=false
fi
echo ""
