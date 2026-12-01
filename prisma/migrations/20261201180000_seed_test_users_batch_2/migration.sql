-- DỮ LIỆU TEST: thêm 200 tài khoản (đợt 2) MEMBER có dữ liệu giống người dùng thật.
-- Dùng chung một mật khẩu (chỉ lưu bcrypt hash). Username đã tồn tại thì bỏ qua.
-- Mọi dữ liệu liên quan chỉ gắn với tài khoản do chính migration này tạo.
-- Ngày tính theo thời điểm chạy migration, giờ Việt Nam (giống streak.service.js).
-- Ngày tham gia từ 01/10/2026 đến hết 30/11/2026 (giờ Việt Nam), mọi hoạt động đều sau ngày này.
-- Không tạo avatar, đơn hàng và tủ đồ.
-- Xu 0-50 là số dư ngẫu nhiên, không đối soát với lịch sử nhận/tiêu xu.

-- 1. Tài khoản: xu 0-50, chuỗi 1-10, đăng nhập hôm nay (60%) hoặc hôm qua (40%)
CREATE TEMP TABLE "_seed_users" AS
WITH inserted AS (
  INSERT INTO "users" ("id", "username", "password", "role", "gender", "coins",
                       "streak", "lastLoginDate", "createdAt", "updatedAt")
  SELECT t."id", t."username", '$2a$10$pL8ti4dVtWsIU/DtfwhmBO1NTjls.cjIphIoU0UmQm/HhCw4QjU7y', 'MEMBER'::"UserRole",
    (ARRAY['MALE', 'MALE', 'FEMALE', 'FEMALE', 'OTHER', NULL])[1 + floor(random() * 6)::INT],
    floor(random() * 51)::INT,
    1 + floor(random() * 10)::INT,
    to_char((now() AT TIME ZONE 'Asia/Ho_Chi_Minh')::DATE
      - CASE WHEN random() < 0.6 THEN 0 ELSE 1 END, 'YYYY-MM-DD'),
    (TIMESTAMPTZ '2026-10-01 00:00:00+07' AT TIME ZONE 'UTC')
      + random() * (INTERVAL '61 days' - INTERVAL '1 second'),
    now() AT TIME ZONE 'UTC'
  FROM (VALUES
  ('c8053afe-e166-5cfd-8eaa-4b16b9529566', 'linhtran2000'),
  ('db9b6451-ea89-5479-a485-192580af3ac8', 'linhhoang28'),
  ('6cd93ccb-2ba8-583b-ad7c-2ca44a0233d5', 'linhnguyen2008'),
  ('cbc42369-2c75-56f1-8056-95610577377e', 'linhnguyen09'),
  ('da094e73-bd84-5cb1-98a7-bd096d2b6de0', 'linhduong2001'),
  ('d1437ddb-6ebe-57e0-bdca-f3dd8275564f', 'linhdang2006'),
  ('331c9df4-853f-55bd-ab21-b2e1e6f0dc61', 'linhduong08'),
  ('e7e2a913-a537-56ee-af55-0f5cc43e6933', 'linhdang2014'),
  ('c7836a96-f06b-53aa-8342-3a378ac7342a', 'linhhoang16'),
  ('16cbc6bc-076d-5bd9-87ec-055c6c327e10', 'linhhuynh13'),
  ('850e2abc-452f-5fe2-8baa-53b00729c2da', 'trangpham08'),
  ('5bcd2242-66fc-50d3-ae7c-193e438cdcc7', 'trangpham1998'),
  ('a84a36f5-b8dd-5635-810f-dcfb31a24a4e', 'trangtran23'),
  ('4ef7fe23-0452-554f-999d-7698a5fe116f', 'tranghuynh15'),
  ('5aa15a85-0dac-5334-8180-cf773590e8b8', 'trangdang2000'),
  ('af3df4ec-f4ea-5d14-b9a1-b44bd8b4aaca', 'trangbui18'),
  ('969dc5d5-f801-530f-9303-a6573f30fbf2', 'trangle23'),
  ('9b393624-db7e-58d5-b91b-d9ff83ccef63', 'trangdinh1994'),
  ('ab37d81d-5642-5326-844c-15d5f5a00332', 'trangdang2015'),
  ('b8534334-1c8e-5b02-b50e-94b5ed370b34', 'trangduong04'),
  ('a76bb151-d85b-5b72-ac6e-3b5025279113', 'huongdo25'),
  ('a34c5a86-6b2c-5bec-bde9-70f6263085b2', 'huongdo2002'),
  ('f3aee406-fe51-58d1-a96a-2538814f0f5e', 'huongnguyen18'),
  ('9068d583-73fc-51a3-b404-29d06b7058a3', 'huongphan2009'),
  ('cb671371-d8d5-5d46-a36a-39036f2d9136', 'huongtran17'),
  ('6a507c2a-a4f2-537d-bc50-015de0962dd7', 'huongle10'),
  ('94c61712-3c61-590c-8ee3-d295ba7be2b2', 'huongtran01'),
  ('6ab5b407-48aa-5d63-8998-2f5c67c45213', 'huongcao1995'),
  ('10291a33-594e-5af0-a05f-e5907f2c1a90', 'huonghoang01'),
  ('f7382a71-0f7e-5064-b1e4-52682308c40b', 'huonghuynh14'),
  ('ea0bea60-d78c-58f2-b17b-4802bc0142de', 'thaovu2008'),
  ('bb42b538-2c0a-50f4-9dc7-9d803a00be52', 'thaohoang04'),
  ('2b3e5bc6-d2be-52d3-a8f8-b5eacc436d78', 'thaoduong1995'),
  ('b7bfd20a-e1ee-500e-84d7-4ee2a3115a59', 'thaonguyen1996'),
  ('ed646f9c-deb1-5bd1-b678-998c683ae964', 'thaongo2009'),
  ('087cc014-2800-516c-abe2-127fe10001dd', 'thaovu2014'),
  ('2844b535-c08d-5731-a9b5-eb2a390a7cd4', 'thaohuynh03'),
  ('4c8cc2d6-de3d-553a-b349-3604fca0de1e', 'thaovu2005'),
  ('7cf076cc-795b-5d58-86e9-19b3010a43f5', 'thaoho2014'),
  ('a68a9f1b-a8f8-5923-8f47-20a2fdf2c2d7', 'thaotran31'),
  ('c8f650de-1df7-5bc4-b217-00fde9008d11', 'namtran08'),
  ('e6edfa7c-e58f-5a83-9514-1b101dced236', 'namhoang2007'),
  ('4925f7ec-61df-5ba5-96ef-6572aa2fecc1', 'namhuynh13'),
  ('efafe00f-c37b-5172-b4bd-c323a4585e23', 'namnguyen19'),
  ('d2dc8fae-ff3d-5b15-8582-f3fadd0feefb', 'namdo2009'),
  ('35843d92-af34-5a46-aaec-82176bcfc2a5', 'namduong1998'),
  ('3f8e973e-d08c-50ba-900f-103ac56f6e62', 'namtran2010'),
  ('978e911f-9cee-5261-9999-41430316e2e2', 'namtrinh2006'),
  ('9b00e29b-caa3-53ae-a1be-f5d6cc2caf18', 'namtran23'),
  ('49e47141-00af-53dc-a52c-fa3b6fb8142a', 'namduong28'),
  ('7232b3dd-4417-5dd3-a942-c947af05a91d', 'tuanbui27'),
  ('1781b7b4-ba98-5230-9d15-6717c4ca4f7d', 'tuanvu16'),
  ('66e09973-873f-58d9-ab86-5e5d034bd1d5', 'tuanmai06'),
  ('c64e25f9-1160-591a-9621-aec2f5cebce0', 'tuanngo2004'),
  ('ee26cddd-053c-5121-b3fb-c4e7d917b6b4', 'tuanho19'),
  ('6c90d473-2ce7-5a8d-89fa-6b1a06b49992', 'tuanhuynh2013'),
  ('68145586-fca7-595e-ba9d-97ae5f1c6ef3', 'tuanpham01'),
  ('cde0701e-fc14-5c8d-9e4a-020e5a425ebf', 'tuancao18'),
  ('525f068a-8288-5ebd-adb1-ba83d64237f5', 'tuanle2005'),
  ('823896b0-5495-563c-b4e1-6ef8138f20dc', 'tuanvo26'),
  ('5c6bb5f5-ccf4-5e26-9825-11b8e1e92feb', 'longvo07'),
  ('0acc99ea-e3a6-5597-a8ad-0c38f34be435', 'longnguyen08'),
  ('93ef9bdc-4759-5baa-8b2a-6e49611048f1', 'longbui05'),
  ('d2060c68-8868-5199-a642-c0f31fb2e7bc', 'longmai22'),
  ('c812a4cd-e19a-5369-853d-13490953d875', 'longcao2010'),
  ('2b0eeb77-d78b-541d-83ae-5d44bb52580a', 'longdinh11'),
  ('25cae41f-b8c1-5369-ae2f-8716d6565ed3', 'longtrinh26'),
  ('d40e5aa6-19f3-540c-8ba1-40126040df0b', 'longcao14'),
  ('ad9b8561-f308-5005-9714-ef8bfd02ab68', 'longhuynh18'),
  ('883abc74-8029-5346-aff2-1095beebcc65', 'longphan2007'),
  ('f976874b-4efc-5345-91a5-b9cc92342094', 'haile19'),
  ('2757e198-9408-5624-8e57-f6528e7e323b', 'haihoang1998'),
  ('cc802f3f-cfc4-5adf-91bb-eb1a57a5488f', 'haicao25'),
  ('ec1ff2d7-5a04-5574-b563-153c0a603f1a', 'hainguyen02'),
  ('1f4a9e61-9be9-5ea7-a101-6277a33bed7a', 'haihuynh1994'),
  ('d32f17c0-3b25-58bf-8110-f58068b56d76', 'haivu2015'),
  ('74a60125-9fb6-5ef9-b08d-c326d6d79b31', 'haibui1998'),
  ('cd7d3414-33d1-5a57-ad97-2afcf60e1617', 'haiduong1994'),
  ('ed337f63-51c9-5d7a-8414-90c0d014d19f', 'haido2005'),
  ('911b465a-0976-57b3-a1c4-983fd29c2b62', 'haihoang18'),
  ('eb281976-3b85-5981-abe4-2179697ea228', 'phuongle1997'),
  ('8da080a1-fce5-536e-9487-8f977a286590', 'phuonghuynh07'),
  ('ea497ac1-65f1-505d-b689-83cfdde3efc6', 'phuongcao26'),
  ('b674708e-aac7-5032-9003-5417865d86e8', 'phuongvo29'),
  ('d299ba87-1f2d-55a0-a70e-a9bc860024ea', 'phuongvu1999'),
  ('c697bdda-27d2-57dc-9854-6d228dfc8701', 'phuongly2010'),
  ('e9a0f82d-714a-55db-8baf-d1fb7b6357f4', 'phuongho12'),
  ('63520b18-713f-5909-84a8-2e2a469cd924', 'phuonghoang31'),
  ('cc551bf7-a5ca-5a3a-9e26-7dfffe15feec', 'phuongphan2004'),
  ('4fb8475b-3a0b-582c-8136-576f66829076', 'phuongly21'),
  ('e8290a4b-943d-57b6-bcd3-d7db22a94ed4', 'vyhuynh31'),
  ('2133f437-dce5-5e5b-bb4d-2f19cd50e85f', 'vypham2007'),
  ('13930410-8032-5491-af38-e1b905812836', 'vyle23'),
  ('b740222e-c66a-5b57-9eef-10fb621233cb', 'vyhoang2000'),
  ('9a698192-d0dd-5f84-ab4f-30ab58eda615', 'vyhoang20'),
  ('2a4b7601-cfae-5317-aa45-7c04bbb6b6fe', 'vypham16'),
  ('25b7d3c1-a792-509c-8c3e-b6579c69611f', 'vyphan24'),
  ('b6ab8866-1165-57bc-88f7-f23fdb3600bb', 'vytrinh1995'),
  ('2a8fd2b1-2f22-5c04-801b-df381199a48c', 'vycao08'),
  ('2b9a22df-3034-5edf-8563-9766189f2780', 'vybui1996'),
  ('284ef22e-e6c3-53d6-b460-c28ca0123a70', 'nhinguyen2001'),
  ('e8d6b5b9-bfcc-57bf-9f0d-ba986d794040', 'nhile2001'),
  ('9be9f308-973a-53f6-acca-c44b379caebf', 'nhicao2008'),
  ('7ba09a53-a54c-552e-8e46-809744b29258', 'nhicao2002'),
  ('5cb3ef7c-abe6-5390-ba7f-7d8604abe293', 'nhidinh05'),
  ('c9b867b6-c93e-52f4-b94c-82a9c412d2fc', 'nhingo28'),
  ('9d2d0c14-16fc-5ebe-aa26-ca6973582e84', 'nhingo17'),
  ('12d40492-2448-5d53-b44e-39ad5c196a11', 'nhido31'),
  ('d778173b-d024-5a45-9f3b-504a8f18963a', 'nhidang2002'),
  ('2ef529a6-a556-54a3-9316-84fa7f0fad78', 'nhiduong14'),
  ('00ac56ea-1eaf-59b6-bc3d-11ac669dec9b', 'tamphan16'),
  ('ae59eda8-dbbf-5a32-8140-ba6c2f928d32', 'tambui08'),
  ('5a39080c-ebbc-51cd-8891-f954852c7930', 'tamcao27'),
  ('c0ab951e-9d40-54c2-9dfc-d7cd96e6ee20', 'tambui2010'),
  ('34160508-1543-551d-9822-90c8789f1727', 'tampham27'),
  ('f519ac5e-db21-53fb-9e46-8c72e5fe0123', 'tamnguyen2014'),
  ('cd71f7fd-8a15-5a7e-934f-260535ce9bc0', 'tampham31'),
  ('648c8767-c55e-5dbf-a9ec-f0476ddbd0c9', 'tamhoang24'),
  ('7fbca91a-6849-551a-9f93-3c27c407cfc0', 'tamduong1997'),
  ('d650642f-4142-59d2-9f5b-4ed83191f48a', 'tamngo21'),
  ('6c37f5d4-1f4d-5f08-85f1-a12feab12186', 'baodo1994'),
  ('029ed4cf-c001-50e2-9d7f-9276264cd465', 'baodinh1995'),
  ('553624a3-9e3b-5743-8b23-d9d634eb891f', 'baodang2011'),
  ('e03eddb7-d253-562d-a2b9-347893f19bd8', 'baovo20'),
  ('fd1684a5-aa22-5ccb-b2e9-54d306876055', 'baophan23'),
  ('68fa70f8-66f3-5df2-a99a-75cd42189e0e', 'baoduong07'),
  ('22a9ff9e-7141-5369-a430-0773a6673970', 'baopham06'),
  ('763dc70d-7e31-51d8-8e6f-1527790f53b2', 'baoho27'),
  ('396822bf-e3c2-58f5-9e0e-fc5bfeef3bb1', 'baophan13'),
  ('887609da-c9ef-5195-bfd6-f475eb576f1d', 'baocao20'),
  ('c9295a6e-3d76-5e16-83ff-733b356e7dfb', 'datvo2015'),
  ('954293a4-364f-5bdf-a7a0-51716637a776', 'datly2014'),
  ('a676f7e7-bf1f-5d0d-8fff-47dd938d9c3f', 'datpham05'),
  ('c2d599eb-b95e-5ca0-beb9-25abc6596a92', 'datle28'),
  ('45cde7f7-a60e-50bb-a388-dff203e7f8eb', 'datdo10'),
  ('35eb9c6b-b742-5f04-a315-a607713d9520', 'datvo2005'),
  ('b749877f-a3d0-5d49-a79d-995a63f38977', 'datbui15'),
  ('3ff7cd95-fa68-5eab-88ef-0eb5d5e0df4a', 'datdinh13'),
  ('1e9e1b1f-b57a-5043-bb59-c4dc916ba3ec', 'dattran04'),
  ('f87af196-f611-5170-b839-f574ee939843', 'datnguyen20'),
  ('b37c13bd-18e0-500b-8210-e95859e0f6be', 'hieuduong2002'),
  ('8254a876-70fe-5e4f-8a73-1d1bbce48d15', 'hieunguyen23'),
  ('e8a6d07b-a0d2-5c92-9eee-8fd2035731f7', 'hieuvo2011'),
  ('5ca27b33-286c-5f15-b65d-5cbbbee26dc4', 'hieuho2010'),
  ('341a2c7f-44f4-59d9-85b2-a2a19bcbfff4', 'hieubui08'),
  ('25c153f6-b784-549e-b541-ac2f4ba35e79', 'hieudang2014'),
  ('3bf64bd8-8ba2-5542-a108-aa8c1b2c5a43', 'hieubui16'),
  ('35b32adc-ac8c-5d9e-9306-198a7cf6eab1', 'hieudang2010'),
  ('ea2599ed-b9fd-508c-9db4-2e30ab9e762c', 'hieungo2011'),
  ('3a863b7c-8699-547b-a273-87f405c61aaf', 'hieuvo2010'),
  ('03f30757-e3b5-5b91-9bdf-ce6e477cfd37', 'kiendinh12'),
  ('2b5c8dde-3f4d-53c8-bc22-74c5d5b2660c', 'kienhuynh26'),
  ('deb25ef7-bf56-5daf-a780-a78ed04fa97b', 'kienho05'),
  ('357fbdb2-db67-5bb2-aff0-b4f337b1ce60', 'kienvu16'),
  ('72082535-5a85-517b-a59f-c583f7ef58ca', 'kienduong03'),
  ('fe1e8f64-b167-5e8b-82e0-35ab6b3f18a6', 'kiendang1998'),
  ('86ecfc97-487f-5302-b6e4-805d8b881773', 'kiendo1996'),
  ('834403c9-c4b3-550b-8569-1e972384f226', 'kienpham17'),
  ('3f67cf08-4e37-5c41-a3a7-f7326ea6d62a', 'kienduong2008'),
  ('d5f6056f-08f5-5b83-8a03-17e8340eb8ab', 'kienhuynh2007'),
  ('b539dcf4-72ef-5350-84ed-71ec95e378e6', 'trungmai2009'),
  ('e2dc8ea9-cf27-5b80-9bbc-deb39928c33a', 'trungtran09'),
  ('569d3340-6776-5851-ac8f-0e8a794c51ee', 'trungdo2005'),
  ('8c45b2a2-5112-5e6b-8fa8-5dd1262ae624', 'trungnguyen24'),
  ('de1477c2-281a-5ef5-99db-f6378c0de8ef', 'trungbui01'),
  ('c717f5b9-a4f7-5c34-aa40-f88a252860de', 'trungdang19'),
  ('ac64af68-945e-529c-be43-6c31d088b7c5', 'trunghuynh27'),
  ('9b60e8ff-74d0-5dec-979f-cf5db4392c5b', 'trungho22'),
  ('de09deda-25d7-5696-ac66-e7afe0932835', 'trunghoang02'),
  ('6c8f4db9-97e9-5959-8a4c-189aaf8f46bd', 'trungle07'),
  ('0e8481ae-91f5-586e-b4a5-39f8f7a2e007', 'tiencao2015'),
  ('2612c719-68cc-5951-b0c0-a3b95fa01a9b', 'tientran13'),
  ('7c1e7f94-24b6-5bef-a5f4-47be442f4276', 'tientran22'),
  ('d1c9077c-88e5-55c2-b340-7769989e88d8', 'tienbui2005'),
  ('a27fc3bf-e577-5bbc-b1fd-c7560de9b149', 'tiendang2012'),
  ('bbafa5d6-59ac-5f16-ab5b-27c25366c30b', 'tiennguyen13'),
  ('064b8c35-a909-5802-bcff-d0b388da41ba', 'tiendang2008'),
  ('c4a8c48d-7097-501e-bc6d-ec615ac5135b', 'tientran2001'),
  ('76284ce9-1b75-5964-8fa9-30f22c83c7c7', 'tientrinh1996'),
  ('af164f59-f45a-5be5-a84a-69868d644a71', 'tiendinh2011'),
  ('93fdb2cb-cbfe-569e-aa5b-147eabcbe721', 'yenbui2014'),
  ('ba50d6e9-4c99-5bc0-830a-ecffcce28200', 'yenho2003'),
  ('af0199c8-7e07-5b1f-a706-2418d82a80d0', 'yenbui2005'),
  ('5e7fd5a1-f94b-56ec-b8da-5e846616ddfc', 'yenho24'),
  ('0f99c834-ab1e-53c6-bbe5-01ce7928f519', 'yendinh2000'),
  ('2d758101-5ff5-56ba-8110-a2a6f9b22230', 'yendo16'),
  ('f97c68e3-db11-5b06-bb9f-01a9e3d5c860', 'yenvu2005'),
  ('9b45fea5-5399-5d22-9e0c-d367e60ac2d2', 'yenmai2009'),
  ('76d83bab-e4dd-58c9-a255-15141463a22a', 'yentran17'),
  ('f5967155-61d7-5483-a7e7-73d4f840d7a9', 'yenmai2002'),
  ('f03230b7-519e-5184-9996-3eb930e11e9f', 'quynhphan2012'),
  ('ed8b252b-6e8e-54b6-a023-00a425bd14bc', 'quynhdo2004'),
  ('9e13c668-d918-5ad5-84c1-1ae8519e9575', 'quynhnguyen2008'),
  ('cd40234f-4423-5bf8-a33d-0fd3df05b4b6', 'quynhvu09'),
  ('b31bb74c-ab84-588b-a4f2-f9905680a4f4', 'quynhly2009'),
  ('fa60fc19-d88f-5af5-9f71-9367f231671d', 'quynhmai2015'),
  ('4d1308a3-aca2-51a7-aa36-80229796165b', 'quynhhuynh01'),
  ('872bddf2-7ce4-5625-8b0f-b9b98c12b87e', 'quynhho2010'),
  ('8f04e8e4-5296-5720-b5c6-4614dd8b10c2', 'quynhmai2002'),
  ('3e7c0483-d98e-56e2-bf98-d26bec30d805', 'quynhho1996')
  ) AS t("id", "username")
  ON CONFLICT ("username") DO NOTHING
  RETURNING "id", "username", "streak", "lastLoginDate", "createdAt"
)
SELECT *, row_number() OVER (ORDER BY md5("id")) AS rn FROM inserted;

