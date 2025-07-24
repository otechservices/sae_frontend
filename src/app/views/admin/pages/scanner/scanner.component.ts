import { Component } from '@angular/core';
declare var Dynamsoft: any;
@Component({
  selector: 'app-scanner',
  standalone: true,
  imports: [],
  templateUrl: './scanner.component.html',
  styleUrl: './scanner.component.css'
})
export class ScannerComponent {
 DWObject: any;

  ngOnInit(): void {
    Dynamsoft.DWT.ProductKey = 't01938AUAAB8RY5/7maLg/03KLZ8VC3B4vnejBXEGrOogh0iNYQgJnVTGwt2qBFTWMXvPCy+DqcNpNDZjOVs4Pcgl8drjoMJ7XTkxwSnjnULjnTzBiUdOojVObcr2EveFDfDAOwJyPIcD4BJIZ6mAj9pXrwwZgB4gHUB6Z+AecHoLF3xVBi8ko43pvYSeOTHBKeOdZYGMcfIEJx45XYFoS8vmbrulAuHy5WQAeoCcAvz/yJoCoRpAD5AGUPD/gpYfQlArIQ==;t01918AUAAFBv+PR1nVDuCZ06fvAkBJYotQosW7MBVgHf4vltkMcPzg+gCLGXK+AbXa+N3lDKsFpTCOe+SfvmFyS+Dw2cEzryunLyAKf0dwr6O2mAkx85gTk2fTrtKY7bBnAA3hGQ4zocAJVAmksFfMzee2XIANYAUQDR5kAacLqKdvMZdUDKv3cOdHPyAKf0d5YB6eOkAU5+5FwDYj2mZV3tkgJC5c3JANYAOQXo/5A1AUENsAZIAxgO74KVHzg0KxA=';

    Dynamsoft.DWT.Containers = [{
      ContainerId: 'dwtcontrolContainer', // 🔗 Correspond à l’id dans le HTML
      Width: 600,
      Height: 350
    }];

    Dynamsoft.DWT.ResourcesPath = 'assets/dwt/'; // <<< très important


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
  }

  scanAndCleanBlankPages(): void {
    if (!this.DWObject) return;

    this.DWObject.SelectSource(() => {
      this.DWObject.OpenSource();
      this.DWObject.AcquireImage({}, async () => {
        try {
          // Appliquer détection de page vide
          const threshold = 0.98;
          const result = await this.DWObject.RemoveBlankImages(threshold);
          console.log("Pages vides supprimées :", result);
        } catch (error) {
          console.error("Erreur suppression page vide :", error);
        }
      });
    });
  }
}
