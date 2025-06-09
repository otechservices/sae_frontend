import { Component } from '@angular/core';

@Component({
  selector: 'app-regle-conservation',
  standalone: true,
  imports: [],
  templateUrl: './regle-conservation.component.html',
  styleUrl: './regle-conservation.component.css'
})
export class RegleConservationComponent {
selectedId: number | null = null;
is_active=null
buttonsPermission :any|undefined;

}
