# Restaurant Backend API - MongoDB Edition

## 🎉 Migration Complete!

Your backend has been successfully migrated from Supabase to **MongoDB Atlas**. All features are fully functional and tested.

## ✅ What's Working

- ✅ **Admin Authentication**
  - Signup with password hashing
  - Login with credential verification
  
- ✅ **Product Management**
  - Create products
  - Read all products
  - Read single product by ID
  - Update products
  - Delete products
  
- ✅ **Review System**
  - Add reviews to products
  - Reviews stored as embedded documents
  
- ✅ **MongoDB Integration**
  - Connected to MongoDB Atlas Cloud
  - Data persisted in `restaurant_db` database
  - Two collections: `admins` and `products`

## 🚀 Quick Start

### 1. Install Dependencies
```bash
npm install
```

### 2. Environment Variables
Your `.env` file is already configured:
```
MONGO_URL=mongodb+srv://kumarsulabh2003_db_user:Sulabh%40123@cluster0.jzdoijb.mongodb.net/restaurant_db
PORT=5000
```

### 3. Start the Server
```bash
npm start
```

For development with auto-reload:
```bash
npm run dev
```

### 4. Test All Endpoints
Run the automated test script:
```bash
.\test-api.ps1
```

## 📡 API Endpoints

### Base URL
```
http://localhost:5000
```

### Admin Routes

#### Signup
```http
POST /api/auth/signup
Content-Type: application/json

{
  "name": "Admin Name",
  "email": "admin@example.com",
  "password": "password123"
}
```

#### Login
```http
POST /api/auth/login
Content-Type: application/json

{
  "email": "admin@example.com",
  "password": "password123"
}
```

### Product Routes

#### Create Product
```http
POST /api/menu
Content-Type: application/json

{
  "name": "Product Name",
  "description": "Description",
  "price": 19.99,
  "category": "Category",
  "image_url": "https://example.com/image.jpg"
}
```

#### Get All Products
```http
GET /api/menu
```

#### Get Product by ID
```http
GET /api/menu/{product_id}
```

#### Update Product
```http
PUT /api/menu/{product_id}
Content-Type: application/json

{
  "name": "Updated Name",
  "description": "Updated Description",
  "price": 24.99,
  "category": "Updated Category",
  "image_url": "https://example.com/image.jpg"
}
```

#### Delete Product
```http
DELETE /api/menu/{product_id}
```

#### Add Review
```http
POST /api/menu/{product_id}/reviews
Content-Type: application/json

{
  "user": "User Name",
  "rating": 5,
  "comment": "Great product!"
}
```

## 📂 Project Structure

```
RestroRent_Backend/
├── config/
│   └── database.js          # MongoDB connection
├── controllers/
│   ├── adminController.js   # Admin auth logic (MongoDB)
│   └── productMenuController.js  # Product CRUD (MongoDB)
├── middleware/
│   └── errorMiddleware.js
├── models/
│   ├── adminModel.js        # Admin Mongoose schema
│   └── ProductMenu.js       # Product Mongoose schema
├── routes/
│   ├── adminRoutes.js       # Admin endpoints
│   └── productMenuRoutes.js # Product endpoints
├── .env                     # Environment variables
├── server.js                # Main application file
├── package.json
├── test-api.ps1            # Automated test script
└── MONGODB_MIGRATION_COMPLETE.md  # Detailed migration docs
```

## 🗄️ Database Schema

### Admins Collection
```javascript
{
  _id: ObjectId,
  name: String,
  email: String (unique),
  password: String (hashed),
  createdAt: Date,
  updatedAt: Date
}
```

### Products Collection
```javascript
{
  _id: ObjectId,
  name: String,
  description: String,
  price: Number,
  category: String,
  image_url: String,
  reviews: [
    {
      user: String,
      rating: Number (1-5),
      comment: String,
      createdAt: Date,
      updatedAt: Date
    }
  ],
  createdAt: Date,
  updatedAt: Date
}
```

## 🔧 Technologies Used

- **Node.js** - Runtime
- **Express.js** - Web framework
- **MongoDB Atlas** - Cloud database
- **Mongoose** - ODM for MongoDB
- **bcryptjs** - Password hashing
- **dotenv** - Environment variables
- **cors** - Cross-origin resource sharing

## 📝 Changes from Supabase

| Aspect | Before (Supabase) | After (MongoDB) |
|--------|-------------------|-----------------|
| Database | Supabase PostgreSQL | MongoDB Atlas |
| Connection | `createClient()` | `mongoose.connect()` |
| Queries | Supabase SDK | Mongoose methods |
| ID Field | `id` (UUID) | `_id` (ObjectId) |
| Reviews | Separate table | Embedded in products |
| Dependencies | `@supabase/supabase-js` | `mongoose` |

## 🧪 Testing Results

All endpoints tested and working:
- ✅ Admin signup
- ✅ Admin login
- ✅ Create product
- ✅ Get all products
- ✅ Get product by ID
- ✅ Update product
- ✅ Delete product
- ✅ Add review to product

## 🔐 Security

- Passwords are hashed using bcrypt (10 salt rounds)
- MongoDB URL uses encoded password (`@` → `%40`)
- Environment variables stored in `.env` file (gitignored)

## 📞 Support

If you encounter any issues:

1. Check MongoDB connection string in `.env`
2. Ensure server is running: `npm start`
3. Verify MongoDB Atlas cluster is active
4. Check console for error messages

## 🎯 Next Steps

Your backend is ready! You can now:
1. Connect your frontend to these endpoints
2. Add more features (JWT auth, file uploads, etc.)
3. Deploy to production (Heroku, Railway, etc.)
4. Add more validation and error handling

---

**Status**: ✅ Fully Migrated and Operational  
**Database**: MongoDB Atlas (`restaurant_db`)  
**Last Updated**: November 20, 2025

