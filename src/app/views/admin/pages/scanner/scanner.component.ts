import { CommonModule, isPlatformBrowser } from '@angular/common';
import { ChangeDetectorRef, Component, Inject, PLATFORM_ID, TemplateRef, ViewEncapsulation } from '@angular/core';
import { FormsModule, NgForm } from '@angular/forms';
import { RouterModule } from '@angular/router';
import { NgbModal, NgbModule, NgbOffcanvas } from '@ng-bootstrap/ng-bootstrap';
import { NgSelectModule } from '@ng-select/ng-select';
import { NgxExtendedPdfViewerModule } from 'ngx-extended-pdf-viewer';
import { NgxPaginationModule } from 'ngx-pagination';
import { SampleSearchPipe } from '../../../../core/pipes/sample-search.pipe';
import { LoadingComponent } from '../../../components/loading/loading.component';
import { StatutComponent } from '../../../components/statut/statut.component';
import { ToastrService } from 'ngx-toastr';
import { DocumentService } from '../../../../core/services/document.service';
import { DossierService } from '../../../../core/services/dossier.service';
import { EmplacementService } from '../../../../core/services/emplacement.service';
import { EntiteAdminService } from '../../../../core/services/entite-admin.service';
import { ModePassationService } from '../../../../core/services/mode-passation.service';
import { SerieService } from '../../../../core/services/serie.service';
import { TypeMarcheService } from '../../../../core/services/type-marche.service';
import { AppErrorShow } from '../../../../core/utils/app-error-show';
declare var Dynamsoft: any;

interface ScannedFile {
  index: number;
  base64: string;
  nom: string;
  metadonnees: { cle: string; valeur: string }[];
}


@Component({
  selector: 'app-scanner',
  standalone: true,
  imports:[CommonModule,FormsModule,NgbModule,LoadingComponent,SampleSearchPipe,NgSelectModule,NgxPaginationModule,NgxExtendedPdfViewerModule,StatutComponent,RouterModule],
  templateUrl: './scanner.component.html',
  styleUrl: './scanner.component.css',
  encapsulation:ViewEncapsulation.None
})
export class ScannerComponent {
 DWObject: any;
 pdfSrc:any=""
isBrowser:any
loading:any
  metadonnees: { cle: string, valeur: string }[] = [
    { cle: '', valeur: '' }
  ];
    fileInput:any
  fileInput2:any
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
scannedFiles: ScannedFile[] = [];
scannedPages: { index: number }[] = [];
scannedImagesBase64: string[] = [];
scannedDocuments: {
  file: File;
  metadata: {
    title: string;
    type: string;
    reference?: string;
    commentaire?: string;
  };
}[] = [];


    constructor(
          @Inject(PLATFORM_ID) private platformId: Object,
          private offcanvasService :NgbOffcanvas,
              private toastrService:ToastrService,
               private empService:EmplacementService,
                  private dossierService:DossierService,
                  private documentService:DocumentService,
                  private serieService:SerieService,
                  private entiteService:EntiteAdminService,
                  private modePassationService:ModePassationService,
                  private typeMarcheService:TypeMarcheService,
                  private modalService:NgbModal,
                  private cdr: ChangeDetectorRef
    ){
            this.isBrowser = isPlatformBrowser(this.platformId);
      
    }

  ngOnInit(): void {
    Dynamsoft.DWT.ProductKey = 't01908AUAADdcza/BLJ0WZT2/i5AojbKa/CPLj3mbIE++Y1CR40dLYTTM5ss6zZ/gu8Qb9LIRMIk1g7YFtft/OqoLsgBmclZeT06e4JTxTsF4J01wcpcTsDE06bZVnBcmsAfeEZDzOZwAlUBaywXYlmP0yZAB3AKkAUhrDdQCbndRH37o1mfadaGhyxOcMt5ZJsgYJ01wcpfTJYg2ULvb7Z4ShMqXkwHcAuQWoP9HViUIrgC3AKmARYtdjagftuwyDQ==';

    Dynamsoft.DWT.Containers = [{
      ContainerId: 'dwtcontrolContainer', // 🔗 Correspond à l’id dans le HTML
      Width: 600,
      Height: 350
    }];

    Dynamsoft.DWT.ResourcesPath = 'assets/dwt/'; // <<< très important

    this.getSeries()
    this.getEmplacements()
    this.getMp()
    this.getTm()
    this.getEntites()
  }

