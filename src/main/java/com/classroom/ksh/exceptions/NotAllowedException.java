package com.classroom.ksh.exceptions;

public class NotAllowedException extends RuntimeException {

	private static final long serialVersionUID = 1L;

	public NotAllowedException(String notallowedmessage) {
        super(notallowedmessage);
    }
}
