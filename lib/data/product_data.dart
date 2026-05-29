import 'package:flutter_application_1/models/product_model.dart';

/// Single source of truth for all FashionStore product data.
/// All products that were previously hardcoded in the UI screens live here.
const List<Product> allProducts = [
  // ── Outerwear ──────────────────────────────────────────────────────────────
  Product(
    id: 'p001',
    name: 'Pink Wool Blend Coat',
    description:
        'A luxurious wool-blend coat in a soft blush pink. Perfect for '
        'staying warm while looking effortlessly chic. Features a classic '
        'lapel collar and a relaxed silhouette.',
    price: 120.00,
    rating: 4.8,
    imageUrl:
        'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f'
        '?q=80&w=600&auto=format&fit=crop',
    category: 'Outerwear',
    sizes: ['S', 'M', 'L', 'XL'],
    colors: ['#F4A7B9', '#1E1E1E', '#6D8B9E', '#6D4C41'],
    isNew: true,
  ),

  Product(
    id: 'p002',
    name: 'Classic Denim Jacket',
    description:
        'A timeless denim jacket with a slightly oversized fit. Goes with '
        'everything in your wardrobe — pair over a dress or with jeans '
        'for a casual double-denim look.',
    price: 95.00,
    rating: 4.6,
    imageUrl:
        'https://images.unsplash.com/photo-1601762603339-fd61e28b698a'
        '?q=80&w=600&auto=format&fit=crop',
    category: 'Outerwear',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colors: ['#5C7DA8', '#1E1E1E', '#A0A0A0'],
    isNew: false,
  ),

  // ── Dresses ────────────────────────────────────────────────────────────────
  Product(
    id: 'p003',
    name: 'Floral Summer Dress',
    description:
        'A lightweight floral midi dress perfect for warm days. Features '
        'a flattering A-line silhouette, adjustable spaghetti straps, and '
        'a delicate floral print throughout.',
    price: 85.00,
    rating: 4.5,
    imageUrl:
        'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1'
        '?q=80&w=600&auto=format&fit=crop',
    category: 'Dress',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#E8C4C4', '#F7E7CE', '#C8E6C9'],
    isNew: true,
  ),

  Product(
    id: 'p004',
    name: 'Elegant Evening Gown',
    description:
        'A floor-length evening gown with a sleek satin finish. The '
        'deep V-neckline and open back make this a show-stopping choice '
        'for formal events and black-tie occasions.',
    price: 199.00,
    rating: 4.9,
    imageUrl:
        'https://images.unsplash.com/photo-1539008835657-9e8e9680c956'
        '?q=80&w=600&auto=format&fit=crop',
    category: 'Dress',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colors: ['#1E1E1E', '#8B1818', '#2C3E50'],
    isNew: false,
  ),

  // ── Tops ───────────────────────────────────────────────────────────────────
  Product(
    id: 'p005',
    name: 'Casual Knit Sweater',
    description:
        'A soft, cozy knit sweater with a relaxed crew-neck cut. Made '
        'from a premium cotton-blend fabric that keeps you comfortable '
        'from morning to evening.',
    price: 65.00,
    rating: 4.3,
    imageUrl:
        'https://images.unsplash.com/photo-1576566588028-4147f3842f27'
        '?q=80&w=600&auto=format&fit=crop',
    category: 'Tops',
    sizes: ['S', 'M', 'L', 'XL'],
    colors: ['#F4A7B9', '#BEIGE', '#1E1E1E', '#8B7355'],
    isNew: false,
  ),

  Product(
    id: 'p006',
    name: 'Silk Blouse',
    description:
        'An elegant silk blouse with a relaxed fit and subtle sheen. '
        'The soft drape and minimalist design make it easy to dress up '
        'for work or style casually at the weekend.',
    price: 75.00,
    rating: 4.7,
    imageUrl:
        'https://images.unsplash.com/photo-1554412933-514a83d2f3c8'
        '?q=80&w=600&auto=format&fit=crop',
    category: 'Tops',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#FFFFFF', '#FDE8E8', '#1E1E1E', '#C8B89A'],
    isNew: true,
  ),

  // ── Bottoms ────────────────────────────────────────────────────────────────
  Product(
    id: 'p007',
    name: 'Flared Mini Skirt',
    description:
        'A fun and flirty mini skirt with a flattering flared hem. '
        'Features a comfortable elasticated waistband and is crafted '
        'from a lightweight fabric perfect for warmer seasons.',
    price: 55.00,
    rating: 4.4,
    imageUrl:
        'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa'
        '?q=80&w=600&auto=format&fit=crop',
    category: 'Bottoms',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#8B1818', '#1E1E1E', '#F4A7B9'],
    isNew: false,
  ),

  Product(
    id: 'p008',
    name: 'Wide-Leg Trousers',
    description:
        'Sophisticated wide-leg trousers with a high-rise waist and '
        'clean tailored finish. Versatile enough to be worn in the office '
        'or dressed down for a chic everyday look.',
    price: 89.00,
    rating: 4.5,
    imageUrl:
        'https://images.unsplash.com/photo-1594938298603-c8148c4b4a90'
        '?q=80&w=600&auto=format&fit=crop',
    category: 'Bottoms',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colors: ['#1E1E1E', '#8B7355', '#F5F5F5'],
    isNew: true,
  ),
];
