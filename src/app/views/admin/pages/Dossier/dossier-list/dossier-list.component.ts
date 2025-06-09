import { Component } from '@angular/core';

@Component({
  selector: 'app-dossier-list',
  standalone: true,
  imports: [],
  templateUrl: './dossier-list.component.html',
  styleUrl: './dossier-list.component.css'
})
export class DossierListComponent {
selectedId: number | null = null;
is_active=null
buttonsPermission :any|undefined;


}
