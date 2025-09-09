import { CommonModule } from '@angular/common';
import { ChangeDetectorRef, Component } from '@angular/core';
import { FormsModule } from '@angular/forms';
import { NgbModal, NgbModule } from '@ng-bootstrap/ng-bootstrap';
import { NgSelectModule } from '@ng-select/ng-select';
import { NgxPaginationModule } from 'ngx-pagination';
import { SampleSearchPipe } from '../../../../core/pipes/sample-search.pipe';
import { LoadingComponent } from '../../../components/loading/loading.component';
import { ToastrService } from 'ngx-toastr';
import { RegleConservationService } from '../../../../core/services/regle-conservation.service';
import { AppErrorShow } from '../../../../core/utils/app-error-show';
import { AppSweetAlert } from '../../../../core/utils/app-sweet-alert';
import { LocalStorageService } from '../../../../core/utils/local-stoarge-service';
import { RoleService } from '../../../../core/services/role.service';
import { DossierService } from '../../../../core/services/dossier.service';
import { ListDiffusionService } from '../../../../core/services/list-diffusion.service';

@Component({
  selector: 'app-list-diffusion',
  standalone: true,
  imports:[CommonModule,FormsModule,NgbModule,LoadingComponent,SampleSearchPipe,NgSelectModule,NgxPaginationModule],
  templateUrl: './list-diffusion.component.html',
  styleUrl: './list-diffusion.component.css'
})
export class ListDiffusionComponent {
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
  roles:any[]=[]
  dossiers:any[]=[]
  actions:any
  actions2:any[]=["list","add","show","edit","delete","status"]
  actionChosen:any
  tag="admin-règles de conservations"
  pg={
    pageSize:10,
    p:0,
    total:0
  }

  constructor(
    private cdRef:ChangeDetectorRef,
    private rcService:ListDiffusionService,
    private toastrService:ToastrService,
    private modalService:NgbModal,
    private localService:LocalStorageService,
    private roleService:RoleService,
    private dossierService:DossierService,
    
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
    this.getRôles()
    this.getDossiers()
  }


    getDossiers(){
    this.dossierService.getAll().subscribe((res:any)=>{
      this.dossiers=res.data
    },
    (err:any)=>{
    AppErrorShow.showError("Gestion des dossiers",err)
    })
  }


    getRôles(){
    this.roleService.getAll().subscribe((res:any)=>{
      this.roles=res.data
    },
    (err:any)=>{
AppErrorShow.showError("Gestion des rôles",err)
    })
  }


  getAll(){
    this.rcService.getAll().subscribe((res:any)=>{
      this.data=res.data
      this.pg.total=res.data.length
      this.modalService.dismissAll()
      this.selectedId=null
    },
    (err:any)=>{
    AppErrorShow.showError("Gestion des règles de conservations",err)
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
    AppErrorShow.showError("Gestion des règles de conservations",err)

   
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
    AppErrorShow.showError("Gestion des règles de conservations",err)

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
        AppErrorShow.showError("Gestion des règles de conservations",err)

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

}
