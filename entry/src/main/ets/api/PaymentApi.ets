import http from '@ohos.net.http';
import { PayBillPayload, PaymentBill } from '../model/Types';
import { requestApi } from './HttpClient';

export async function requestPaymentBills(): Promise<PaymentBill[]> {
  return requestApi<PaymentBill[]>('/api/payments/bills', http.RequestMethod.GET);
}

export async function payBill(id: number): Promise<PaymentBill> {
  const payload: PayBillPayload = { id: id };
  return requestApi<PaymentBill>('/api/payments/pay', http.RequestMethod.POST, payload);
}