  init(content: TemplateRef<any>){
   this.offcanvasService.open(content, { ariaLabelledBy: 'offcanvas-basic-title', panelClass:'details-panel' }).shown.subscribe(() =>{
   Dynamsoft.DWT.Load()
      .then(() => {
        this.DWObject = Dynamsoft.DWT.GetWebTwain('dwtcontrolContainer');

            if (this.DWObject) {
            const sources = this.DWObject.SourceCount;
            if (sources > 0) {
              for (let i = 0; i < sources; i++) {
                console.log('Scanner détecté :', this.DWObject.GetSourceNameItems(i));
              }
            } else {
              console.warn('Aucun scanner détecté');
            }
          }

        console.log("Scanner prêt");
      })
      .catch((err:any) => console.error("Erreur lors de l'init du scanner :", err));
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
      this.documentService.getAll().subscribe((res:any)=>{
        this.data=res.data?.data

      },
      (err:any)=>{
      AppErrorShow.showError("Gestion des documents",err)
      })
    }

      create(value:any,form:NgForm){

     const formData = new FormData();
    for (const key in value) {
      if (Object.prototype.hasOwnProperty.call(value, key) && (!key.includes('cle') || !key.includes('valeur')) ) {
        formData.append(key, value[key]);
      }
    }  
    
    this.scannedDocuments.forEach((doc, index) => {
      console.log('Nom:', doc.file.name, 'Taille:', doc.file.size);
      console.log('Type:', doc.file.type); // doit être "image/jpeg"

        formData.append(`files[]`, doc.file);
        formData.append(`metadata[]`, JSON.stringify(doc.metadata));
      });
    // if (this.fileInput==undefined || this.fileInput==null) {
    //   this.toastrService.error("Veuillez choisir un fichier PDF");
    //   return;
    // }

  //  formData.append('fichier', this.fileInput);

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
  
    this.documentService.storeFromScanner(formData).subscribe((res:any)=>{
      this.toastrService.success(res.message)
      form.resetForm()
      this.scannedDocuments=[]
      this.loading=false

  },
  (err:any)=>{
    this.loading=false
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
  

  open(content: TemplateRef<any>) {
    this.init(content)

    }

      addMetadonnee() {
    this.metadonnees.push({ cle: '', valeur: '' });
  }

  removeMetadonnee(index: number) {
    this.metadonnees.splice(index, 1);
  }

   upload(ev:any){
    this.fileInput=ev.target.files[0]
    if (this.fileInput) {
      const fileExtension = this.fileInput.name.split('.').pop()?.toLowerCase();
      if (fileExtension !== 'pdf') {
        this.toastrService.error('Seul les fichiers PDF sont autorisés.');
        this.fileInput = null;
      } else {
        this.toastrService.success('Fichier PDF valide.');
      }
    }
  }

  getFileUrl(file: File): string {
  return URL.createObjectURL(file);
}


scanAndRemoveBlankPages(): void {
  if (!this.DWObject) return;

  this.DWObject.SelectSource(() => {
    this.DWObject.OpenSource();
    this.DWObject.AcquireImage({}, async () => {
      const totalImages = this.DWObject.HowManyImagesInBuffer;
      console.log(`Total pages scannées : ${totalImages}`);
      this.scannedPages = [];

      // Traiter les pages une par une (de la fin vers le début)
      const indicesASupprimer: number[] = [];

      for (let i = totalImages - 1; i >= 0; i--) {
        await new Promise<void>((resolve) => {
         this.DWObject.ConvertToBase64(
  [i],
  Dynamsoft.DWT.EnumDWT_ImageType.IT_PNG, // ou IT_PNG si bien supporté
  async (result: any) => {
    try {
      const base64 = result._content; // Ex: '/9j/4AAQSkZJRgABAQ...'
      // Si pas de préfixe 'data:image/jpeg;base64,', on le rajoute :
      const base64WithPrefix = base64.startsWith('data:')
        ? base64
        : `data:image/jpeg;base64,${base64}`;

      const isBlank = await this.isBlankPage(base64WithPrefix);
      if (isBlank) {
        indicesASupprimer.push(i);
        console.log(`Page ${i} supprimée car blanche`);
      } else {
        // Extraction base64 brut (sans préfixe) pour le blob
        const base64Raw = base64WithPrefix.split(',')[1];
        const blob = this.base64ToBlob(base64Raw, 'image/jpeg');
        const file = new File([blob], `page-${i + 1}.jpg`, { type: 'image/jpeg', lastModified: Date.now() });

        console.log(base64Raw)

        this.scannedDocuments.push({
          file,
          metadata: {
            title: `Document ${i + 1}`,
            type: '',
            reference: '',
            commentaire: ''
          }
        });
        console.log(this.scannedDocuments)
        console.log(`Page ${i} conservée`);
      }
    } catch (err) {
      console.error(`Erreur page ${i} :`, err);
    }
    resolve();
  },
  (error: any) => {
    console.error(`Erreur conversion base64 page ${i} :`, error);
    resolve();
  }
);

        });
      }

      // Supprimer après toutes les vérifications
      for (const i of indicesASupprimer) {
        this.DWObject.RemoveImage(i);
      }

      // Trier les pages restantes
      //this.scannedPages.sort((a, b) => a - b);

       // ⚠️ Résout le NG0100
      this.cdr.detectChanges()
    });
  });
}


base64ToBlob(base64Data: string, contentType = 'image/png'): Blob {
  const byteCharacters = atob(base64Data);
  const byteArrays = [];

  for (let i = 0; i < byteCharacters.length; i += 512) {
    const slice = byteCharacters.slice(i, i + 512);
    const byteNumbers = new Array(slice.length);
    for (let j = 0; j < slice.length; j++) {
      byteNumbers[j] = slice.charCodeAt(j);
    }
    byteArrays.push(new Uint8Array(byteNumbers));
  }

  return new Blob(byteArrays, { type: contentType });
}

getImageAsBase64(index: number): Promise<string> {
  return new Promise((resolve, reject) => {
    this.DWObject.ConvertToBase64([index], Dynamsoft.DWT.EnumDWT_ImageType.IT_PDF, (base64:any) => {
      resolve(base64);
    }, (error:any) => {
      reject(error);
    });
  });
}

addMetadonneeToFile(file: ScannedFile): void {
  file.metadonnees.push({ cle: '', valeur: '' });
}

removeMetadonneeFromFile(file: ScannedFile, index: number): void {
  file.metadonnees.splice(index, 1);
}

/**
 * Analyse une image base64 pour détecter si c'est une page blanche
 * Retourne une Promise<boolean>
 */
isBlankPage(base64Image: string): Promise<boolean> {
  return new Promise((resolve) => {
    const img = new Image();
    img.src = 'data:image/png;base64,' + base64Image;

    img.onload = () => {
      // Créer un canvas
      const canvas = document.createElement('canvas');
      const ctx = canvas.getContext('2d');
      canvas.width = img.width;
      canvas.height = img.height;

      ctx?.drawImage(img, 0, 0);

      const imageData = ctx?.getImageData(0, 0, canvas.width, canvas.height);
      if (!imageData) {
        resolve(false);
        return;
      }

      const data = imageData.data;
      let totalPixels = canvas.width * canvas.height;
      let whitePixels = 0;

      // Seuil pour considérer un pixel blanc (RGB > 240)
      const threshold = 240;

      for (let i = 0; i < data.length; i += 4) {
        const r = data[i];
        const g = data[i + 1];
        const b = data[i + 2];
        if (r > threshold && g > threshold && b > threshold) {
          whitePixels++;
        }
      }

      // Si plus de 98% pixels blancs, c'est une page blanche
      const whiteRatio = whitePixels / totalPixels;
      resolve(whiteRatio > 0.98);
    };

    img.onerror = () => {
      resolve(false);
    };
  });
}


getPageImageSrc(index: number): string {
  if (!this.DWObject) return '';

  // On convertit directement une seule page (image)
  const base64 = this.DWObject.GetImagePartURL(index);
  return base64;
}
}
