-- Замените YOUR_EMAIL на свой email (в трёх местах), маленькими буквами
create table products (
  id bigint generated always as identity primary key,
  title text not null default '',
  price int not null default 0,
  sizes text not null default 'S, M, L, XL',
  photo text not null default ''
);
alter table products enable row level security;
create policy "read" on products for select using (true);
create policy "owner" on products for all to authenticated
  using ((auth.jwt()->>'email') = 'YOUR_EMAIL')
  with check ((auth.jwt()->>'email') = 'YOUR_EMAIL');
grant select on products to anon;
grant select, insert, update, delete on products to authenticated;

insert into storage.buckets (id, name, public) values ('photos','photos',true);
create policy "owner photos" on storage.objects for insert to authenticated
  with check (bucket_id = 'photos' and (auth.jwt()->>'email') = 'YOUR_EMAIL');

insert into products (title, price, sizes) values
 ('Худи оверсайз',6900,'S, M, L, XL'),
 ('Футболка с принтом',2900,'S, M, L, XL'),
 ('Карго-брюки',5900,'S, M, L, XL'),
 ('Кепка с вышивкой',1900,'Один размер');
