-- ============================================================
-- Spotify Product Dissection — Relational Schema (PostgreSQL)
-- ============================================================

CREATE TABLE "User" (
    UserID              VARCHAR(20)   PRIMARY KEY,
    Username            VARCHAR(50)   NOT NULL UNIQUE,
    Email               VARCHAR(100)  NOT NULL UNIQUE,
    Full_Name           VARCHAR(100),
    Country             VARCHAR(50),
    Registration_Date   DATE          NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE Subscription (
    SubscriptionID      VARCHAR(20)   PRIMARY KEY,
    UserID              VARCHAR(20)   NOT NULL REFERENCES "User"(UserID),
    Plan_Type           VARCHAR(20)   NOT NULL CHECK (Plan_Type IN ('Free','Individual','Duo','Family','Student')),
    Start_Date          DATE          NOT NULL,
    End_Date            DATE,
    Price               DECIMAL(6,2)  NOT NULL DEFAULT 0.00
);

CREATE TABLE Artist (
    ArtistID            VARCHAR(20)   PRIMARY KEY,
    Name                VARCHAR(100)  NOT NULL,
    Bio                 TEXT,
    Genre               VARCHAR(50),
    Verified            BOOLEAN       DEFAULT FALSE
);

CREATE TABLE Album (
    AlbumID             VARCHAR(20)   PRIMARY KEY,
    ArtistID            VARCHAR(20)   NOT NULL REFERENCES Artist(ArtistID),
    Title               VARCHAR(150)  NOT NULL,
    Release_Date        DATE,
    Cover_URL           VARCHAR(255)
);

CREATE TABLE Track (
    TrackID             VARCHAR(20)   PRIMARY KEY,
    AlbumID             VARCHAR(20)   REFERENCES Album(AlbumID),
    ArtistID            VARCHAR(20)   NOT NULL REFERENCES Artist(ArtistID),
    Title               VARCHAR(150)  NOT NULL,
    Duration_Sec        INT           NOT NULL,
    Genre               VARCHAR(50)
);

CREATE TABLE Playlist (
    PlaylistID          VARCHAR(20)   PRIMARY KEY,
    UserID              VARCHAR(20)   NOT NULL REFERENCES "User"(UserID),
    Title               VARCHAR(100)  NOT NULL,
    Description         TEXT,
    Is_Public           BOOLEAN       DEFAULT TRUE,
    Created_Date         DATE          NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE PlaylistTrack (
    PlaylistTrackID     VARCHAR(20)   PRIMARY KEY,
    PlaylistID          VARCHAR(20)   NOT NULL REFERENCES Playlist(PlaylistID),
    TrackID             VARCHAR(20)   NOT NULL REFERENCES Track(TrackID),
    Position            INT           NOT NULL,
    Added_Date          DATE          NOT NULL DEFAULT CURRENT_DATE,
    UNIQUE (PlaylistID, TrackID)
);

CREATE TABLE SavedTrack (
    SaveID              VARCHAR(20)   PRIMARY KEY,
    UserID              VARCHAR(20)   NOT NULL REFERENCES "User"(UserID),
    TrackID             VARCHAR(20)   NOT NULL REFERENCES Track(TrackID),
    Saved_Date          DATE          NOT NULL DEFAULT CURRENT_DATE,
    UNIQUE (UserID, TrackID)
);

CREATE TABLE ArtistFollow (
    FollowID            VARCHAR(20)   PRIMARY KEY,
    UserID              VARCHAR(20)   NOT NULL REFERENCES "User"(UserID),
    ArtistID            VARCHAR(20)   NOT NULL REFERENCES Artist(ArtistID),
    Follow_Date         DATE          NOT NULL DEFAULT CURRENT_DATE,
    UNIQUE (UserID, ArtistID)
);

CREATE TABLE ListeningHistory (
    HistoryID           VARCHAR(20)   PRIMARY KEY,
    UserID              VARCHAR(20)   NOT NULL REFERENCES "User"(UserID),
    TrackID             VARCHAR(20)   NOT NULL REFERENCES Track(TrackID),
    Played_At           TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Duration_Played_Sec INT           NOT NULL
);

-- ============================================================
-- Helpful indexes for common query patterns
-- ============================================================
CREATE INDEX idx_track_artist        ON Track(ArtistID);
CREATE INDEX idx_track_album         ON Track(AlbumID);
CREATE INDEX idx_playlisttrack_track ON PlaylistTrack(TrackID);
CREATE INDEX idx_history_user_date   ON ListeningHistory(UserID, Played_At);
CREATE INDEX idx_savedtrack_user     ON SavedTrack(UserID);
