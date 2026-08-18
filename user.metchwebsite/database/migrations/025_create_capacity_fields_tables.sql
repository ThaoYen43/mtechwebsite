-- ============================================================
-- Migration: 025_create_capacity_fields_tables.sql
-- Description: Bảng chứng chỉ năng lực hoạt động xây dựng
--              capacity_fields (lĩnh vực cha) + capacity_field_items (mục con)
-- ============================================================

CREATE TABLE IF NOT EXISTS `capacity_fields` (
    `id`         INT(11) UNSIGNED NOT NULL AUTO_INCREMENT,
    `name`       VARCHAR(255)     NOT NULL COMMENT 'Tên lĩnh vực hoạt động',
    `sort_order` INT(11)          NOT NULL DEFAULT 1 COMMENT 'Số thứ tự (hiển thị dạng số La Mã)',
    `status`     TINYINT(1)       NOT NULL DEFAULT 1 COMMENT '1=hiển thị, 0=ẩn',
    `created_at` DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted_at` DATETIME         DEFAULT NULL COMMENT 'Xóa mềm',
    PRIMARY KEY (`id`),
    KEY `idx_capacity_fields_status` (`status`),
    KEY `idx_capacity_fields_sort` (`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Lĩnh vực hoạt động của chứng chỉ năng lực';

CREATE TABLE IF NOT EXISTS `capacity_field_items` (
    `id`         INT(11) UNSIGNED NOT NULL AUTO_INCREMENT,
    `field_id`   INT(11) UNSIGNED NOT NULL COMMENT 'FK -> capacity_fields.id',
    `name`       VARCHAR(255)     NOT NULL COMMENT 'Tên mục con',
    `rank`       VARCHAR(50)      NOT NULL DEFAULT '' COMMENT 'Hạng chứng chỉ (I, II, III...)',
    `sort_order` INT(11)          NOT NULL DEFAULT 1,
    `status`     TINYINT(1)       NOT NULL DEFAULT 1 COMMENT '1=hiển thị, 0=ẩn',
    `created_at` DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted_at` DATETIME         DEFAULT NULL COMMENT 'Xóa mềm',
    PRIMARY KEY (`id`),
    KEY `idx_capacity_items_field` (`field_id`),
    KEY `idx_capacity_items_status` (`status`),
    KEY `idx_capacity_items_sort` (`sort_order`),
    CONSTRAINT `fk_capacity_items_field` FOREIGN KEY (`field_id`)
        REFERENCES `capacity_fields` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Mục con của lĩnh vực hoạt động';
