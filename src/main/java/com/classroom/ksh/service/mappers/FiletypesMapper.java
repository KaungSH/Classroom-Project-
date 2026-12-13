//package com.classroom.ksh.service.mappers;
//
//import java.util.List;
//
//import org.springframework.stereotype.Component;
//
//import com.classroom.ksh.entity.Filetypes;
//import com.classroom.ksh.model.FiletypesModel;
//
//@Component
//public class FiletypesMapper {
//	
//	public Filetypes toEntity(FiletypesModel model) {
//		if(model == null) {
//			return null;
//		}
//		return new Filetypes(model.getFiletypeId(), model.getName(), model.getDescription(), model.getIsActive(), model.getIsDeleted());
//	}
//	
//	public FiletypesModel toModel(Filetypes entity) {
//		if(entity == null) {
//			return null; 
//		}
//		return new FiletypesModel(entity.getFiletypeId(), entity.getName(), entity.getDescription(), entity.getIsActive(), entity.getIsDeleted());
//	}
//	
//	public List<Filetypes> toEntityList(List<FiletypesModel> models) {
//		return models.stream().map(this::toEntity).toList();
//	}
//	
//	public List<FiletypesModel> toModelList(List<Filetypes> entities) {
//		return entities.stream().map(this::toModel).toList();
//	}
//
//}
