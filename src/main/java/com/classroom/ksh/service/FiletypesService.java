//package com.classroom.ksh.service;
//
//import java.util.ArrayList;
//import java.util.List;
//
//import org.springframework.stereotype.Service;
//
//import com.classroom.ksh.entity.Filetypes;
//import com.classroom.ksh.exceptions.ResourceNotFoundException;
//import com.classroom.ksh.model.FiletypesModel;
//import com.classroom.ksh.repository.interfaces.FiletypesRepositoryInterface;
//import com.classroom.ksh.service.interfaces.FiletypesServiceInterface;
//import com.classroom.ksh.service.mappers.FiletypesMapper;
//
//import lombok.RequiredArgsConstructor;
//
//@RequiredArgsConstructor
//@Service
//public class FiletypesService implements FiletypesServiceInterface {
//	
//	private final FiletypesRepositoryInterface fileRepo;
//	private final FiletypesMapper fileMapper;
//
//	@Override
//	public String saveFiletype(FiletypesModel filetype) {
//		return fileRepo.saveFiletype(fileMapper.toEntity(filetype));
//	}
//
//	@Override
//	public List<FiletypesModel> getAllAllFiletypes() {
//		List<FiletypesModel> models = new ArrayList<FiletypesModel>();
//		models.addAll(fileMapper.toModelList(fileRepo.getAllFiletypes()));
//		models.addAll(fileMapper.toModelList(fileRepo.getAllActiveFiletypes()));
//		models.addAll(fileMapper.toModelList(fileRepo.getAllDeletedFiletypes()));
//		return models;
//	}
//
//	@Override
//	public List<FiletypesModel> getAllFiletypes() {
//		return fileMapper.toModelList(fileRepo.getAllFiletypes());
//	}
//
//	@Override
//	public List<FiletypesModel> getAllActiveFiletypes() {
//		return fileMapper.toModelList(fileRepo.getAllActiveFiletypes());
//	}
//
//	@Override
//	public List<FiletypesModel> getAllDeletedFiletypes() {
//		return fileMapper.toModelList(fileRepo.getAllDeletedFiletypes());
//	}
//
//	@Override
//	public String updateFiletype(FiletypesModel filetype) {
//		return fileRepo.updateFiletypes(fileMapper.toEntity(filetype));
//	}
//
//	@Override
//	public FiletypesModel getByFiletypeId(String filetypeId) {
//		Filetypes entity = fileRepo.getByFiletypeId(filetypeId);
//		if (entity == null) {
//			 throw new ResourceNotFoundException("Classroom");
//		}
//		return fileMapper.toModel(entity);
//	}
//
//	@Override
//	public String deleteFiletype(FiletypesModel filetype) {
//		return fileRepo.deleteFiletype(fileMapper.toEntity(filetype));
//	}
//
//	@Override
//	public String changeActive(FiletypesModel filetype) {
//		return fileRepo.changeActive(fileMapper.toEntity(filetype));
//	}
//
//	@Override
//	public String permDeleteFiletype(FiletypesModel filetype) {
//		return fileRepo.permDeleteFiletype(fileMapper.toEntity(filetype));
//	}
//
//}
