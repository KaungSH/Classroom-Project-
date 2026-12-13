package com.classroom.ksh.exceptions;

public class ResourceNotFoundException extends RuntimeException {

	private static final long serialVersionUID = 1L;

	public ResourceNotFoundException(String object) {
        super(object + " Not Found");
    }
}
