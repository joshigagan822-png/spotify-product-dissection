# Spotify Product Dissection

A relational database design case study for a music streaming platform. The project maps familiar features such as playlists, liked songs, artist follows and subscriptions to a PostgreSQL schema.

## Files

- [SQL schema](spotify_schema.sql): ten tables, primary and foreign keys, constraints and indexes.
- [ER diagram](Spotify_ER_Diagram.png): entity relationships.
- [Case study](Spotify_Product_Dissection.docx): product research and design rationale.

## Design notes

Artists, albums and tracks form the content catalog. Junction tables model playlist membership, saved tracks and artist follows. Listening history is kept separately from saved tracks, and subscription records preserve billing periods.

## Run

Create an empty PostgreSQL database and execute `psql -d your_database -f spotify_schema.sql`. The script defines the schema; it does not contain user records.

This is an independent educational case study, not Spotify's internal database design.
