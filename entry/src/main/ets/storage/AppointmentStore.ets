import { preferences } from '@kit.ArkData';
import { common } from '@kit.AbilityKit';
import { APPOINTMENT_RECORDS } from '../data/SmartCityData';
import { AppointmentPayload, AppointmentRecord } from '../model/Types';

const STORE_NAME: string = 'smart_city_appointment_store';
const RECORDS_KEY: string = 'appointment_records';

async function getStore(context: common.Context): Promise<preferences.Preferences> {
  try {
    return await preferences.getPreferences(context, { name: STORE_NAME });
  } catch (error) {
    throw new Error('Open appointment store failed.');
  }
}

function parseRecords(value: preferences.ValueType): AppointmentRecord[] {
  if (typeof value !== 'string' || value.length === 0) {
    return APPOINTMENT_RECORDS;
  }
  try {
    return JSON.parse(value) as AppointmentRecord[];
  } catch (error) {
    return APPOINTMENT_RECORDS;
  }
}

export async function loadAppointmentRecords(context: common.Context): Promise<AppointmentRecord[]> {
  try {
    const store = await getStore(context);
    const value = await store.get(RECORDS_KEY, '');
    const records = parseRecords(value);

    if (value === '') {
      await store.put(RECORDS_KEY, JSON.stringify(records));
      await store.flush();
    }

    return records;
  } catch (error) {
    throw new Error('Load appointment records failed.');
  }
}

export async function saveAppointment(context: common.Context, payload: AppointmentPayload): Promise<AppointmentRecord> {
  try {
    const store = await getStore(context);
    const value = await store.get(RECORDS_KEY, '');
    const records = parseRecords(value);
    const newRecord: AppointmentRecord = {
      id: Date.now(),
      department: payload.department,
      doctor: payload.doctor,
      visitDate: payload.visitDate,
      period: payload.period,
      patientName: payload.patientName,
      phone: payload.phone,
      status: '已预约'
    };

    records.unshift(newRecord);
    await store.put(RECORDS_KEY, JSON.stringify(records));
    await store.flush();
    return newRecord;
  } catch (error) {
    throw new Error('Save appointment failed.');
  }
}
