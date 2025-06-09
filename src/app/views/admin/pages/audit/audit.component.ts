import { Component } from '@angular/core';

@Component({
  selector: 'app-audit',
  standalone: true,
  imports: [],
  templateUrl: './audit.component.html',
  styleUrl: './audit.component.css'
})
export class AuditComponent {
selectedId: number | null = null;
is_active=null
buttonsPermission :any|undefined;


}
