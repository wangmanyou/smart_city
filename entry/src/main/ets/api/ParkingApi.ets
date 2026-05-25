import http from '@ohos.net.http';
import { ParkingLot, ParkingRecord } from '../model/Types';
import { requestApi } from './HttpClient';

export async function requestParkingLots(): Promise<ParkingLot[]> {
  return requestApi<ParkingLot[]>('/api/parking/lots', http.RequestMethod.GET);
}

export async function requestParkingRecords(): Promise<ParkingRecord[]> {
  return requestApi<ParkingRecord[]>('/api/parking/records', http.RequestMethod.GET);
}
