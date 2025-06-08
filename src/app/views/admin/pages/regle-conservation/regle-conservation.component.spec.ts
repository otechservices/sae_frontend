import { ComponentFixture, TestBed } from '@angular/core/testing';

import { RegleConservationComponent } from './regle-conservation.component';

describe('RegleConservationComponent', () => {
  let component: RegleConservationComponent;
  let fixture: ComponentFixture<RegleConservationComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [RegleConservationComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(RegleConservationComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
