using { sap.capire.bookshop as my } from '../db/schema';

service CatalogService {
  @readonly
  entity ListOfBooks as
    projection on Books
    excluding {
      descr
    };
  @readonly
  entity Books as
    projection on my.Books {
      *,
      author.name as author
    }
    excluding {
      createdBy,
      modifiedBy
    } actions{
      action submitOrder (
        quantity : Integer @mandatory
      ) returns {
        stock : Integer;
      };
    };

  // --- bound actions block (placed after the Books entity) ---

    /**
     * Bound action submitOrder
     * - Because this actions{} block sits here, submitOrder is bound to Books
     * - The UI will invoke it for a selected Book instance
     */
  

  event OrderedBook : {
    book     : UUID;
    quantity : Integer;
    buyer    : String;
  };
}
