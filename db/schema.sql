DROP TABLE IF EXISTS folders;
DROP TABLE IF EXISTS files;

Create table folders (
    id SERIAL PRIMARY KEY,
    name text UNIQUE NOT NULL
);

Create table files (
    id SERIAL PRIMARY KEY,
    name text NOT NULL,
    size integer NOT NULL,
    folder_id integet NOT NULL REFERENCES folders(id) ON DELETE CASCADE
    UNIQUE (name, folder_id)
);
