import { ChangeDetectorRef, Component } from '@angular/core';
import { NgbModal, NgbModule } from '@ng-bootstrap/ng-bootstrap';
import { ToastrService } from 'ngx-toastr';
import { RegleConservationService } from '../../../../core/services/regle-conservation.service';
import { AppErrorShow } from '../../../../core/utils/app-error-show';
import { AppSweetAlert } from '../../../../core/utils/app-sweet-alert';
import { LocalStorageService } from '../../../../core/utils/local-stoarge-service';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { RouterModule } from '@angular/router';
import { NgSelectModule } from '@ng-select/ng-select';
import { NgxPaginationModule } from 'ngx-pagination';
import { SampleSearchPipe } from '../../../../core/pipes/sample-search.pipe';
import { LoadingComponent } from '../../../components/loading/loading.component';
import { EmplacementService } from '../../../../core/services/emplacement.service';

@Component({
  selector: 'app-emplacement',
  standalone: true,
  imports:[CommonModule,FormsModule,NgbModule,LoadingComponent,SampleSearchPipe,NgSelectModule,NgxPaginationModule,RouterModule],
  templateUrl: './emplacement.component.html',
  styleUrl: './emplacement.component.css'
})
export class EmplacementComponent {
selectedId: number | null = null;
is_active=null
buttonsPermission :any|undefined;

  actionTemplate:any
  selected_data:any
  loading:any=false
  feature:any
  search_text=""
  title = 'frontend';
  data:any[]=[]
  features:any[]=[]
  actions:any
  actions2:any[]=["list","add","show","edit","delete","status"]
  actionChosen:any
  tag="admin-emplacements"
  pg={
    pageSize:10,
    p:0,
    total:0
  }
  fileInput:any

  constructor(
    private cdRef:ChangeDetectorRef,
    private rcService:EmplacementService,
    private toastrService:ToastrService,
    private modalService:NgbModal,
    private emplacementService:EmplacementService,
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
  }

  getAll(){
    this.rcService.getAll().subscribe((res:any)=>{
      this.data=res.data
      this.pg.total=res.data.length
      this.modalService.dismissAll()
      this.selectedId=null
    },
    (err:any)=>{
    AppErrorShow.showError("Gestion des emplacements",err)
    })
  }

  add(content:any){
    this.modalService.open(content,{size:'lg'});
  }
  
  
  edit(content:any){
    if(!this.verifyIfElementChecked()) return ;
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
  
    this.rcService.store(value).subscribe((res:any)=>{
      this.toastrService.success(res.message)
      this.getAll()
      this.loading=false

  },
  (err:any)=>{
    this.loading=false
    AppErrorShow.showError("Gestion des emplacements",err)

   
  })
  }

  getPage(event:any){
    this.pg.p=event
  }


  update(value:any){
    this.loading=true

    this.rcService.update(this.selected_data.id,value).subscribe((res:any)=>{
      this.toastrService.success(res.message)
      this.getAll()
      this.loading=false

  },
  (err:any)=>{
    this.loading=false
    AppErrorShow.showError("Gestion des emplacements",err)

  })
  }

  delete(){
    let confirmed=AppSweetAlert.confirmBox('info','Suppression','Voulez vous vraiment retirer cet élément?',);
    confirmed.then((result:any)=>{
       if (result.isConfirmed) {
        this.rcService.delete(this.selected_data.id).subscribe((res:any)=>{
          this.toastrService.success(res.message)
          this.getAll()
      },
      (err:any)=>{
        AppErrorShow.showError("Gestion des emplacements",err)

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
          this.rcService.setStatus(this.selected_data.id,value).subscribe((res:any)=>{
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


    
    upload2(event:any){
    if (event.target.files.length>0) {
      this.fileInput=event.target.files[0]
    }
  }
  
      import(){

    this.loading=true

    let formData = new FormData();
    formData.append('excel_file',this.fileInput);

    this.emplacementService.import(formData).subscribe((res:any)=>{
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

}
