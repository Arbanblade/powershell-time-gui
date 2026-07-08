Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Main form
$form = New-Object System.Windows.Forms.Form
$form.Text = "Time Checker"
$form.Size = New-Object System.Drawing.Size(300,150)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false

# Button
$button = New-Object System.Windows.Forms.Button
$button.Text = "What is the time?"
$button.Size = New-Object System.Drawing.Size(200,50)
$button.Location = New-Object System.Drawing.Point(50,40)
$button.Font = New-Object System.Drawing.Font("Segoe UI", 10)

# Button click event
$button.Add_Click({
    $currentTime = Get-Date -Format "hh:mm:ss tt (zzz)"

    # Custom popup form so we can style the font color
    $popup = New-Object System.Windows.Forms.Form
    $popup.Text = "Current Time"
    $popup.Size = New-Object System.Drawing.Size(320,150)
    $popup.StartPosition = "CenterParent"
    $popup.FormBorderStyle = "FixedDialog"
    $popup.MaximizeBox = $false
    $popup.MinimizeBox = $false

    $label = New-Object System.Windows.Forms.Label
    $label.Text = $currentTime
    $label.ForeColor = [System.Drawing.Color]::Red
    $label.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
    $label.AutoSize = $false
    $label.TextAlign = "MiddleCenter"
    $label.Dock = "Fill"

    $popup.Controls.Add($label)
    $popup.ShowDialog()
})

$form.Controls.Add($button)
[void]$form.ShowDialog()