-- Chuỗi không được dài hơn số ngày kể từ lúc tham gia (vd: tham gia 30/11 thì tối đa 1-2 ngày)
UPDATE "_seed_users" SET "streak" = LEAST("streak", "lastLoginDate"::DATE
  - ("createdAt" AT TIME ZONE 'UTC' AT TIME ZONE 'Asia/Ho_Chi_Minh')::DATE + 1);
UPDATE "users" u SET "streak" = s."streak"
FROM "_seed_users" s WHERE u."id" = s."id" AND u."streak" <> s."streak";

-- 2. Khoảng 10% đã nhận thưởng góp ý
UPDATE "users" u SET "feedbackRewardedAt" = s."createdAt" + random() * ((now() AT TIME ZONE 'UTC') - s."createdAt")
FROM "_seed_users" s WHERE u."id" = s."id" AND s.rn % 10 = 0;

-- 3. Khoảng 20% đã nhập mã giới thiệu của một tài khoản test khác
UPDATE "users" u SET "referredById" = r."id",
  "referralRedeemedAt" = GREATEST(s."createdAt", r."createdAt")
    + random() * ((now() AT TIME ZONE 'UTC') - GREATEST(s."createdAt", r."createdAt"))
FROM "_seed_users" s JOIN "_seed_users" r ON r.rn = s.rn - 1
WHERE u."id" = s."id" AND s.rn % 5 = 0;

