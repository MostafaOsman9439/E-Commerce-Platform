-- Run this in the Supabase SQL Editor after 004_seed_products.sql.
-- Existing image URLs are matched by product title. Added products are inserted
-- only when their title is not already present, so this script can be rerun safely.
begin;

update public.products as product
set image = catalog.image
from (
  values
    ('Classic Steel Watch', 'https://images.unsplash.com/photo-1523170335258-f5ed11844a49?auto=format&fit=max&w=600&q=80'),
    ('Minimal Black Watch', 'https://images.unsplash.com/photo-1434056886845-dac89ffe9b56?auto=format&fit=max&w=600&q=80'),
    ('Sport Digital Watch', 'https://images.unsplash.com/photo-1579586337278-3befd40fd17a?auto=format&fit=max&w=600&q=80'),
    ('Gold Tone Watch', 'https://images.unsplash.com/photo-1604242692760-2f7b0c26856d?auto=format&fit=max&w=600&q=80'),
    ('Leather Bifold Wallet', 'https://images.unsplash.com/photo-1614330315526-166f2d71e544?auto=format&fit=max&w=600&q=80'),
    ('Slim Card Holder', 'https://images.unsplash.com/photo-1601592996763-f05c9c80a7f1?auto=format&fit=max&w=600&q=80'),
    ('Travel Wallet', 'https://images.unsplash.com/photo-1586441133374-ed1cb4007a47?auto=format&fit=max&w=600&q=80'),
    ('Braided Leather Bracelet', 'https://images.pexels.com/photos/18039203/pexels-photo-18039203.jpeg?cs=srgb&dl=pexels-katia-miasoed-624959709-18039203.jpg&fm=jpg'),
    ('Aviator Sunglasses', 'https://images.unsplash.com/photo-1567473810954-507d59716c25?auto=format&fit=max&w=600&q=80'),
    ('Silk Pocket Square', 'https://images.unsplash.com/photo-1776127839720-c0ab710d9d37?auto=format&fit=max&w=600&q=80'),
    ('Leather Belt', 'https://images.unsplash.com/photo-1664286074176-5206ee5dc878?auto=format&fit=max&w=600&q=80'),
    ('Watch Winder Box', 'https://images.unsplash.com/photo-1549315309-f0857a904065?auto=format&fit=max&w=600&q=80')
) as catalog(title, image)
where lower(product.title) = lower(catalog.title);

insert into public.products (title, price, description, category, image, stock)
select catalog.title, catalog.price, catalog.description, catalog.category, catalog.image, catalog.stock
from (
  values
    ('Vintage Digital Watch', 49.00, 'A retro digital watch with an easy-to-read display.', 'watches', 'https://images.unsplash.com/photo-1761284976242-d55d1e339805?auto=format&fit=max&w=600&q=80', 18),
    ('Modern Fitness Smartwatch', 89.00, 'A smart watch with a clear display for everyday use.', 'watches', 'https://images.unsplash.com/photo-1579586337278-3befd40fd17a?auto=format&fit=max&w=600&q=80', 14),
    ('Black Leather Bifold Wallet', 42.00, 'A classic black leather wallet with multiple card slots.', 'wallets', 'https://images.unsplash.com/photo-1579014134953-1580d7f123f3?auto=format&fit=max&w=600&q=80', 20),
    ('Brown Leather Bifold Wallet', 42.00, 'A warm brown leather wallet for everyday carry.', 'wallets', 'https://images.unsplash.com/photo-1620109176813-e91290f6c795?auto=format&fit=max&w=600&q=80', 20),
    ('Gray and Brown Messenger Bag', 79.00, 'A practical crossbody bag with a neutral two-tone finish.', 'accessories', 'https://images.unsplash.com/photo-1571689936114-b16146c9570a?auto=format&fit=max&w=600&q=80', 10),
    ('Gold Frame Aviator Sunglasses', 64.00, 'Classic aviator frames with a gold-tone finish.', 'accessories', 'https://images.unsplash.com/photo-1567473810954-507d59716c25?auto=format&fit=max&w=600&q=80', 16),
    ('Silver Frame Aviator Sunglasses', 64.00, 'Timeless aviator frames with a silver-tone finish.', 'accessories', 'https://images.unsplash.com/photo-1589642380614-4a8c2147b857?auto=format&fit=max&w=600&q=80', 16),
    ('Silver Beaded Bracelet', 24.00, 'A simple silver-tone bracelet with polished beads.', 'accessories', 'https://images.unsplash.com/photo-1612473078715-923c0069e0c2?auto=format&fit=max&w=600&q=80', 24)
) as catalog(title, price, description, category, image, stock)
where not exists (
  select 1
  from public.products as existing
  where lower(existing.title) = lower(catalog.title)
);

commit;
