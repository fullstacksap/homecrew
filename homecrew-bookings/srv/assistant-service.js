import cds from '@sap/cds'
import { answer } from './ai/answer.js'
import { triage } from './ai/triage.js'

export default class AssistantService extends cds.ApplicationService {
  init() {
    this.on('triage', (req) => triage(req.data.problem))
    this.on('answer', (req) => answer(req.data.question))
    return super.init()
  }
}
