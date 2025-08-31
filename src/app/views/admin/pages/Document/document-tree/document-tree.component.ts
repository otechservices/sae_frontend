import { NestedTreeControl } from '@angular/cdk/tree';
import { CommonModule, isPlatformBrowser } from '@angular/common';
import { Component, Inject, PLATFORM_ID, signal, TemplateRef, ViewEncapsulation, WritableSignal } from '@angular/core';
import { MatButtonModule } from '@angular/material/button';
import { MatIconModule } from '@angular/material/icon';
import { MatTreeModule, MatTreeNestedDataSource } from '@angular/material/tree';
import { NgbModal, NgbModule, NgbOffcanvas, OffcanvasDismissReasons } from '@ng-bootstrap/ng-bootstrap';
import { NgxExtendedPdfViewerModule } from 'ngx-extended-pdf-viewer';
import { DocumentService } from '../../../../../core/services/document.service';
import { AppErrorShow } from '../../../../../core/utils/app-error-show';
import { PublicService } from '../../../../../core/services/public.service';
import { LoadingComponent } from '../../../../components/loading/loading.component';


interface FileNode {
  name: string;
  type: 'file' | 'folder';
  children?: FileNode[];
}

export interface Item {
  name: string;
  type: 'serie' | 'sous_serie' | 'folder' | 'file';
  path?: string; // pour les fichiers
  children?: Item[];
}

@Component({
  selector: 'app-document-tree',
  standalone: true,
  imports: [
    CommonModule,
     MatTreeModule,
    MatIconModule,
    MatButtonModule,
    NgxExtendedPdfViewerModule,
    NgbModule,
    LoadingComponent,
  ],
  templateUrl: './document-tree.component.html',
  styleUrl: './document-tree.component.css',
    encapsulation: ViewEncapsulation.None
  
})
export class DocumentTreeComponent {
 treeControl = new NestedTreeControl<FileNode>(node => node.children);
  dataSource = new MatTreeNestedDataSource<FileNode>();
pdfSrc:any=""
closeResult: WritableSignal<string> = signal('');
isBrowser:any
active = 1;
loading = false;
items: Item[] = []; // contenu actuel affiché
history: Item[][] = []; // pour revenir en arrière
currentPath: string[] = [];
fileType:any
  constructor(
        @Inject(PLATFORM_ID) private platformId: Object,
        private publicService:PublicService,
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

          this.items = res.data;
        this.history = [];
        this.currentPath = [];

      },(err:any)=>{
      AppErrorShow.showError("Gestion des permissions",err)
      })
    }

  hasChild = (_: number, node: FileNode) => !!node.children && node.children.length > 0;


    open(content: TemplateRef<any>, url:string) {
       this.loading=true
    this.publicService.getUrls({ paths: [url] }).subscribe((res:any)=>{
      this.loading=false
       this.pdfSrc=res[0]

       console.log(res[0]);
      // window.open( this.pdfSrc,'_blank')


       // Déterminer le type de fichier
    const urlParams = new URL(this.pdfSrc!).searchParams; // le ! dit à TS que pdfSrc n'est pas undefined
const path = urlParams.get('path');
if (path) {
    const ext = path.split('.').pop()?.toLowerCase();
    this.fileType = 'other';
    if (['jpg','jpeg','png','gif','bmp'].includes(ext ?? " ")) this.fileType = 'image';
    else if (ext === 'pdf') this.fileType = 'pdf';
    else if (['doc','docx'].includes(ext ?? " ")) this.fileType = 'word';
    else if (['xls','xlsx'].includes(ext ?? " ")) this.fileType = 'excel';
          console.log(this.fileType,ext);

}

		this.offcanvasService.open(content, { ariaLabelledBy: 'offcanvas-basic-title', panelClass:'details-panel' }).result.then(
			(result) => {
				this.closeResult.set(`Closed with: ${result}`);
			},
			(reason) => {
				this.closeResult.set(`Dismissed ${this.getDismissReason(reason)}`);
			},
		);
    },
    (err:any)=>{
      this.loading=false
    AppErrorShow.showError("Gestion des documents",err)
    })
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

    openFolder(content:any, item: Item) {
  if (item.type === 'file') {
   this.openFile(content,item.path)
    return;
  }

  if (item.children) {
    this.history.push(this.items); // pour revenir
    this.items = item.children;
    this.currentPath.push(item.name);
  }
}
	openFile(content:any, url:string|undefined) {

    this.loading=true
    this.publicService.getUrls({ paths: [url] }).subscribe((res:any)=>{
      this.loading=false
       this.pdfSrc=res[0]

       console.log(res[0]);
      // window.open( this.pdfSrc,'_blank')


       // Déterminer le type de fichier
    const urlParams = new URL(this.pdfSrc!).searchParams; // le ! dit à TS que pdfSrc n'est pas undefined
const path = urlParams.get('path');
if (path) {
    const ext = path.split('.').pop()?.toLowerCase();
    this.fileType = 'other';
    if (['jpg','jpeg','png','gif','bmp'].includes(ext ?? " ")) this.fileType = 'image';
    else if (ext === 'pdf') this.fileType = 'pdf';
    else if (['doc','docx'].includes(ext ?? " ")) this.fileType = 'word';
    else if (['xls','xlsx'].includes(ext ?? " ")) this.fileType = 'excel';
          console.log(this.fileType,ext);

}

		this.offcanvasService.open(content, { ariaLabelledBy: 'offcanvas-basic-title', panelClass:'details-panel' }).result.then(
			(result) => {
				this.closeResult.set(`Closed with: ${result}`);
			},
			(reason) => {
				this.closeResult.set(`Dismissed ${this.getDismissReason(reason)}`);
			},
		);
    },
    (err:any)=>{
      this.loading=false
    AppErrorShow.showError("Gestion des documents",err)
    })
   
	}

    goBack() {
  if (this.history.length > 0) {
    this.items = this.history.pop()!;
    this.currentPath.pop();
  }
}
}
