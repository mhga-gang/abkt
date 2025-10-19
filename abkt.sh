#!/bin/bash

# +--------------------------------------------------------------------+
# | Show Banner Function                                               |
# |                                                                    |
# | $1: banner text                                                    |
# +--------------------------------------------------------------------+
function showBanner() {
    echo "+------------------------------+"
    echo "| ${1}"
    echo "+------------------------------+"

    echo -e "\n"
}

# +--------------------------------------------------------------------+
# | Rich Print Function                                                |
# |                                                                    |
# | $1: type (info, warning, error)                                    |
# | $2: message                                                        |
# | $3: additional info (optional)                                     |
# +--------------------------------------------------------------------+
function richPrint() {
    case "$1" in
        "info")
            echo -e "\e[1;36m[*]\e[0m ${2}"
            ;;
        "warning")
            echo -e "\e[1;33m[!]\e[0m ${2}"
            ;;
        "error")
            echo -e "\e[1;31m[-]\e[0m ${2}"
            ;;
    esac

    if [[ -n "$3" ]]; then
        echo "${3}"
    fi

    echo -e "\n"
}

function showCurrentUserInformation() {
    id=$(id)
    shell=$SHELL
    homeDir=$HOME
    whoami=$(whoami)
    sudoPrivilegesWithoutPassword=$(sudo -l -n 2>/dev/null)
    historyContent=$(cat .bash_history 2>/dev/null)

    richPrint "info" "User ID and Group ID:" "$id"
    richPrint "info" "Default Shell:" "$shell"
    richPrint "info" "Home Directory:" "$homeDir"
    richPrint "info" "Current User:" "$whoami"
    richPrint "info" "Bash History:" "$historyContent"

    if [[ -n "$sudoPrivilegesWithoutPassword" ]]; then
        richPrint "info" "Sudo Privileges:" "$sudoPrivilegesWithoutPassword"
    else
        richPrint "warning" "No sudo (without password) privileges."
    fi
}

function showMachineInformation() {
    uptime=$(uptime -p)
    hostname=$(hostname)
    systemInfo=$(uname -a)
    osRelease=$(lsb_release -a 2>/dev/null)
    osVersion=$(cat /etc/issue 2>/dev/null)
    sudoVersion=$(sudo --version 2>/dev/null)
    kernelVersion=$(cat /proc/version 2>/dev/null)

    richPrint "info" "Uptime:" "$uptime"
    richPrint "info" "Hostname:" "$hostname"
    richPrint "info" "System Information:" "$systemInfo"
    richPrint "info" "OS Release:" "$osRelease"
    richPrint "info" "OS Version:" "$osVersion"
    richPrint "info" "Sudo Version:" "$sudoVersion"
    richPrint "info" "Kernel Version:" "$kernelVersion"
}

function showUsersInformation() {
    loggedUsers=$(who)
    allUsers=$(cat /etc/passwd | cut -d ":" -f1)

    richPrint "info" "Logged-in Users:" "$loggedUsers"
    richPrint "info" "All Users:" "$allUsers"
}

function showProcessesInformation() {
    procs=$(ps axjf)

    richPrint "info" "Processes Information:" "$procs"
}

function showNetworkInformation() {
    routingTable=$(ip route)
    listeningPorts=$(ss -a 2>/dev/null)
    ipConfig=$(ifconfig 2>/dev/null || ip a s)

    richPrint "info" "IP Configuration:" "$ipConfig"
    richPrint "info" "Routing Table:" "$routingTable"
    richPrint "info" "Listening Ports:" "$listeningPorts"
}

function showFilesAndPermissionsInformation() {
    writableFiles=$(find / -type f -writable 2>/dev/null)
    writableDirs=$(find / -type d -writable 2>/dev/null)
    suidFiles=$(find / -type f -perm -4000 2>/dev/null)
    guidFiles=$(find / -type f -perm -2000 2>/dev/null)
    capabilities=$(getcap -r / 2>/dev/null)

    richPrint "info" "Writable Files:" "$writableFiles"
    richPrint "info" "Writable Directories:" "$writableDirs"
    richPrint "info" "SUID Files:" "$suidFiles"
    richPrint "info" "GUID Files:" "$guidFiles"
    richPrint "info" "Files with Capabilities:" "$capabilities"
}

function showCronJobsInformation() {
    currentUserCrontab=$(crontab -l 2>/dev/null)
    crontabEntries=$(cat /etc/crontab 2>/dev/null)

    richPrint "info" "System-wide Crontab Entries:" "$crontabEntries"

    if [[ -n "$currentUserCrontab" ]]; then
        richPrint "info" "Current User's Crontab Entries:" "$currentUserCrontab"
    else
        richPrint "warning" "No crontab entries for the current user."
    fi
}

function showPathInformations() {
    path=$PATH
    nfsShares=$(cat /etc/exports 2>/dev/null)

    if [[ -n "$nfsShares" ]]; then
        richPrint "info" "NFS Shares:" "$nfsShares"
        # Show remote NFS mounts on host.
        showmount -e 2>/dev/null
    else
        richPrint "warning" "No NFS shares found."
    fi

    richPrint "info" "PATH:" $path

    # TLD_PRELOAD - Vulnerable PATH Directories.
    pathFolders=$(echo "$PATH" | tr ':' '\n' | sort -u)
    writablePaths=$(find / -type d -writable 2>/dev/null | sort -u)
    commonPaths=$(comm -12 <(echo "$pathFolders") <(echo "$writablePaths"))

    while IFS= read -r vulnPath; do
        [[ -n "$vulnPath" ]] && richPrint "info" "Writable PATH Directory Found:" "$vulnPath"
    done <<< "$commonPaths"
}

function main() {
    showBanner "Current User Information"
    showCurrentUserInformation

    showBanner "Machine Information"
    showMachineInformation

    showBanner "Users Information"
    showUsersInformation

    showBanner "Processes Information"
    showProcessesInformation

    showBanner "Network Information"
    showNetworkInformation

    showBanner "Files and Permissions"
    showFilesAndPermissionsInformation

    showBanner "Cron Jobs Information"
    showCronJobsInformation

    showBanner "Path Information"
    showPathInformations
}

main "$@"
