using { zviewcreation.dbview } from '../db/cdsview';

service MyService @(path: 'ProductsSrv') {

    entity ProductsOrdersSet as projection on dbview.ProductsOrders;

}

