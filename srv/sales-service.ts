import cds, { Request } from '@sap/cds';

type SalesOrderItemPayload = {
  quantity?: number;
  unitPrice?: number;
  amount?: number;
};

export default class SalesService extends cds.ApplicationService {
  override async init(): Promise<void> {
    this.before('CREATE', 'SalesOrders', (req: Request) => {
      const payload = req.data as { orderDate?: string; status?: string };

      if (!payload.orderDate) {
        payload.orderDate = new Date().toISOString().slice(0, 10);
      }

      if (!payload.status) {
        payload.status = 'OPEN';
      }
    });

    this.before(['CREATE', 'UPDATE'], 'SalesOrderItems', (req: Request) => {
      const payload = req.data as SalesOrderItemPayload;
      if (payload.quantity === undefined || payload.unitPrice === undefined) return;

      const calculatedAmount = Number(payload.quantity) * Number(payload.unitPrice);
      payload.amount = Number(calculatedAmount.toFixed(2));
    });

    this.before(['CREATE', 'UPDATE'], 'SalesOrders', async (req: Request) => {
      const order = req.data as { grossAmount?: number; taxAmount?: number };
      if (order.grossAmount !== undefined && order.taxAmount !== undefined && order.taxAmount > order.grossAmount) {
        req.reject(400, 'Tax amount cannot be greater than gross amount.');
      }
    });

    await super.init();
  }
}
