import cds from '@sap/cds'
import { triage } from './ai/triage.js'

export default class AssistantService extends cds.ApplicationService {
  init() {
    this.on('triage', (req) => triage(req.data.problem))
    return super.init()
  }
}
