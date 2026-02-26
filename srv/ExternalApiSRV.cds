using {test.db.ExternalData} from '../db/externalApiDataModel';

service ExternalApiService {
  entity ExternalAPI as projection on ExternalData;
}