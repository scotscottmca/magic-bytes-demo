<#
    .SYNOPSIS
    Converts the format of an image file to a specified format.

    .DESCRIPTION
    The Convert-ImageFormat function converts an image from one format to another. It requires the path to the input image and the desired output format. Optionally, a path for the output image can be specified; otherwise, the output will be saved in the same location as the input image with the new format.

    .PARAMETER InputImagePath
    The path to the input image file that needs to be converted.

    .PARAMETER OutputFormat
    The desired format for the output image. Valid options are "jpg", "jpeg", "png", "gif", "bmp", and "tiff".

    .PARAMETER OutputImagePath
    (Optional) The path where the converted image will be saved. If not specified, the image will be saved in the same location as the input file with the new format.

    .EXAMPLE
    Convert-ImageFormat -InputImagePath "C:\path\to\input\image.png" -OutputFormat "jpg"
    This command converts an image named "image.png" to a JPG format.

    .EXAMPLE
    Convert-ImageFormat -InputImagePath "C:\path\to\input\image.png" -OutputFormat "gif" -OutputImagePath "C:\path\to\output\image.gif"
    This command converts an image named "image.png" to a GIF format and saves it as "image.gif" in the specified path.

    .NOTES
    Author: Scott McAlliister
    Version: 1.0
#>
function Convert-ImageFormat {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$InputImagePath,

        [Parameter(Mandatory=$true)]
        [ValidateSet("Jpeg", "png", "gif", "bmp", "Tiff")]
        [string]$OutputFormat,

        [Parameter(Mandatory=$false)]
        [string]$OutputImagePath
    )

    try {
        if (-not (Test-Path -Path $InputImagePath -PathType Leaf)) {
            throw "Input image path does not exist: $InputImagePath"
        }

        if (-not $OutputImagePath) {
            $fileDirectory = [System.IO.Path]::GetDirectoryName($InputImagePath)
            $fileNameWithoutExtension = [System.IO.Path]::GetFileNameWithoutExtension($InputImagePath)
            $OutputImagePath = Join-Path -Path $fileDirectory -ChildPath "$fileNameWithoutExtension.$($OutputFormat.ToLower())"
        } else {
            if (-not (Test-Path -Path $OutputImagePath -PathType Container)) {
                throw "Output image path is not a valid directory: $OutputImagePath"
            }
            $fileNameWithoutExtension = [System.IO.Path]::GetFileNameWithoutExtension($InputImagePath)
            $OutputImagePath = Join-Path -Path $OutputImagePath -ChildPath "$fileNameWithoutExtension.$($OutputFormat.ToLower())"
        }

        if ($IsMacOS) {
            $sipsFormat = $OutputFormat.ToLower()
            $sipsResult = & sips -s format $sipsFormat $InputImagePath --out $OutputImagePath 2>&1
            if ($LASTEXITCODE -ne 0) {
                throw "Image conversion failed: $sipsResult"
            }
        } elseif ($IsWindows) {
            Add-Type -AssemblyName System.Drawing
            $image = [System.Drawing.Image]::FromFile($InputImagePath)
            try {
                $format = [System.Drawing.Imaging.ImageFormat]::$OutputFormat
                $image.Save($OutputImagePath, $format)
            } finally {
                $image.Dispose()
            }
        } else {
            throw "Unsupported operating system. This script supports macOS and Windows only."
        }
        
    } catch [System.IO.FileNotFoundException], [System.IO.DirectoryNotFoundException] {
        Write-Error "File or directory not found: $_"
    } catch [System.ArgumentException] {
        Write-Error "An argument provided to a method was not valid: $_"
    } catch [System.Runtime.InteropServices.ExternalException] {
        Write-Error "An error occurred in the external GDI+ graphics interface: $_"
    } catch [System.OutOfMemoryException] {
        Write-Error "Not enough memory to continue the execution of the program: $_"
    } catch {
        Write-Error "An unexpected error occurred: $_"
    }
}
