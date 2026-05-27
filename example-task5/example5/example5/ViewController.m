//
//  ViewController.m
//  example5
//
//  Created by Shvarsman on 16.05.25.
//

#import "ViewController.h"
#import <MapKit/MapKit.h>

@interface ViewController ()
{
    int isCity;
    MKPointAnnotation *annotationFrom;
    MKPointAnnotation *annotationTo;
}
@property (strong, nonatomic) IBOutlet MKMapView *map;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    UILongPressGestureRecognizer *longPressGesture =
        [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleLongPressGesture:)];
        [self.map addGestureRecognizer:longPressGesture];
    self.cityFrom.delegate = self;
    self.cityTo.delegate = self;
    // Do any additional setup after loading the view.
}

- (void)handleLongPressGesture:(UIGestureRecognizer *)sender {
    if (sender.state == UIGestureRecognizerStateEnded) {
        CGPoint point = [sender locationInView:self.map];
        CLGeocoder *geocoder = [[CLGeocoder alloc] init];
        CLLocationCoordinate2D coord = [self.map convertPoint:point toCoordinateFromView:self.map];
        CLLocation *location = [[CLLocation alloc] initWithLatitude:coord.latitude longitude:coord.longitude];

        [geocoder reverseGeocodeLocation:location completionHandler:^(NSArray *placemarks, NSError *error) {
            if (error) {
                NSLog(@"Geocode failed with error: %@", error);
                return;
            }

            for (CLPlacemark *placemark in placemarks) {
                [self setAnnotationToMap: self->isCity :placemark.locality:coord];
                break; // берем первый результат
            }
        }];
    }
}

- (void)setAnnotationToMap:(int)type :(NSString *)title :(CLLocationCoordinate2D)coordinate {
    if (type == 0) {
        [self.map removeAnnotation:annotationFrom];
        annotationFrom = [[MKPointAnnotation alloc] init];
        annotationFrom.title = title;
        annotationFrom.coordinate = coordinate;
        [self.map addAnnotation:annotationFrom];
        self.cityFrom.text = title;
    } else if (type == 1) {
        [self.map removeAnnotation:annotationTo];
        annotationTo = [[MKPointAnnotation alloc] init];
        annotationTo.title = title;
        annotationTo.coordinate = coordinate;
        [self.map addAnnotation:annotationTo];
        self.cityTo.text = title;
    }
}

- (void)textFieldDidBeginEditing:(UITextField *)textField {
    if (textField == self.cityFrom) {
        isCity = 0; // город отправления
    } else if (textField == self.cityTo) {
        isCity = 1; // город прибытия
    }
}

- (IBAction)showFlights:(id)sender {
}
@end
