//package com.classroom.ksh.entity;
//
//import java.util.UUID;
//
//import javax.persistence.Column;
//import javax.persistence.Entity;
//import javax.persistence.Id;
//import javax.persistence.PrePersist;
//import javax.persistence.Table;
//
//import lombok.AllArgsConstructor;
//import lombok.Getter;
//import lombok.NoArgsConstructor;
//import lombok.Setter;
//import lombok.ToString;
//
//@Entity
//@Table(name = "filetypes")
//@Getter @Setter @ToString
//@AllArgsConstructor @NoArgsConstructor
//public class Filetypes {
//	
//	@Id
//	@Column(name = "filetype_id", length = 50)
//	private String filetypeId;
//
//	@PrePersist
//	public void generateId() {
//	    if (this.filetypeId == null) {
//	        this.filetypeId = UUID.randomUUID().toString();
//	    }
//	}
//	
//	@Column(name = "name", nullable = false, length = 45)
//	private String name;
//	
//	@Column(name = "description", columnDefinition = "TEXT")
//	private String description;
//	
//	@Column(name = "is_active", insertable = false)
//	private Boolean isActive;
//	
//	@Column(name = "is_deleted", insertable = false)
//	private Boolean isDeleted;
//	
//}