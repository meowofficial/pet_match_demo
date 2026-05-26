class UnexpectedStateError extends StateError {
  UnexpectedStateError([super.message = 'Unexpected states']);
}

Never throwStateError([String message = 'Unexpected states']) =>
    throw UnexpectedStateError(message);
