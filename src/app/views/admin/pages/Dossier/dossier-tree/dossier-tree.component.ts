import { Component } from '@angular/core';

@Component({
  selector: 'app-dossier-tree',
  standalone: true,
  imports: [],
  templateUrl: './dossier-tree.component.html',
  styleUrl: './dossier-tree.component.css'
})
export class DossierTreeComponent {
selectedId: number | null = null;
is_active=null
buttonsPermission :any|undefined;


}
