CREATE TABLE users (
    id BIGINT NOT NULL AUTO_INCREMENT,
    email VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    nickname VARCHAR(20) NOT NULL,
    skill_level VARCHAR(20) NULL,
    play_style VARCHAR(20) NULL,
    bio VARCHAR(100) NULL,
    created_at DATETIME NOT NULL,
    updated_at DATETIME NOT NULL,

    PRIMARY KEY (id),
    CONSTRAINT uk_users_email UNIQUE (email),
    CONSTRAINT uk_users_nickname UNIQUE (nickname)
) ENGINE=InnoDB
  DEFAULT CHARACTER SET=utf8mb4
  COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE keywords (
    id BIGINT NOT NULL AUTO_INCREMENT,
    name VARCHAR(20) NOT NULL,

    PRIMARY KEY (id),
    CONSTRAINT uk_keywords_name UNIQUE (name)
) ENGINE=InnoDB
  DEFAULT CHARACTER SET=utf8mb4
  COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE matches (
    id BIGINT NOT NULL AUTO_INCREMENT,
    organizer_id BIGINT NOT NULL,
    match_date DATE NOT NULL,
    start_time TIME NOT NULL,
    duration_minutes INT NOT NULL,
    venue_name VARCHAR(255) NOT NULL,
    venue_address VARCHAR(255) NOT NULL,
    venue_latitude DECIMAL(10,7) NOT NULL,
    venue_longitude DECIMAL(10,7) NOT NULL,
    capacity INT NOT NULL,
    friend_count INT NOT NULL,
    venue_total_fee INT NOT NULL,
    additional_description TEXT NULL,
    venue_booking_status VARCHAR(20) NOT NULL,
    kakao_open_chat_url VARCHAR(255) NOT NULL,
    is_canceled BOOLEAN NOT NULL DEFAULT FALSE,
    is_manually_closed BOOLEAN NOT NULL DEFAULT FALSE,
    created_at DATETIME NOT NULL,
    updated_at DATETIME NOT NULL,
    canceled_at DATETIME NULL,

    PRIMARY KEY (id),

    CONSTRAINT fk_matches_organizer_id
        FOREIGN KEY (organizer_id)
        REFERENCES users (id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT,

    CONSTRAINT chk_matches_duration_minutes
        CHECK (duration_minutes > 0),

    CONSTRAINT chk_matches_friend_count
        CHECK (friend_count >= 0),

    CONSTRAINT chk_matches_venue_total_fee
        CHECK (venue_total_fee >= 0),

    CONSTRAINT chk_matches_capacity
        CHECK (capacity >= friend_count + 1),

    CONSTRAINT chk_matches_venue_latitude
        CHECK (venue_latitude BETWEEN -90 AND 90),

    CONSTRAINT chk_matches_venue_longitude
        CHECK (venue_longitude BETWEEN -180 AND 180)
) ENGINE=InnoDB
  DEFAULT CHARACTER SET=utf8mb4
  COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE participations (
    id BIGINT NOT NULL AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    match_id BIGINT NOT NULL,
    participation_status VARCHAR(20) NOT NULL,
    created_at DATETIME NOT NULL,
    updated_at DATETIME NOT NULL,
    canceled_at DATETIME NULL,

    PRIMARY KEY (id),

    CONSTRAINT fk_participations_user_id
        FOREIGN KEY (user_id)
        REFERENCES users (id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT,

    CONSTRAINT fk_participations_match_id
        FOREIGN KEY (match_id)
        REFERENCES matches (id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT,

    CONSTRAINT uk_participations_user_id_match_id
        UNIQUE (user_id, match_id)
) ENGINE=InnoDB
  DEFAULT CHARACTER SET=utf8mb4
  COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE match_keywords (
    match_id BIGINT NOT NULL,
    keyword_id BIGINT NOT NULL,

    PRIMARY KEY (match_id, keyword_id),

    CONSTRAINT fk_match_keywords_match_id
        FOREIGN KEY (match_id)
        REFERENCES matches (id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT,

    CONSTRAINT fk_match_keywords_keyword_id
        FOREIGN KEY (keyword_id)
        REFERENCES keywords (id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT
) ENGINE=InnoDB
  DEFAULT CHARACTER SET=utf8mb4
  COLLATE=utf8mb4_0900_ai_ci;