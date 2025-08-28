//package com.javaweb.entity;
//
//import lombok.*;
//
//import javax.persistence.*;
//
//@Entity
//@Setter
//@Getter
//@AllArgsConstructor
//@NoArgsConstructor
//@Builder
//@Table(name = "buildingimage")
//public class BuildingImage {
//    @Id
//    @GeneratedValue(strategy = GenerationType.IDENTITY)
//    private Long id;
//
//    @Column(name = "image_url", length = 300)
//    private String imageUrl;
//
//    @ManyToOne(fetch = FetchType.LAZY)
//    @JoinColumn(name = "building_id")
//    private BuildingEntity buildingEntity;
//}
