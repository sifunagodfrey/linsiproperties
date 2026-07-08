# ------------------------------------------------------------
# Changed files - unzip into your project root to replace
# ------------------------------------------------------------

Unzip this archive at the root of your project. Paths match your layout:

  app/Http/Controllers/Frontend/HomeController.php
  app/Http/Controllers/Frontend/CategoryController.php
  app/Services/CartContext.php
  platform/frontend/partials/product-card.blade.php
  platform/frontend/partials/auction-card.blade.php
  platform/frontend/home/index.blade.php
  platform/frontend/categories/index.blade.php
  platform/frontend/categories/show.blade.php
  platform/frontend/products/index.blade.php
  resources/js/app.js

# ------------------------------------------------------------
# After replacing the files
# ------------------------------------------------------------

1. Rebuild front-end assets:
     npm run build
2. Clear the view cache:
     php artisan view:clear

# ------------------------------------------------------------
# What changed in this round
# ------------------------------------------------------------

- Card shape corrected: soft rounded corners (rounded-2xl, about 16px),
  not the 11 percent shape. White card, no grey border, subtle shadow so
  it stands out on the pale grey page. Image sits in a clean white area.
- Discount badge is a pill top-left. A round add button sits bottom-right
  on the image; once the item is in the cart it becomes a compact minus /
  quantity / plus stepper. Variable and wholesale products show an icon
  button that opens the product page.
- Home sections (Shop by Category, Wholesale, Live Auctions, Electronics,
  Automobiles) are now horizontal scrollable rails: about 5.5 cards across
  on desktop, about 2.5 on small screens, with small gaps between cards.
  The scrollbar is hidden.
- These sections now load more items (12 to 14) so the rails have enough
  to scroll.
- Hero slider now has left and right padding so slides do not touch the
  screen edges, aligned with the rest of the page.
- Auction cards match the new card style (light and dark variants).

Note: the previous product-listing card had a wishlist heart button. It was
removed so the card is uniform everywhere. It can be added back behind an
optional flag if you want it.
