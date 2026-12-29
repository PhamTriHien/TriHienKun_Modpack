# Prominence II: RPG [MC 26.4.1 Fabric] — TriHienKun Modpack (Wave V74)

Kho lưu trữ chính thức cho bộ modpack **Prominence II: RPG [MC 26.4.1 Fabric]** (hỗ trợ cả **Client** và **Dedicated Server**), tích hợp đồng bộ trực tiếp với **TriHienKun Laucher**.

## Thông số phiên bản

- **Release Wave**: `V74` (`26.4.1-v74`)
- **Minecraft**: `26.4.1`
- **Mod Loader**: `Fabric 0.20.1`
- **Java**: `25` (GraalVM 25 CE / CompactObjectHeaders)
- **Client Mods**: `734` mod (Wave V74 sửa triệt để crash `KeyframeAnimation.bake` thiếu xương như `right_finger4` của `Cataclysm Ancient Remnant` trên toàn bộ 21 mod hoạt ảnh, chuyển giao diện `Trinkets` sang `flat_sidebar` kèm sửa lỗi tọa độ `HoverSlotWidget.setX`/`setY` chống chồng lấn trong Inventory, chặn spam `Serialization errors` của `Supplementaries Jar/Cage` rỗng, khôi phục 41 trang công thức `shaped_*` trong sách `Croptopia` và dọn sạch lỗi đua đồng bộ `Accessories` lúc vào server)
- **Server Mods**: `629` mod (tự động lọc bỏ các mod chỉ dành cho Client, đồng nhất 100% SHA-256 với Client)
- **Tệp manifest**: [`modpack-manifest.json`](modpack-manifest.json)

## Cách tải / cập nhật trong TriHienKun Laucher

1. Mở **TriHienKun Laucher**.
2. Nếu đã cài bản cũ (`26.4.1-v73` hoặc thấp hơn), mở **Cập nhật Modpack** để nâng cấp lên `26.4.1-v74`.
3. Nếu cài mới, nhấn **Clone Modpack từ Git** với:
   - Kho: `https://github.com/PhamTriHien/TriHienKun_Modpack`
   - Nhánh: `trihienkun-modpack`
4. Chọn **Client Profile** hoặc **Dedicated Server**, sau đó nhấn **Clone & Cài đặt**.
