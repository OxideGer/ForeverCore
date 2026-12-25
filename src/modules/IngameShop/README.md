# Trade Prince's Treasures - The In-Game Shop

An optional module: an extended shop for the client's own Store window. The core has a simple shop; while this module is switched on, the
core's shop steps back by itself, and it is back as soon as the module is off.

- Build: `-DBUILD_INGAME_SHOP=1` (off by default)
- Settings: `conf/ingame_shop.conf.dist`, copy it to `worldserver.conf.d/ingame_shop.conf` and set `IngameShop.Enable = 1`
- Products: the core's world tables `shop_group`, `shop_product` and `shop_product_action`; `.shop reload` reads them again

Players pay with points. They earn them by playing or get them from the server owner. **There is no payment with real money, on purpose.**

## What it adds to the core's shop

- **Earning points:** daily bonus, time played, levels, dungeon, raid and world bosses, achievements. Each with its own value, a daily cap and
  a minimum level. Bots earn nothing.
- **Sales:** a discount for the whole shop, on chosen weekdays if you like, and discounts for single products.
- **Limited offers:** from and until a date, a number per account or per day, a minimum level (`shop_product_rule`).
- **Voucher codes** with a number of uses and an end date. Five wrong codes stop an account for ten minutes.
- **Gifts** of points between players, with a daily limit (off by default).
- **Switches** for each kind of product, from items to boosts, and for the Gold Market.
- **History** of all points, and statistics for the server owner.
- **Safer purchases:** a purchase only goes through when the points were really taken, also when several realms share the accounts.

## Commands (besides the core's `.shop reload|points|balance|boost|goldlist|goldcancel`)

| Command | Who | What |
|---|---|---|
| `.shop mine` | players | points, and how to earn more |
| `.shop history` | players | the last ten entries |
| `.shop redeem <code>` | players | use a voucher |
| `.shop gift <character> <points>` | players | give points away |
| `.shop voucher <points> [uses] [days] [code]` | game masters | make a voucher |
| `.shop vouchers` | game masters | open vouchers |
| `.shop stats` | game masters | the last 30 days |

## Database

The module makes its tables itself: `shop_product_rule` (world), `shop_points_log`, `shop_voucher`, `shop_voucher_use` (auth), and the column
`LastPurchase` in `account_shop_points`. Nothing of the core's shop is changed.

`sql/custom/world/2026_12_25_80_world_ingame_shop_examples.sql` fills the shop with 42 more products as examples: mounts, companions, bags,
professions, titles, a discount, a limited offer and limits per account and day. Change them as you like.

    -- product 10 for half the price until New Year, twice per account
    INSERT INTO shop_product_rule (ProductID, EndTime, Discount, LimitPerAccount) VALUES (10, '2027-01-01', 50, 2);
