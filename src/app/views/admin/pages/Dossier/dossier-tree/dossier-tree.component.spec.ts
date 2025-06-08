import { ComponentFixture, TestBed } from '@angular/core/testing';

import { DossierTreeComponent } from './dossier-tree.component';

describe('DossierTreeComponent', () => {
  let component: DossierTreeComponent;
  let fixture: ComponentFixture<DossierTreeComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [DossierTreeComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(DossierTreeComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
