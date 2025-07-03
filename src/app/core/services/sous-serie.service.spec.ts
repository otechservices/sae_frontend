import { TestBed } from '@angular/core/testing';

import { SousSerieService } from './sous-serie.service';

describe('SousSerieService', () => {
  let service: SousSerieService;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    service = TestBed.inject(SousSerieService);
  });

  it('should be created', () => {
    expect(service).toBeTruthy();
  });
});
