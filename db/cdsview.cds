namespace zviewcreation.dbview;

using {zviewcreation.db} from './data-model';

define view ![Product] as
    select from db.products {
        PRODUCT_ID         as ![ProductId],
        PRODUCT_NAME       as ![ProductName],
        PRICE              as ![Price],
        CURRENCY_CODE      as ![Currency],
        orderitem.NODE_KEY as ![OrderKey]

    }

define view ![ProductsOrders] as
    select from db.orderitems
    mixin {
        PRODUCTS : Association[ * ] to Product
                       on PRODUCTS.OrderKey = $projection.OrderKey
    }
    into {
        NODE_KEY   as ![OrderKey],
        ORDER_ID   as ![OrderId],
        ORDER_DATE as ![OrderDate],
        PRODUCTS   as ![Products]

    }
