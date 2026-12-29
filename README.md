# Prominence II: RPG [MC 26.4.1 Fabric] — TriHienKun Modpack (Wave V73)

Kho lưu trữ chính thức cho bộ modpack **Prominence II: RPG [MC 26.4.1 Fabric]** (hỗ trợ cả **Client** và **Dedicated Server**), tích hợp đồng bộ trực tiếp với **TriHienKun Laucher**.

## Thông số phiên bản

- **Release Wave**: `V73` (`26.4.1-v73`)
- **Minecraft**: `26.4.1`
- **Mod Loader**: `Fabric 0.20.1`
- **Java**: `25` (GraalVM 25 CE / CompactObjectHeaders)
- **Client Mods**: `734` mod (Wave V73 nâng trần cứng `128` thuộc tính đồng bộ trong `ClientboundUpdateAttributesPacket` lên `4096` qua `thk-compat-264`, khắc phục triệt để lỗi `EncoderException: 132 elements exceeded max size of: 128` gây đá kết nối khi vào server hoặc dịch chuyển chiều bằng Flameborn's Stone)
- **Server Mods**: `629` mod (tự động lọc bỏ các mod chỉ dành cho Client, đồng nhất 100% SHA-256 với Client)
- **Tệp manifest**: [`modpack-manifest.json`](modpack-manifest.json)

## Cách tải / cập nhật trong TriHienKun Laucher

1. Mở **TriHienKun Laucher**.
2. Nếu đã cài bản cũ (`26.4.1-v72` hoặc thấp hơn), mở **Cập nhật Modpack** để nâng cấp lên `26.4.1-v73` (bắt buộc cập nhật cả Client lẫn Server để khớp giới hạn đồng bộ thuộc tính `4096`).
3. Nếu cài mới, nhấn **Clone Modpack từ Git** với:
   - Kho: `https://github.com/PhamTriHien/TriHienKun_Modpack`
   - Nhánh: `trihienkun-modpack`
4. Chọn **Client Profile** hoặc **Dedicated Server**, sau đó nhấn **Clone & Cài đặt**.
