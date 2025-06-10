import { NestedTreeControl } from '@angular/cdk/tree';
import { CommonModule, isPlatformBrowser } from '@angular/common';
import { Component, Inject, PLATFORM_ID, signal, TemplateRef, WritableSignal } from '@angular/core';
import { MatButtonModule } from '@angular/material/button';
import { MatIconModule } from '@angular/material/icon';
import { MatTreeModule, MatTreeNestedDataSource } from '@angular/material/tree';
import { NgbOffcanvas, OffcanvasDismissReasons } from '@ng-bootstrap/ng-bootstrap';
import { NgxExtendedPdfViewerModule } from 'ngx-extended-pdf-viewer';
import { DocumentService } from '../../../../../core/services/document.service';
import { AppErrorShow } from '../../../../../core/utils/app-error-show';


interface FileNode {
  name: string;
  type: 'file' | 'folder';
  children?: FileNode[];
}



@Component({
  selector: 'app-document-tree',
  standalone: true,
  imports: [
    CommonModule,
     MatTreeModule,
    MatIconModule,
    MatButtonModule,
    NgxExtendedPdfViewerModule
  ],
  templateUrl: './document-tree.component.html',
  styleUrl: './document-tree.component.css'
})
export class DocumentTreeComponent {
 treeControl = new NestedTreeControl<FileNode>(node => node.children);
  dataSource = new MatTreeNestedDataSource<FileNode>();
pdfSrc:any=""
closeResult: WritableSignal<string> = signal('');
isBrowser:any

  constructor(
        @Inject(PLATFORM_ID) private platformId: Object,
    
        private offcanvasService :NgbOffcanvas,
        private documentService: DocumentService, // Replace with actual service
    
  ) {
    this.isBrowser = isPlatformBrowser(this.platformId);
    
  }

  ngOnInit(): void {
    this.getAll();
  }

  
    getAll(){
      this.documentService.getDocumentTree().subscribe((res:any)=>{
      this.dataSource.data = res.data;
      },(err:any)=>{
      AppErrorShow.showError("Gestion des permissions",err)
      })
    }

  hasChild = (_: number, node: FileNode) => !!node.children && node.children.length > 0;


    open(content: TemplateRef<any>, url:string) {
      this.pdfSrc=url
      this.offcanvasService.open(content, { ariaLabelledBy: 'offcanvas-basic-title', panelClass:'details-panel' }).result.then(
        (result) => {
          this.closeResult.set(`Closed with: ${result}`);
        },
        (reason) => {
          this.closeResult.set(`Dismissed ${this.getDismissReason(reason)}`);
        },
      );
    }
  
    private getDismissReason(reason: any): string {
      switch (reason) {
        case OffcanvasDismissReasons.ESC:
          return 'by pressing ESC';
        case OffcanvasDismissReasons.BACKDROP_CLICK:
          return 'by clicking on the backdrop';
        default:
          return `with: ${reason}`;
      }
    }
  
}
