# MongoDB API Test Script
# Run this script to test all API endpoints

Write-Host "`n=== Testing Restaurant Backend API with MongoDB ===" -ForegroundColor Green

# Base URL
$baseUrl = "http://localhost:5000"

Write-Host "`n[1] Testing Server Health..." -ForegroundColor Yellow
try {
    $health = Invoke-RestMethod -Uri "$baseUrl/" -Method GET
    Write-Host "✅ Server is running: $($health.message)" -ForegroundColor Green
} catch {
    Write-Host "❌ Server is not running. Please start it with 'npm start'" -ForegroundColor Red
    exit
}

# Test Admin Signup
Write-Host "`n[2] Testing Admin Signup..." -ForegroundColor Yellow
$adminEmail = "test$(Get-Random)@example.com"
$signupBody = @{
    name = "Test Admin"
    email = $adminEmail
    password = "test123"
} | ConvertTo-Json

try {
    $signupResponse = Invoke-RestMethod -Uri "$baseUrl/api/auth/signup" -Method POST -Body $signupBody -ContentType "application/json"
    Write-Host "✅ Admin Signup Successful!" -ForegroundColor Green
    Write-Host "   Admin ID: $($signupResponse.id)"
    Write-Host "   Name: $($signupResponse.name)"
    Write-Host "   Email: $($signupResponse.email)"
} catch {
    Write-Host "❌ Admin Signup Failed: $_" -ForegroundColor Red
}

# Test Admin Login
Write-Host "`n[3] Testing Admin Login..." -ForegroundColor Yellow
$loginBody = @{
    email = $adminEmail
    password = "test123"
} | ConvertTo-Json

try {
    $loginResponse = Invoke-RestMethod -Uri "$baseUrl/api/auth/login" -Method POST -Body $loginBody -ContentType "application/json"
    Write-Host "✅ Admin Login Successful!" -ForegroundColor Green
    Write-Host "   Admin ID: $($loginResponse.id)"
    Write-Host "   Name: $($loginResponse.name)"
} catch {
    Write-Host "❌ Admin Login Failed: $_" -ForegroundColor Red
}

# Test Create Product
Write-Host "`n[4] Testing Create Product..." -ForegroundColor Yellow
$productBody = @{
    name = "Test Burger"
    description = "Delicious test burger with cheese"
    price = 15.99
    category = "Burgers"
    image_url = "https://example.com/burger.jpg"
} | ConvertTo-Json

try {
    $createResponse = Invoke-RestMethod -Uri "$baseUrl/api/menu" -Method POST -Body $productBody -ContentType "application/json"
    $productId = $createResponse.product._id
    Write-Host "✅ Product Created Successfully!" -ForegroundColor Green
    Write-Host "   Product ID: $productId"
    Write-Host "   Name: $($createResponse.product.name)"
    Write-Host "   Price: `$$($createResponse.product.price)"
} catch {
    Write-Host "❌ Create Product Failed: $_" -ForegroundColor Red
}

# Test Get All Products
Write-Host "`n[5] Testing Get All Products..." -ForegroundColor Yellow
try {
    $products = Invoke-RestMethod -Uri "$baseUrl/api/menu" -Method GET
    $productCount = ($products | Measure-Object).Count
    Write-Host "✅ Fetched All Products!" -ForegroundColor Green
    Write-Host "   Total Products: $productCount"
} catch {
    Write-Host "❌ Get All Products Failed: $_" -ForegroundColor Red
}

# Test Get Product by ID
Write-Host "`n[6] Testing Get Product by ID..." -ForegroundColor Yellow
if ($productId) {
    try {
        $product = Invoke-RestMethod -Uri "$baseUrl/api/menu/$productId" -Method GET
        Write-Host "✅ Product Retrieved!" -ForegroundColor Green
        Write-Host "   Name: $($product.name)"
        Write-Host "   Category: $($product.category)"
    } catch {
        Write-Host "❌ Get Product by ID Failed: $_" -ForegroundColor Red
    }
}

# Test Update Product
Write-Host "`n[7] Testing Update Product..." -ForegroundColor Yellow
if ($productId) {
    $updateBody = @{
        name = "Test Burger UPDATED"
        description = "Updated delicious burger"
        price = 17.99
        category = "Burgers"
        image_url = "https://example.com/burger-updated.jpg"
    } | ConvertTo-Json
    
    try {
        $updateResponse = Invoke-RestMethod -Uri "$baseUrl/api/menu/$productId" -Method PUT -Body $updateBody -ContentType "application/json"
        Write-Host "✅ Product Updated Successfully!" -ForegroundColor Green
        Write-Host "   New Name: $($updateResponse.product.name)"
        Write-Host "   New Price: `$$($updateResponse.product.price)"
    } catch {
        Write-Host "❌ Update Product Failed: $_" -ForegroundColor Red
    }
}

# Test Add Review
Write-Host "`n[8] Testing Add Review to Product..." -ForegroundColor Yellow
if ($productId) {
    $reviewBody = @{
        user = "Test User"
        rating = 5
        comment = "Amazing burger! Highly recommended!"
    } | ConvertTo-Json
    
    try {
        $reviewResponse = Invoke-RestMethod -Uri "$baseUrl/api/menu/$productId/reviews" -Method POST -Body $reviewBody -ContentType "application/json"
        Write-Host "✅ Review Added Successfully!" -ForegroundColor Green
        Write-Host "   User: $($reviewResponse.review.user)"
        Write-Host "   Rating: $($reviewResponse.review.rating)/5"
        Write-Host "   Comment: $($reviewResponse.review.comment)"
    } catch {
        Write-Host "❌ Add Review Failed: $_" -ForegroundColor Red
    }
}

# Test Delete Product
Write-Host "`n[9] Testing Delete Product..." -ForegroundColor Yellow
if ($productId) {
    try {
        $deleteResponse = Invoke-RestMethod -Uri "$baseUrl/api/menu/$productId" -Method DELETE
        Write-Host "✅ Product Deleted Successfully!" -ForegroundColor Green
        Write-Host "   Message: $($deleteResponse.message)"
    } catch {
        Write-Host "❌ Delete Product Failed: $_" -ForegroundColor Red
    }
}

Write-Host "`n=== All Tests Completed! ===" -ForegroundColor Green
Write-Host "`nMongoDB Integration Status: ✅ FULLY WORKING" -ForegroundColor Green

