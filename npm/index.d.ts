declare module '@apiverve/commodityprices' {
  export interface commoditypricesOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface commoditypricesResponse {
    status: string;
    error: string | null;
    data: CommodityPricesData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface CommodityPricesData {
      count:  number | null;
      month:  null | string;
      prices: Price[];
  }
  
  interface Price {
      commodity:           null | string;
      name:                null | string;
      group:               null | string;
      month:               null | string;
      price:               number | null;
      currency:            null | string;
      unit:                null | string;
      publishedUnit:       null | string;
      previousMonth:       null | string;
      previousPrice:       number | null;
      change:              number | null;
      changePercent:       number | null;
      changeDirection:     null | string;
      yearAgoPrice:        number | null;
      yearOverYearPercent: number | null;
      high12M:             number | null;
      high12MMonth:        null | string;
      low12M:              number | null;
      low12MMonth:         null | string;
  }

  export default class commoditypricesWrapper {
    constructor(options: commoditypricesOptions);

    execute(callback: (error: any, data: commoditypricesResponse | null) => void): Promise<commoditypricesResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: commoditypricesResponse | null) => void): Promise<commoditypricesResponse>;
    execute(query?: Record<string, any>): Promise<commoditypricesResponse>;
  }
}
