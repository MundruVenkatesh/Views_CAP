namespace zviewcreation.db;

entity products {
    key ID            : UUID;
        PRODUCT_ID    : String(30);
        PRODUCT_NAME  : String(250);
        CATEGORY      : String(32);
        CURRENCY_CODE : String(4);
        PRICE         : Decimal(15, 2);
        orderitem     : Association to one orderitems;
}

entity orderitems {
    key NODE_KEY   : UUID;
        ORDER_ID   : String(30);
        ORDER_DATE : Date;
        products   : Association to many products
                         on products.orderitem = $self;
}
