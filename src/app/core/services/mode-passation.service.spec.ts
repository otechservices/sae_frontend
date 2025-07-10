import { TestBed } from '@angular/core/testing';

import { ModePassationService } from './mode-passation.service';

describe('ModePassationService', () => {
  let service: ModePassationService;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    service = TestBed.inject(ModePassationService);
  });

  it('should be created', () => {
    expect(service).toBeTruthy();
  });
});
