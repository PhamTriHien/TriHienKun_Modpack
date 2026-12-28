# Prominence II: RPG [MC 26.4.1 Fabric] — TriHienKun Modpack (Wave V70)

Kho lưu trữ chính thức cho bộ modpack **Prominence II: RPG [MC 26.4.1 Fabric]** (hỗ trợ cả **Client** và **Dedicated Server**), tích hợp đồng bộ trực tiếp với **TriHienKun Laucher**.

## Thông số phiên bản

- **Release Wave**: `V70` (`26.4.1-v70`)
- **Minecraft**: `26.4.1`
- **Mod Loader**: `Fabric 0.20.1`
- **Java**: `25` (GraalVM 25 CE / CompactObjectHeaders)
- **Client Mods**: `735` mod (bản Wave V70 sửa triệt để toàn bộ pipeline OIT / `improvedTransparency` trên MC 26.4.1 trong `thk-compat-264`: `CompatRenderPipelines.oitProvider`, `CompatOitPipelineSet.Builder` 3 giai đoạn tách `colorTargetStates`, và `MixinPreparedRenderType` fallback khi tắt shader)
- **Server Mods**: `629` mod (tự động lọc bỏ các mod chỉ dành cho Client, đồng nhất 100% SHA-256 với Client)
- **Tệp manifest**: [`modpack-manifest.json`](modpack-manifest.json)

## Cách tải / cập nhật trong TriHienKun Laucher

1. Mở **TriHienKun Laucher**.
2. Nếu đã cài bản cũ (`26.4.1-v69` hoặc thấp hơn), mở **Cập nhật Modpack** để nâng cấp lên `26.4.1-v70`.
3. Nếu cài mới, nhấn **Clone Modpack từ Git** với:
   - Kho: `https://github.com/PhamTriHien/TriHienKun_Modpack`
   - Nhánh: `trihienkun-modpack`
4. Chọn **Client Profile** hoặc **Dedicated Server**, sau đó nhấn **Clone & Cài đặt**.
