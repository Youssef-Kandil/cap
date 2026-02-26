namespace test.db;

entity ExternalData {
    key userId : Integer;
    that : Integer;
    title : String(500);
    body : String(100);
}