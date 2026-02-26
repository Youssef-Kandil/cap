namespace test.db;

context master {
    entity Users {
        key ID    : Integer;
            name  : String;
            email : String;
    }

    entity Products {
        key ID    : Integer;
            name  : String;
            price : Decimal;
            stock : Integer;
    }


}

context transaction {
    entity Orders {
        key ID       : Integer;
            user     : Association to master.Users;
            product  : Association to master.Products;
            quantity : Integer;
            total    : Decimal;
    }
}
