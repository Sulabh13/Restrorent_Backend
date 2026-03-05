import Product from "../models/ProductMenu.js";

// ✅ Create Product
export const createProduct = async (req, res) => {
  try {
    const { name, description, price, category, image_url } = req.body;

    if (!name || !description || !price || !category || !image_url) {
      return res.status(400).json({ message: "All fields are required" });
    }

    const product = await Product.create({
      name,
      description,
      price,
      category,
      image_url
    });

    res.status(201).json({ message: "Product created successfully", product });
  } catch (error) {
    console.error("Create Product Error:", error);
    res.status(500).json({ message: "Failed to create product", error: error.message });
  }
};

// ✅ Get All Products
export const getAllProducts = async (req, res) => {
  try {
    const products = await Product.find().sort({ createdAt: -1 });
    res.status(200).json(products);
  } catch (error) {
    console.error("Fetch Products Error:", error);
    res.status(500).json({ message: "Failed to fetch products", error: error.message });
  }
};

// ✅ Get Product by ID
export const getProductById = async (req, res) => {
  const { id } = req.params;
  try {
    const product = await Product.findById(id);
    
    if (!product) {
      return res.status(404).json({ message: "Product not found" });
    }
    
    res.status(200).json(product);
  } catch (error) {
    console.error("Get Product Error:", error);
    res.status(500).json({ message: "Failed to get product", error: error.message });
  }
};

// ✅ Update Product
export const updateProduct = async (req, res) => {
  const { id } = req.params;
  const { name, description, price, category, image_url } = req.body;

  try {
    const product = await Product.findByIdAndUpdate(
      id,
      { name, description, price, category, image_url },
      { new: true, runValidators: true }
    );

    if (!product) {
      return res.status(404).json({ message: "Product not found" });
    }

    res.status(200).json({ message: "Product updated successfully", product });
  } catch (error) {
    console.error("Update Product Error:", error);
    res.status(500).json({ message: "Failed to update product", error: error.message });
  }
};

// ✅ Delete Product
export const deleteProduct = async (req, res) => {
  const { id } = req.params;
  try {
    const product = await Product.findByIdAndDelete(id);
    
    if (!product) {
      return res.status(404).json({ message: "Product not found" });
    }

    res.status(200).json({ message: "Product deleted successfully" });
  } catch (error) {
    console.error("Delete Product Error:", error);
    res.status(500).json({ message: "Failed to delete product", error: error.message });
  }
};

// ✅ Add Review to Product
export const addReviewToProduct = async (req, res) => {
  const { id } = req.params; // Product ID
  const { user, rating, comment } = req.body;

  if (!user || !rating || !comment) {
    return res.status(400).json({ message: "User, rating, and comment are required" });
  }

  try {
    // Find product
    const product = await Product.findById(id);

    if (!product) {
      return res.status(404).json({ message: "Product not found" });
    }

    // Add review to product's reviews array
    const review = {
      user,
      rating,
      comment
    };

    product.reviews.push(review);
    await product.save();

    res.status(201).json({ message: "Review added successfully", review: product.reviews[product.reviews.length - 1] });
  } catch (error) {
    res.status(500).json({ message: "Error adding review", error: error.message });
  }
};
