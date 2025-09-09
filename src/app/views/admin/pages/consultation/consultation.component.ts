import { CommonModule, isPlatformBrowser } from '@angular/common';
import { ChangeDetectorRef, Component, Inject, PLATFORM_ID, signal, TemplateRef, ViewEncapsulation, WritableSignal } from '@angular/core';
import { NgbModal, NgbModule, NgbOffcanvas, OffcanvasDismissReasons } from '@ng-bootstrap/ng-bootstrap';
import { ToastrService } from 'ngx-toastr';
import { DocumentService } from '../../../../core/services/document.service';
import { DossierService } from '../../../../core/services/dossier.service';
import { LocalStorageService } from '../../../../core/utils/local-stoarge-service';
import { AppErrorShow } from '../../../../core/utils/app-error-show';
import { FormsModule } from '@angular/forms';
import { NgSelectModule } from '@ng-select/ng-select';
import { NgxExtendedPdfViewerModule } from 'ngx-extended-pdf-viewer';
import { NgxPaginationModule } from 'ngx-pagination';
import { SampleSearchPipe } from '../../../../core/pipes/sample-search.pipe';
import { LoadingComponent } from '../../../components/loading/loading.component';
import { StatutComponent } from '../../../components/statut/statut.component';
import { EntiteAdminService } from '../../../../core/services/entite-admin.service';
import { ModePassationService } from '../../../../core/services/mode-passation.service';
import { TypeMarcheService } from '../../../../core/services/type-marche.service';
import { PublicService } from '../../../../core/services/public.service';

@Component({
  selector: 'app-consultation',
  standalone: true,
  imports:[CommonModule,FormsModule,NgbModule,LoadingComponent,SampleSearchPipe,NgSelectModule,NgxPaginationModule,NgxExtendedPdfViewerModule,StatutComponent],
  templateUrl: './consultation.component.html',
  styleUrl: './consultation.component.css',
  encapsulation:ViewEncapsulation.None
})
export class ConsultationComponent {
selectedId: number | null = null;
is_active=null
searchTerm=null
buttonsPermission :any|undefined;
pdfSrc:any=""
search_text:any=""
isBrowser:any
dossiers:any[]=[]
data:any[]=[]
 entites:any[]=[]
  mps:any[]=[]
  tms:any[]=[]
selected_data:any
loading:any=false
 tag="admin-consultation"
  pg={
    pageSize:10,
    p:1,
    total:0
  }
closeResult: WritableSignal<string> = signal('');
  fileType:any



      constructor(
        @Inject(PLATFORM_ID) private platformId: Object,
        private cdRef:ChangeDetectorRef,
        private publicService:PublicService,
        private dossierService:DossierService,
        private entiteService:EntiteAdminService,
        private modePassationService:ModePassationService,
        private typeMarcheService:TypeMarcheService,
        private rcService:DocumentService,
        private toastrService:ToastrService,
        private modalService:NgbModal,
        private offcanvasService :NgbOffcanvas,
        private localService:LocalStorageService
        ){
          this.isBrowser = isPlatformBrowser(this.platformId);

      }

    ngOnInit(): void {
      //this.actions=AppActions
    this.buttonsPermission = {
        show:true,
        add:true,
        edit:true,
        delete:true
      };
    this.init()
    }


     init(){
      this.getDossiers()
      this.getMp()
      this.getTm()
      this.getEntites()
      }
    

       getEntites(){
    this.entiteService.getAll().subscribe((res:any)=>{
      this.entites=res.data
    },
    (err:any)=>{
    AppErrorShow.showError("Gestion des documents",err)
    })
  } 

  getMp(){
    this.modePassationService.getAll().subscribe((res:any)=>{
      this.mps=res.data
    },
    (err:any)=>{
    AppErrorShow.showError("Gestion des documents",err)
    })
  } 

  getTm(){
    this.typeMarcheService.getAll().subscribe((res:any)=>{
      this.tms=res.data
    },
    (err:any)=>{
    AppErrorShow.showError("Gestion des documents",err)
    })
  }
      getDossiers(){
        this.dossierService.getAll().subscribe((res:any)=>{
          this.dossiers=res.data
        },
        (err:any)=>{
        this.toastrService.error(err.error?.message,'Dossier')
        //AppErrorShow.showError("Gestion des documents",err)
        })
      }
      search(value:any){
        this.loading=true
        this.searchTerm=value
        this.rcService.search(value,this.pg.pageSize,this.pg.p).subscribe((res:any)=>{
          this.loading=false
          this.data=res.data?.data
          this.pg.total=res.data?.total
          this.modalService.dismissAll()
          this.selectedId=null
        },
        (err:any)=>{
         this.loading=false
        AppErrorShow.showError("Gestion des documents",err)
        })
      }


       verifyIfElementChecked(){
        if (this.selected_data==null) {
          this.toastrService.warning("Aucun élément selectionné");
          return false;
        }
        return true;
      }

         show(content:any){
          if(!this.verifyIfElementChecked()) return ;
          this.modalService.open(content,{size:'lg'});
        }


        checked(el:any){
          this.selected_data=el;
        }

          open(content: TemplateRef<any>, url:string,id:any,dossierId:any) {
             this.loading=true
    this.publicService.getUrls({ paths: [url], document_id: id, dossier_id:dossierId }).subscribe((res:any)=>{
      this.loading=false
       this.pdfSrc=res[0]
      // window.open( this.pdfSrc,'_blank')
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
        
   getPage(event:any){
      this.pg.p=event
      this.search(this.searchTerm)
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
