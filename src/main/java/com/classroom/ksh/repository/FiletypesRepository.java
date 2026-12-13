//package com.classroom.ksh.repository;
//
//import java.util.List;
//
//import org.hibernate.Session;
//import org.hibernate.SessionFactory;
//import org.springframework.stereotype.Repository;
//
//import com.classroom.ksh.entity.Filetypes;
//import com.classroom.ksh.repository.interfaces.FiletypesRepositoryInterface;
//
//import lombok.RequiredArgsConstructor;
//
//@RequiredArgsConstructor
//@Repository
//public class FiletypesRepository implements FiletypesRepositoryInterface{
//
//	private final SessionFactory factory;
//	
//	public Session getSession() {
//		return factory.getCurrentSession();
//	}
//	
//	@Override
//	public String saveFiletype(Filetypes filetype) {
//		return (String) getSession().save(filetype);
//	}
//
//	@Override
//	public List<Filetypes> getAllFiletypes() {
//		return getSession().createQuery("from Filetypes where isDeleted = false", Filetypes.class).getResultList();
//	}
//
//	@Override
//	public List<Filetypes> getAllActiveFiletypes() {
//		return getSession().createQuery("from Filetypes where isDeleted = false and isActive = true", Filetypes.class).getResultList();
//	}
//
//	@Override
//	public List<Filetypes> getAllDeletedFiletypes() {
//		return getSession().createQuery("from Filetypes where isDeleted = true", Filetypes.class).getResultList();
//	}
//
//	@Override
//	public String updateFiletypes(Filetypes filetype) {
//		getSession().update(filetype);
//		return filetype.getFiletypeId();
//	}
//
//	@Override
//	public Filetypes getByFiletypeId(String filetypeId) {
//		return getSession().get(Filetypes.class, filetypeId);
//	}
//
//	@Override
//	public String deleteFiletype(Filetypes filetype) {
//		getSession().createQuery("update Filetypes set isDeleted = true where filetypeId = :id").setParameter("id", filetype.getFiletypeId()).executeUpdate();
//		return filetype.getFiletypeId();
//	}
//
//	@Override
//	public String changeActive(Filetypes filetype) {
//		boolean nextActive = !Boolean.TRUE.equals(filetype.getIsActive());
//		getSession().createQuery("update Filetypes set isActive = :active where filetypeId = :id").setParameter("active", nextActive).setParameter("id", filetype.getFiletypeId()).executeUpdate();
//		return filetype.getFiletypeId();
//	}
//
//	@Override
//	public String permDeleteFiletype(Filetypes filetype) {
//		getSession().remove(filetype);
//		return filetype.getFiletypeId();
//	}
//
//}