break;

##Setting  TLS 1.2

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12


#region Write-Progress

$items = Get-Content C:\list.txt
$total = $items.Count
$i = 0
foreach($item in $items){
    
    $i++
    $percentComplete = ($i / $total) * 100
    Write-Progress -Activity "Processing Items" -Status "Item $i of $total" -PercentComplete $percentComplete  
    
}
Write-Progress -Completed 

#or

$totalItems = 100
for ($i = 1; $i -le $totalItems; $i++) {
    # Your processing logic here

    # Update progress bar
    $percentComplete = ($i / $totalItems) * 100
    Write-Progress -Activity "Processing Items" -Status "Item $i of $totalItems" -PercentComplete $percentComplete

    # Simulate some processing time
    Start-Sleep -Milliseconds 100
}

#endregion

#region custom object

$obj = [pscustomobject]@{
    ComputerName = $env:COMPUTERNAME
    Version = $PSVersionTable.PSVersion
    ProcessCount = (ps).count 
    ServiceCount = (gsv).count
    TimeZone = (Get-TimeZone).displayname
    
}

$obj


#endregion


#region types of Arrays

# ArrayList
[System.Collections.ArrayList]$computerList = 'LON-DC1','LON-SVR1','LON-CL1'

#Generic list
$a = [System.Collections.Generic.List[string]]::new()

# standard array
$a = @(1, 2, 3)

#Requires -modules activedirectory -version 5 -runasadministrator

