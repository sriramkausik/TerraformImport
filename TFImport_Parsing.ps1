
$a=aws ec2 describe-instances --query "Reservations[*].Instances[*].InstanceId[]" --output json

$b=$a.trim('"[]", \n') 
$b
Write-host The count of instance found is ($a.count-2)
for ($i=1; $i -lt ($a.count-1) ; $i++)
{
    $b[$i]
    #importing Terraform
    $instance_name="instance_" + $i
    Set-Location -Path "E:\Terraform import"
    terraform init
    terraform import aws_instance.$instance_name $b[$i]

    $location = "E:\Terraform import\Imported files\" + $instance_name + ".txt"
    $jsonlocation = "E:\Terraform import\Imported files\" + $instance_name + ".json"
    write-host "Importing instance to location : " $location
    terraform state show aws_instance.$instance_name | out-File -FilePath $location
    #Get-content -Path $location -Raw | ConvertTo-Json | Out-File -FilePath $jsonlocation
    #write-host "Imported instance to location : " $jsonlocation


    $content = Get-Content $location | Where-Object {$_ -match "="}

    # Convert to hashtable
    $hash = @{}
    foreach ($line in $content) {
        $parts = $line -split "=",2
        $key = $parts[0].Trim()
        $value = $parts[1].Trim().Trim('"')
        $hash[$key] = $value
    }

    # Convert to JSON
    $json = $hash | ConvertTo-Json -Depth 5

    # Save JSON to file
    $json | Out-File $jsonlocation -Encoding utf8

    # Path to your JSON file
    #$jsonFile = "instance_1.json"

    # Read and convert JSON into a PowerShell object
    $data = Get-Content $jsonlocation | ConvertFrom-Json

    # Access the instance_type property
    $instance_type = $data.instance_type
    $ami = $data.ami
    $subnet_id = $data.subnet_id
    #$vpc_security_group_ids = $data.vpc_security_group_ids
    #$volume_id = data.volume_id

    # Print it
    write-output "================================================================" | out-file -FilePath "E:\Terraform import\Imported files\Required_values.txt" -Append
    
    write-output $b[$i] | out-file -FilePath "E:\Terraform import\Imported files\Required_values.txt" -Append
    Write-Output "" | out-file -FilePath "E:\Terraform import\Imported files\Required_values.txt" -Append
    Write-Output "instance_type: $instance_type" | out-file -FilePath "E:\Terraform import\Imported files\Required_values.txt" -Append
    Write-Output "ami: $ami" | out-file -FilePath "E:\Terraform import\Imported files\Required_values.txt" -Append
    Write-Output "subnet_id: $subnet_id" | out-file -FilePath "E:\Terraform import\Imported files\Required_values.txt" -Append
    #Write-Output "vpc_security_group_ids: $vpc_security_group_ids" | out-file -FilePath "E:\Terraform import\Imported files\Required_values.txt" -Append
    #Write-Output "volume_id: $volume_id" | out-file -FilePath "E:\Terraform import\Imported files\Required_values.txt" -Append
    Write-Output "================================================================" | out-file -FilePath "E:\Terraform import\Imported files\Required_values.txt" -Append
    Write-Output "" | out-file -FilePath "E:\Terraform import\Imported files\Required_values.txt" -Append
   }
Write-Host "Process completed. Please check the 'Imported files' folder for results."