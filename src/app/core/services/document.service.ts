import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { Observable } from 'rxjs';
import { ConfigService } from '../utils/config-service';

@Injectable({
  providedIn: 'root'
})
export class DocumentService {
url = ConfigService.toApiUrl('documents');

  constructor(private http: HttpClient) { }

  getAll(): Observable<any> {
    return this.http.get<any>(this.url, ConfigService.addAction('list'));
  }

  store(ressource: object) {
    return this.http.post(this.url, ressource,ConfigService.addAction('CREER'));
  }

   importAll(ressource: object) {
    return this.http.post(this.url+'-import-masse', ressource,ConfigService.addAction('CREER'));
  }
  
  search(ressource: any, pageSize:any,page:any) {
    return this.http.post(`${this.url}-search?per_page=${pageSize}&page=${page}`, ressource,ConfigService.addAction('CREER'));
  }

  getDocumentTree() {
    return this.http.get(this.url+'-tree',ConfigService.addAction('CREER'));
  }

  copyStore(ressource: object) {
    return this.http.post(this.url+'-copy', ressource,ConfigService.addAction('CREER'));
  }
  show(id: number) {
    return this.http.get(`${this.url}/${id}`, ConfigService.addAction('RECUPERER'));
  }
  update( id: number,ressource: any) {
    ressource.append('_method', 'patch');
    return this.http.post(`${this.url}/${id}`, ressource, ConfigService.addAction('MODIFIER'));
  }
  delete(id: number) {
    return this.http.delete(`${this.url}/${id}`, ConfigService.addAction('SUPPRIMER'));
  }
  state(id: number) {
    return this.http.get(`${this.url}/${id}/status`, ConfigService.addAction('CHANGER_STATUT'));
  }

    storeFromScanner(ressource: object) {
    return this.http.post(`${this.url}-from-scanner`, ressource,ConfigService.addAction('CREER'));
  }

  setStatus(id:any,status:any){
      return this.http.get<any>(`${this.url}${id}/state/${status}`,
       ConfigService.addAction('CHANGER_STATUT'));
    }

      import(res:any) {
    return this.http.post(this.url+'-import',res,ConfigService.addAction('CREER'));
  }
}
