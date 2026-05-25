import http from '@ohos.net.http';
import { AppointmentPayload, AppointmentRecord } from '../model/Types';
import { requestApi } from './HttpClient';

export async function requestAppointments(): Promise<AppointmentRecord[]> {
  return requestApi<AppointmentRecord[]>('/api/appointments', http.RequestMethod.GET);
}

export async function createAppointment(payload: AppointmentPayload): Promise<AppointmentRecord> {
  return requestApi<AppointmentRecord>('/api/appointments', http.RequestMethod.POST, payload);
}
