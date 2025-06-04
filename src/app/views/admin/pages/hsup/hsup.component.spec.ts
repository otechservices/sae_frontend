import { ComponentFixture, TestBed } from '@angular/core/testing';

import { HsupComponent } from './hsup.component';

describe('HsupComponent', () => {
  let component: HsupComponent;
  let fixture: ComponentFixture<HsupComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [HsupComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(HsupComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
