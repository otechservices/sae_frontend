import { LayoutComponent } from "./layout/layout.component";
import { AgentComponent } from "./pages/agent/agent.component";
import { CorpsComponent } from "./pages/corps/corps.component";
import { DashboardComponent } from "./pages/dashboard/dashboard.component";
import { FonctionComponent } from "./pages/fonction/fonction.component";
import { GradeComponent } from "./pages/grade/grade.component";
import { HsupComponent } from "./pages/hsup/hsup.component";
import { JoursferieComponent } from "./pages/joursferie/joursferie.component";
import { NotationagentComponent } from "./pages/notationagent/notationagent.component";
import { PeriodeComponent } from "./pages/periode/periode.component";
import { PrimeComponent } from "./pages/prime/prime.component";
import { PrimestatutComponent } from "./pages/primestatut/primestatut.component";
import { RetenueComponent } from "./pages/retenue/retenue.component";
import { StatutComponent } from "./pages/statut/statut.component";
import { TypeacteComponent } from "./pages/typeacte/typeacte.component";
import { TypeprimeComponent } from "./pages/typeprime/typeprime.component";
import { UAComponent } from "./pages/ua/ua.component";


export const AdminRoutes: any = [ // ✅ Doit être un tableau
    {
      path: 'admin',
      component: LayoutComponent,
      children: [
        { path: 'dashboard', component: DashboardComponent },
        { path: 'agent', component: AgentComponent },
        { path: 'corps', component: CorpsComponent },
        { path: 'fonction', component: FonctionComponent },
        { path: 'grade', component: GradeComponent },
        { path: 'hsup', component: HsupComponent },
        { path: 'joursferie', component: JoursferieComponent },
        { path: 'notationagent', component: NotationagentComponent },
        { path: 'periode', component: PeriodeComponent },
        { path: 'prime', component: PrimeComponent },
        { path: 'primestatut', component: PrimestatutComponent },
        { path: 'retenue', component: RetenueComponent },
        { path: 'statut', component: StatutComponent },
        { path: 'typeacte', component: TypeacteComponent },
        { path: 'typeprime', component: TypeprimeComponent },
        { path: 'ua', component: UAComponent },

      ]
    }
  ]