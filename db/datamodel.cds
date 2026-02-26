namespace test.db;

context master {
    entity Users {
        key ID    : UUID;
            name  : String;
            email : String;
    }

    entity Products {
        key ID    : UUID;
            name  : String;
            price : Decimal;
            description : localized String;
            stock : Integer;
    }


}

context transaction {
    entity Orders {
        key ID       : UUID;
            user     : Association to master.Users;
            product  : Association to master.Products;
            quantity : Integer;
            total    : Decimal;
    }
}
