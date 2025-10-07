# Prompt for user inputs
$entityName = Read-Host "Enter the Entity Name (e.g., Student)"
$mapperName = Read-Host "Enter the Mapper Name (e.g., StudentMapper)"

# Define the common path
$commonPath = "C:\Works\edu-main\Modules"

# Define all target paths
$paths = @{
    EntityClass = "$commonPath\StudentRegistry\Services\Core\WE.EducationCore.Services.Contracts\Entities\$entityName.cs"
    ControllerClass = "$commonPath\StudentRegistry\Components\WE.Education.Web\Areas\Vux\Controllers\$entityName`Controller.cs"
    ListModelClass = "$commonPath\StudentRegistry\Components\WE.Education.Web\Areas\Vux\Models\Factors\$entityName`ListModel.cs"
    ServiceInterface = "$commonPath\StudentRegistry\Services\Core\WE.EducationCore.Services.Contracts\ServiceInterfaces\I$entityName.cs"
    ServiceImplementation = "$commonPath\StudentRegistry\Services\Core\WE.EducationCore.ServiceEndpoints\CoreService\$entityName`Service.cs"
    MapperClass = "$commonPath\StudentRegistry\Services\Core\WE.EducationCore.Services\EntityDataMappers\KJ1\$mapperName`_EntityDataMapper.cs"
}

# Template content
$templates = @{
    EntityClass = @"
public class $entityName
{
    // TODO: Copilot - Add properties same as Factors class
}
"@

    ControllerClass = @"
using Microsoft.AspNetCore.Mvc;

public class ${entityName}C
