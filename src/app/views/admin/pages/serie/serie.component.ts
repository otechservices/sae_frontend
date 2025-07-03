import { CommonModule } from '@angular/common';
import { ChangeDetectorRef, Component } from '@angular/core';
import { FormsModule } from '@angular/forms';
import { NgbModal, NgbModule } from '@ng-bootstrap/ng-bootstrap';
import { NgSelectModule } from '@ng-select/ng-select';
import { NgxPaginationModule } from 'ngx-pagination';
import { SampleSearchPipe } from '../../../../core/pipes/sample-search.pipe';
import { LoadingComponent } from '../../../components/loading/loading.component';
import { SerieService } from '../../../../core/services/serie.service';
import { ToastrService } from 'ngx-toastr';
import { AppErrorShow } from '../../../../core/utils/app-error-show';
import { AppSweetAlert } from '../../../../core/utils/app-sweet-alert';
import { LocalStorageService } from '../../../../core/utils/local-stoarge-service';
import { MatTooltipModule } from '@angular/material/tooltip';

@Component({
  selector: 'app-serie',
  standalone: true,
  imports:[CommonModule,FormsModule,NgbModule,LoadingComponent,SampleSearchPipe,NgSelectModule,NgxPaginationModule,MatTooltipModule],
  templateUrl: './serie.component.html',
  styleUrl: './serie.component.css'
})
export class SerieComponent {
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
  tag="admin-règles de conservations"
  pg={
    pageSize:10,
    p:1,
    total:0
  }
  isPaginate=true
  remoteSearchData: any[] = []

  constructor(
    private cdRef:ChangeDetectorRef,
    private rcService:SerieService,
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
  }

  getAll(){
    this.rcService.getAll().subscribe((res:any)=>{
     this.isPaginate=res.isPaginate
      if (this.isPaginate) {
        this.data=res.data.data
        this.pg.p=res.data.current_page
        this.pg.total=res.data.total
      }else{
      this.data=res.data
      this.pg.p=1
      this.pg.total=res.data.length
      }
     this.selectedId=null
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

    onSearchChange() {
  const localResults = this.data.filter(d => d.designation.includes(this.search_text));
  if (this.search_text.length > 2 && localResults.length === 0) {
    this.searchRemotely();
  }
}

  searchRemotely() {
  if (!this.search_text || this.search_text.trim().length < 2) return;

  this.loading = true;

  this.rcService.search({search:this.search_text}).subscribe({
    next: (result:any) => {
      this.remoteSearchData = result.data;
      this.data = this.remoteSearchData;
      this.pg.p=1
      this.pg.total=this.data.length
      this.loading = false;
      console.log(this.remoteSearchData);
    },
    error: (err:any) => {
      console.error(err);
      this.loading = false;
    }
  });
}


resetSearch() {
  this.search_text = '';
  this.isPaginate=true;
  this.pg.p = 1; // reset pagination si utilisée
  this.getAll(); // méthode pour recharger les données initiales
}

}
