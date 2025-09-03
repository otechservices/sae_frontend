import { ChangeDetectorRef, Component, Inject, PLATFORM_ID, signal, TemplateRef, ViewEncapsulation, WritableSignal } from '@angular/core';
import { DocumentService } from '../../../../../core/services/document.service';
import { NgbModal, NgbModule } from '@ng-bootstrap/ng-bootstrap';
import { ToastrService } from 'ngx-toastr';
import { AppErrorShow } from '../../../../../core/utils/app-error-show';
import { AppSweetAlert } from '../../../../../core/utils/app-sweet-alert';
import { LocalStorageService } from '../../../../../core/utils/local-stoarge-service';
import { CommonModule, isPlatformBrowser } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { NgSelectModule } from '@ng-select/ng-select';
import { NgxPaginationModule } from 'ngx-pagination';
import { SampleSearchPipe } from '../../../../../core/pipes/sample-search.pipe';
import { LoadingComponent } from '../../../../components/loading/loading.component';
import { NgbDatepickerModule, NgbOffcanvas, OffcanvasDismissReasons } from '@ng-bootstrap/ng-bootstrap';
import { NgxExtendedPdfViewerModule } from 'ngx-extended-pdf-viewer';
import { DossierService } from '../../../../../core/services/dossier.service';
import { StatutComponent } from '../../../../components/statut/statut.component';
import { SerieService } from '../../../../../core/services/serie.service';
import { RouterModule } from '@angular/router';
import { EmplacementService } from '../../../../../core/services/emplacement.service';
import { EntiteAdminService } from '../../../../../core/services/entite-admin.service';
import { ModePassationService } from '../../../../../core/services/mode-passation.service';
import { TypeMarcheService } from '../../../../../core/services/type-marche.service';
import { PublicService } from '../../../../../core/services/public.service';

@Component({
  selector: 'app-document-list',
  standalone: true,
  imports:[CommonModule,FormsModule,NgbModule,LoadingComponent,SampleSearchPipe,NgSelectModule,NgxPaginationModule,NgxExtendedPdfViewerModule,StatutComponent,RouterModule],
  templateUrl: './document-list.component.html',
  styleUrl: './document-list.component.css',
  encapsulation: ViewEncapsulation.None
})
export class DocumentListComponent {
selectedId: number | null = null;
is_active=null
buttonsPermission :any|undefined;
closeResult: WritableSignal<string> = signal('');
pdfSrc:any=""
isBrowser:any
  metadonnees: { cle: string, valeur: string }[] = [
    { cle: '', valeur: '' }
  ];

  actionTemplate:any
  fileInput:any
  fileInput2:any
  selected_data:any
  loading:any=false
  feature:any
  search_text=""
  title = 'frontend';
  data:any[]=[]
  dossiers:any[]=[]
  emplacements:any[]=[]
  series:any[]=[]
  sous_series:any[]=[]
  entites:any[]=[]
  mps:any[]=[]
  tms:any[]=[]
  natureDocs:any[]=['Marché public','Courrier départ','Courrier arrivée']
  actions:any
  nature_doc:any
  actions2:any[]=["list","add","show","edit","delete","status"]
  actionChosen:any
  tag="admin-documents"
  pg={
    pageSize:10,
    p:0,
    total:0
  }
  fileType:any
  typeDepot="direct"

  constructor(
    @Inject(PLATFORM_ID) private platformId: Object,
    private cdRef:ChangeDetectorRef,
    private empService:EmplacementService,
    private dossierService:DossierService,
    private docService:DocumentService,
    private serieService:SerieService,
    private entiteService:EntiteAdminService,
    private modePassationService:ModePassationService,
    private typeMarcheService:TypeMarcheService,
    private toastrService:ToastrService,
    private modalService:NgbModal,
    private offcanvasService :NgbOffcanvas,
    private publicService:PublicService,
    private rcService:DocumentService,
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
    this.getAll()
    //this.getDossiers()
    this.getSeries()
    this.getEmplacements()
    this.getMp()
    this.getTm()
    this.getEntites()
  }

  downloadImportFile(){
     this.dossierService.downloadFormat().subscribe((res:any)=>{
      window.open(res.data,'_open')
    },
    (err:any)=>{
    AppErrorShow.showError("Gestion des documents",err)
    })
  }

  getEmplacements(){
    this.empService.getAll().subscribe((res:any)=>{
      this.emplacements=res.data
    },
    (err:any)=>{
    AppErrorShow.showError("Gestion des documents",err)
    })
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
      this.dossiers=res.data?.data
    },
    (err:any)=>{
    AppErrorShow.showError("Gestion des documents",err)
    })
  }
  getAll(){
    this.docService.getAll().subscribe((res:any)=>{
      this.data=res.data?.data
      this.pg.total=res.data?.total
      this.modalService.dismissAll()
      this.selectedId=null
    },
    (err:any)=>{
    AppErrorShow.showError("Gestion des documents",err)
    })
  }


    getSeries(){
        this.serieService.getAll().subscribe((res:any)=>{
          this.series=res.data
        },
        (err:any)=>{
        AppErrorShow.showError("Gestion des Documents",err)
        })
      }
  
      getSousSeries(id:any){
        this.sous_series=this.series.find((el:any)=>el.id==id)?.sous_series
      }
    
      loadDossiers(id:any){
        this.dossiers=this.sous_series.find((el:any)=>el.id==id)?.dossiers
      }


