import { ComponentFixture, TestBed } from '@angular/core/testing';

import { SousSerieComponent } from './sous-serie.component';

describe('SousSerieComponent', () => {
  let component: SousSerieComponent;
  let fixture: ComponentFixture<SousSerieComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [SousSerieComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(SousSerieComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