-- 4. Điểm danh: một dòng cho mỗi ngày trong chuỗi, xu lấy theo cấu hình 7 ngày
INSERT INTO "daily_check_ins" ("id", "userId", "dayIndex", "coins", "date", "createdAt")
SELECT gen_random_uuid()::TEXT, s."id", d.day_index,
  COALESCE((c."dayRewards" ->> (d.day_index - 1))::INT, d.day_index),
  to_char(d.day, 'YYYY-MM-DD'),
  GREATEST(s."createdAt",
    LEAST((d.day + TIME '08:00') AT TIME ZONE 'Asia/Ho_Chi_Minh', now()) AT TIME ZONE 'UTC')
FROM "_seed_users" s
CROSS JOIN LATERAL (
  SELECT (n - 1) % 7 + 1 AS day_index, s."lastLoginDate"::DATE - (s."streak" - n) AS day
  FROM generate_series(1, s."streak") n
) d
LEFT JOIN "daily_reward_configs" c ON c."id" = 'default';

-- 5. Nhật ký: 0-5 ảnh mỗi người, dùng ảnh có sẵn của frontend
INSERT INTO "journal_images" ("id", "imageUrl", "capturedAt", "userId", "createdAt", "updatedAt")
SELECT gen_random_uuid()::TEXT, '/items/glasses_kinh.png', x.at, x."id", x.at, x.at
FROM (
  SELECT s."id", s."createdAt" + random() * ((now() AT TIME ZONE 'UTC') - s."createdAt") AS at
  FROM "_seed_users" s CROSS JOIN LATERAL generate_series(1, (s.rn % 6)::INT)
) x;