upload(ev: any) {
  const files: FileList = ev.target.files;
  this.fileInput = []; // tableau pour stocker les fichiers sélectionnés

  if (files && files.length > 0) {
    this.fileInput = Array.from(files); // convertir FileList en tableau
    this.toastrService.success(`${this.fileInput.length} fichier(s) sélectionné(s).`);
  }
}

  add(content:any){
    this.modalService.open(content,{size:'lg'});
  }
  
  
  edit(content:any){
    if(!this.verifyIfElementChecked()) return ;
    this.getSousSeries(this.selected_data.dossier.sous_serie.serie.id)
    this.loadDossiers(this.selected_data.dossier.sous_serie.id)
    this.modalService.open(content,{size:'lg'});
  }

  verifyIfElementChecked(){
    console.log(this.selected_data)
    if (this.selected_data==null) {
      this.toastrService.warning("Aucun élément selectionné");
      return false;
    }
    return true;
  }

  checked(el:any){
    this.metadonnees.splice(0, 1);
    el.metadonnees.forEach((meta:any)=>{
        this.metadonnees.push({
          cle: meta.cle,
          valeur: meta.valeur
        });        
      })
    this.selected_data=el;
  }

  create(value:any){

     const formData = new FormData();
    for (const key in value) {
      if (Object.prototype.hasOwnProperty.call(value, key) && (!key.includes('cle') || !key.includes('valeur')) ) {
        formData.append(key, value[key]);
      }
    }   
   

    if (this.typeDepot=="direct") {
       if (this.fileInput==undefined || this.fileInput==null) {
        this.toastrService.error("Veuillez choisir un fichier PDF");
        return;
      }
         this.fileInput.forEach((file:any, index:any) => {
          formData.append('files[]', file, file.name);
        });
    }
  

    const metas: Record<string, string>[] = [];
    this.metadonnees.forEach(meta => {
      if (meta.cle && meta.valeur) {
        metas.push({
          "cle": meta.cle,
          "valeur": meta.valeur
        });
      }
    });

    formData.append('metadonnees', JSON.stringify(metas));


    this.loading=true
  
    this.docService.store(formData).subscribe((res:any)=>{
      this.toastrService.success(res.message)
      this.getAll()
      this.loading=false

  },
  (err:any)=>{
    this.loading=false
    AppErrorShow.showError("Gestion des documents",err)

   
  })
  }

  getPage(event:any){
    this.pg.p=event
  }


  update(value:any){

       const formData = new FormData();
    for (const key in value) {
      if (Object.prototype.hasOwnProperty.call(value, key) && (!key.includes('cle') || !key.includes('valeur')) ) {
        formData.append(key, value[key]);
      }
    }   
    if (this.fileInput!=undefined) {
    formData.append('fichier', this.fileInput);
    }

    const metas: Record<string, string>[] = [];
    this.metadonnees.forEach(meta => {
      if (meta.cle && meta.valeur) {
        metas.push({
          "cle": meta.cle,
          "valeur": meta.valeur
        });
      }
    });

    formData.append('metadonnees', JSON.stringify(metas));
    this.loading=true

    this.docService.update(this.selected_data.id,formData).subscribe((res:any)=>{
      this.toastrService.success(res.message)
      this.getAll()
      this.loading=false

  },
  (err:any)=>{
    this.loading=false
    AppErrorShow.showError("Gestion des documents",err)

  })
  }

  delete(){
    let confirmed=AppSweetAlert.confirmBox('info','Suppression','Voulez vous vraiment retirer cet élément?',);
    confirmed.then((result:any)=>{
       if (result.isConfirmed) {
        this.docService.delete(this.selected_data.id).subscribe((res:any)=>{
          this.toastrService.success(res.message)
          this.getAll()
      },
      (err:any)=>{
        AppErrorShow.showError("Gestion des documents",err)

      })
              }
            })

}
    show(content:any){
    if(!this.verifyIfElementChecked()) return ;
    this.modalService.open(content,{size:'lg'});
  }

      setStatus(value:any){
  
      this.toastrService.warning("Opération en cours")
        this.loading=true
          this.docService.setStatus(this.selected_data.id,value).subscribe((res:any)=>{
            this.toastrService.success(res.message)
            this.loading=false
            this.getAll()
        },
        (err:any)=>{
          this.loading=false
          console.log(err)
            AppSweetAlert.simpleAlert("error","Gestion des utilisateurs",err.error.message)
        })
    }

getJson(arr:any){
  return JSON.parse(arr)
}

  addMetadonnee() {
    this.metadonnees.push({ cle: '', valeur: '' });
  }

  removeMetadonnee(index: number) {
    this.metadonnees.splice(index, 1);
  }


	open(content: TemplateRef<any>, url:string) {

    this.loading=true
    this.publicService.getUrls({ paths: [url] }).subscribe((res:any)=>{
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


  upload2(event:any){
    if (event.target.files.length>0) {
      this.fileInput=event.target.files[0]
    }
  }
  upload3(event:any){
    if (event.target.files.length>0) {
      this.fileInput2=event.target.files
    }
  }

    import(value:any){

    this.loading=true

    let formData = new FormData();
    formData.append('code',value.code);
    
      for (let i = 0; i < this.fileInput2.length; i++) {
          formData.append('files[]', this.fileInput2[i]);
      }
  
    this.rcService.import(formData).subscribe((res:any)=>{
      this.toastrService.success(res.message)
      this.loading=false
      this.getAll()

  },
  (err:any)=>{
    this.loading=false
    AppErrorShow.showError("Gestion des engagements",err)

   
  })
  }

}
