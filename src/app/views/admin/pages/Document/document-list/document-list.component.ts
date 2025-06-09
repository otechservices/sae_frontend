import { Component } from '@angular/core';

@Component({
  selector: 'app-document-list',
  standalone: true,
  imports: [],
  templateUrl: './document-list.component.html',
  styleUrl: './document-list.component.css'
})
export class DocumentListComponent {
selectedId: number | null = null;
is_active=null
buttonsPermission :any|undefined;


}
