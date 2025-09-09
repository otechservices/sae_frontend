import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { Observable } from 'rxjs';
import { ConfigService } from '../utils/config-service';

@Injectable({
  providedIn: 'root'
})
export class DossierService {
 url = ConfigService.toApiUrl('dossiers');

  constructor(private http: HttpClient) { }

  getAll(page?:any, per_page?:any): Observable<any> {
    if (page) {
          return this.http.get<any>(this.url+`?page=${page}&per_page=${per_page}`, ConfigService.addAction('LISTER'));

    }else{
          return this.http.get<any>(this.url, ConfigService.addAction('LISTER'));
    }
  }

  store(ressource: object) {
    return this.http.post(this.url, ressource,ConfigService.addAction('CREER'));
  }

  downloadFormat() {
    return this.http.get(this.url+'-format',ConfigService.addAction('CREER'));
  }
  import(res:any) {
    return this.http.post(this.url+'-import',res,ConfigService.addAction('CREER'));
  }
  
  show(id: number) {
    return this.http.get(`${this.url}/${id}`, ConfigService.addAction('RECUPERER'));
  }
  update(id: number,ressource: any) {
    ressource['_method']="patch"
    return this.http.post(`${this.url}/${id}`, ressource, ConfigService.addAction('MODIFIER'));
  }
  delete(id: number) {
    return this.http.delete(`${this.url}/${id}`, ConfigService.addAction('SUPPRIMER'));
  }
  state(id: number) {
    return this.http.get(`${this.url}/${id}/status`, ConfigService.addAction('CHANGER_STATUT'));
  }
  setStatus(id:any,status:any){
      return this.http.get<any>(`${this.url}${id}/state/${status}`,
       ConfigService.addAction('CHANGER_STATUT'));
    }
  search(resource:any){
    return this.http.post<any>(`${this.url}-search`,resource,
     ConfigService.addAction('CHANGER_STATUT'));
  }
}