-- 6. Nhóm: 35 nhóm (đánh số tiếp từ 101) x 4 người, những người còn lại chưa có nhóm
CREATE TEMP TABLE "_seed_groups" AS
SELECT gen_random_uuid()::TEXT AS "id", (rn - 1) / 4 AS g,
  min("id") FILTER (WHERE rn % 4 = 1) AS owner_id,
  -- Nhóm chỉ lập sau khi cả 4 người đã có tài khoản
  max("createdAt") AS created_at,
  max("lastLoginDate") AS last_date,
  min("lastLoginDate") = max("lastLoginDate") AS same_day,
  min("streak") AS min_streak,
  -- Số ngày liên tiếp tính đến hôm qua, dùng khi chỉ một phần nhóm đã vào hôm nay
  min("streak" - ("lastLoginDate"::DATE
    - ((now() AT TIME ZONE 'Asia/Ho_Chi_Minh')::DATE - 1))) AS streak_yesterday
FROM "_seed_users" WHERE rn <= 140
GROUP BY (rn - 1) / 4 HAVING count(*) = 4;

INSERT INTO "groups" ("id", "name", "ownerId", "streak", "lastStreakDate", "createdAt", "updatedAt")
SELECT "id", 'Nhóm test ' || (g + 101), owner_id, x.streak,
  CASE WHEN x.streak = 0 THEN NULL WHEN same_day THEN last_date
    ELSE to_char((now() AT TIME ZONE 'Asia/Ho_Chi_Minh')::DATE - 1, 'YYYY-MM-DD') END,
  created_at, now() AT TIME ZONE 'UTC'
