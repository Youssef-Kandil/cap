using {test.db.master , test.db.transaction} from '../db/datamodel';

service DataTestService @(path : 'data') {
    entity Users as projection on master.Users;
    entity Products as projection on master.Products;
    entity Orders as projection on transaction.Orders;
}