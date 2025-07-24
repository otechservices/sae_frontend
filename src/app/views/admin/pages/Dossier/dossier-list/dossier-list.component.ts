import { ChangeDetectorRef, Component } from '@angular/core';
import { DossierService } from '../../../../../core/services/dossier.service';
import { NgbModal, NgbModule } from '@ng-bootstrap/ng-bootstrap';
import { ToastrService } from 'ngx-toastr';
import { AppErrorShow } from '../../../../../core/utils/app-error-show';
import { AppSweetAlert } from '../../../../../core/utils/app-sweet-alert';
import { LocalStorageService } from '../../../../../core/utils/local-stoarge-service';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { NgSelectModule } from '@ng-select/ng-select';
import { NgxPaginationModule } from 'ngx-pagination';
import { SampleSearchPipe } from '../../../../../core/pipes/sample-search.pipe';
import { LoadingComponent } from '../../../../components/loading/loading.component';
import { RegleConservationService } from '../../../../../core/services/regle-conservation.service';
import { SerieService } from '../../../../../core/services/serie.service';

@Component({
  selector: 'app-dossier-list',
  standalone: true,
  imports:[CommonModule,FormsModule,NgbModule,LoadingComponent,SampleSearchPipe,NgSelectModule,NgxPaginationModule],
  templateUrl: './dossier-list.component.html',
  styleUrl: './dossier-list.component.css'
})
export class DossierListComponent {
selectedId: number | null = null;
is_active=null
buttonsPermission :any|undefined;
  fileInput:any

  actionTemplate:any
  selected_data:any
  loading:any=false
  feature:any
  search_text=""
  title = 'frontend';
  data:any[]=[]
  dossiers:any[]=[]
  regles:any[]=[]
  series:any[]=[]
  sous_series:any[]=[]
  actions:any
  actions2:any[]=["list","add","show","edit","delete","status"]
  actionChosen:any
  tag="admin-permissions"
  pg={
    pageSize:10,
    p:1,
    total:0
  }

  constructor(
    private cdRef:ChangeDetectorRef,
    private dossierService:DossierService,
    private serieService:SerieService,
    private rgService:RegleConservationService,
    private toastrService:ToastrService,
    private modalService:NgbModal,
    private localService:LocalStorageService
    ){
    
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
    this.getRC()
    this.getSeries()
  }

    getRC(){
    this.rgService.getAll().subscribe((res:any)=>{
      this.regles=res.data
    },
    (err:any)=>{
    AppErrorShow.showError("Gestion des règles de conservations",err)
    })
  }


  getAll(){
    this.dossierService.getAll().subscribe((res:any)=>{
      this.data=res.data?.data
      this.dossiers=res.data?.data
      this.pg.total=res.data?.total
      this.modalService.dismissAll()
      this.selectedId=null
    },
    (err:any)=>{
    AppErrorShow.showError("Gestion des permissions",err)
    })
  }

    getSeries(){
      this.serieService.getAll().subscribe((res:any)=>{
        this.series=res.data
      },
      (err:any)=>{
      AppErrorShow.showError("Gestion des règles de conservations",err)
      })
    }

    getSousSeries(id:any){
      this.sous_series=this.series.find((el:any)=>el.id==id)?.sous_series
    }
  
    getDossiers(id:any){
      this.dossiers=this.sous_series.find((el:any)=>el.id==id)?.dossiers
    }


    
    upload2(event:any){
    if (event.target.files.length>0) {
      this.fileInput=event.target.files[0]
    }
  }
  

  add(content:any){
    this.sous_series=[]
    this.dossiers=[]
    this.modalService.open(content,{size:'lg'});
  }
  
  
  edit(content:any){
    if(!this.verifyIfElementChecked()) return ;
    this.sous_series=[]
    this.dossiers=[]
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
    this.selected_data=el;
  }

  create(value:any){

    this.loading=true
  
    this.dossierService.store(value).subscribe((res:any)=>{
      this.toastrService.success(res.message)
      this.getAll()
      this.getSeries()
      this.loading=false

  },
  (err:any)=>{
    this.loading=false
    AppErrorShow.showError("Gestion des permissions",err)

   
  })
  }

  getPage(event:any){
    this.pg.p=event
  }


  update(value:any){
    this.loading=true

    this.dossierService.update(this.selected_data.id,value).subscribe((res:any)=>{
      this.toastrService.success(res.message)
      this.getAll()
      this.loading=false

  },
  (err:any)=>{
    this.loading=false
    AppErrorShow.showError("Gestion des permissions",err)

  })
  }

  delete(){
    let confirmed=AppSweetAlert.confirmBox('info','Suppression','Voulez vous vraiment retirer cet élément?',);
    confirmed.then((result:any)=>{
       if (result.isConfirmed) {
        this.dossierService.delete(this.selected_data.id).subscribe((res:any)=>{
          this.toastrService.success(res.message)
          this.getAll()
      },
      (err:any)=>{
        AppErrorShow.showError("Gestion des permissions",err)

      })
              }
            })

}
    show(content:any){
    if(!this.verifyIfElementChecked()) return ;
    this.modalService.open(content,{size:'lg'});
  }

      import(){

    this.loading=true

    let formData = new FormData();
    formData.append('excel_file',this.fileInput);
  
    this.dossierService.import(formData).subscribe((res:any)=>{
      this.toastrService.success(res.message)
      console.log(res)
      this.loading=false
      this.getAll()

  },
  (err:any)=>{
    this.loading=false
    AppErrorShow.showError("Gestion des engagements",err)

   
  })
  }

    downloadImportFile(){
     this.dossierService.downloadFormat().subscribe((res:any)=>{
      window.open(res.data,'_open')
    },
    (err:any)=>{
    AppErrorShow.showError("Gestion des documents",err)
    })
  }

      setStatus(value:any){
  
      this.toastrService.warning("Opération en cours")
        this.loading=true
          this.dossierService.setStatus(this.selected_data.id,value).subscribe((res:any)=>{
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



}