FROM "_seed_groups"
CROSS JOIN LATERAL (SELECT CASE WHEN same_day THEN min_streak ELSE streak_yesterday END AS streak) x;

INSERT INTO "group_members" ("id", "groupId", "userId", "role", "joinedAt")
SELECT gen_random_uuid()::TEXT, g."id", s."id",
  (CASE WHEN s."id" = g.owner_id THEN 'OWNER' ELSE 'MEMBER' END)::"GroupMemberRole",
  g.created_at + ((s.rn - 1) % 4) * INTERVAL '1 second'
FROM "_seed_users" s JOIN "_seed_groups" g ON g.g = (s.rn - 1) / 4
WHERE s.rn <= 140;

-- 7. Lời mời đang chờ: gửi cho những người chưa có nhóm
INSERT INTO "group_invitations" ("id", "groupId", "inviterId", "inviteeId", "createdAt")
SELECT gen_random_uuid()::TEXT, g."id", g.owner_id, s."id",
  GREATEST(g.created_at, s."createdAt")
    + random() * ((now() AT TIME ZONE 'UTC') - GREATEST(g.created_at, s."createdAt"))
FROM "_seed_groups" g JOIN "_seed_users" s ON s.rn = 141 + g.g;

-- 8. Tiến độ: mỗi người hoàn thành ngẫu nhiên khoảng 60% bài học đang mở (nếu DB có bài học)
INSERT INTO "user_lesson_rewards" ("id", "userId", "lessonId", "coins", "completionCount",
                                   "totalCoins", "lastCompletedAt", "createdAt")
SELECT gen_random_uuid()::TEXT, x.user_id, x.lesson_id, x.first_coins, x.times,
  x.first_coins + (x.times - 1) * x.replay_coins,
  CASE WHEN x.times = 1 THEN x.at ELSE x.at + x.r * ((now() AT TIME ZONE 'UTC') - x.at) END, x.at
FROM (
  SELECT s."id" AS user_id, l."id" AS lesson_id, l."firstPlayCoins" AS first_coins,
    l."replayCoins" AS replay_coins, 1 + floor(random() * 5)::INT AS times,
    s."createdAt" + random() * ((now() AT TIME ZONE 'UTC') - s."createdAt") AS at,
    random() AS r
  FROM "_seed_users" s CROSS JOIN "lessons" l
  WHERE l."published" AND NOT l."comingSoon" AND random() < 0.6
) x;

DROP TABLE "_seed_groups";
DROP TABLE "_seed_users";
