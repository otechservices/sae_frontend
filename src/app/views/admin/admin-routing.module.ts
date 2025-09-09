import { AuthGuard } from "../../core/guards/auth.guard";
import { PermissionCheckGuard } from "../../core/guards/permission-check.guard";
import { UnauthorizedComponent } from "../unauthorized/unauthorized.component";
import { LayoutComponent } from "./layout/layout.component";
import { AuditComponent } from "./pages/audit/audit.component";
import { ConsultationComponent } from "./pages/consultation/consultation.component";
import { DashboardComponent } from "./pages/dashboard/dashboard.component";
import { DocumentListComponent } from "./pages/Document/document-list/document-list.component";
import { DocumentTreeComponent } from "./pages/Document/document-tree/document-tree.component";
import { DossierListComponent } from "./pages/Dossier/dossier-list/dossier-list.component";
import { EmplacementComponent } from "./pages/emplacement/emplacement.component";
import { ListDiffusionComponent } from "./pages/list-diffusion/list-diffusion.component";
import { PermissionComponent } from "./pages/permission/permission.component";
import { ProfileComponent } from "./pages/profile/profile.component";
import { RegleConservationComponent } from "./pages/regle-conservation/regle-conservation.component";
import { RoleComponent } from "./pages/role/role.component";
import { ScannerComponent } from "./pages/scanner/scanner.component";
import { SerieComponent } from "./pages/serie/serie.component";
import { SousSerieComponent } from "./pages/sous-serie/sous-serie.component";
import { UserComponent } from "./pages/user/user.component";

export const AdminRoutes: any = [ // ✅ Doit être un tableau
    {
      path: 'admin',
      component: LayoutComponent,
      canActivate:[AuthGuard,PermissionCheckGuard],
      children: [
        { path: 'dashboard', component: DashboardComponent },
        { path: 'dossiers', component: DossierListComponent },
        { path: 'documents-lists', component: DocumentListComponent },
        { path: 'documents-trees', component: DocumentTreeComponent },
        { path: 'audits', component: AuditComponent },
        { path: 'series', component: SerieComponent },
        { path: 'sous-series', component:SousSerieComponent  },
        { path: 'regle-conservations', component: RegleConservationComponent },
        { path: 'consultations', component: ConsultationComponent },
        { path: 'access-control', component: ListDiffusionComponent },
        { path: 'scanner', component: ScannerComponent },
        { path: 'emplacements', component: EmplacementComponent },

        { path: 'users', component: UserComponent },
        { path: 'roles', component: RoleComponent },
        { path: 'permissions', component: PermissionComponent },
        { path: 'profils', component: ProfileComponent },


            {path: 'unauthorized', component: UnauthorizedComponent},
        
      ]
    }
  ]