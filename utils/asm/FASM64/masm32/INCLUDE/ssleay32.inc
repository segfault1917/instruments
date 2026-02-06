; --------------------------------------------------------------------------------------------------
;                          ssleay32.inc Copyright The MASM32 SDK 1998-2010
; --------------------------------------------------------------------------------------------------

IFNDEF SSLEAY32_INC
SSLEAY32_INC equ <1>

BIO_f_ssl PROTO C :VARARG
BIO_new_buffer_ssl_connect PROTO C :VARARG
BIO_new_ssl PROTO C :VARARG
BIO_new_ssl_connect PROTO C :VARARG
BIO_ssl_copy_session_id PROTO C :VARARG
BIO_ssl_shutdown PROTO C :VARARG
DTLSv1_client_method PROTO C :VARARG
DTLSv1_method PROTO C :VARARG
DTLSv1_server_method PROTO C :VARARG
ERR_load_SSL_strings PROTO C :VARARG
SSL_CIPHER_description PROTO C :VARARG
SSL_CIPHER_get_bits PROTO C :VARARG
SSL_CIPHER_get_name PROTO C :VARARG
SSL_CIPHER_get_version PROTO C :VARARG
SSL_COMP_add_compression_method PROTO C :VARARG
SSL_COMP_get_compression_methods PROTO C :VARARG
SSL_COMP_get_name PROTO C :VARARG

SSL_CTX_add_client_CA PROTO C :VARARG
IFNDEF __UNICODE__
  SSL_CTX_add_client_C equ <SSL_CTX_add_client_CA>
ENDIF

SSL_CTX_add_session PROTO C :VARARG
SSL_CTX_callback_ctrl PROTO C :VARARG
SSL_CTX_check_private_key PROTO C :VARARG
SSL_CTX_ctrl PROTO C :VARARG
SSL_CTX_flush_sessions PROTO C :VARARG
SSL_CTX_free PROTO C :VARARG
SSL_CTX_get_cert_store PROTO C :VARARG
SSL_CTX_get_client_CA_list PROTO C :VARARG
SSL_CTX_get_ex_data PROTO C :VARARG
SSL_CTX_get_ex_new_index PROTO C :VARARG
SSL_CTX_get_quiet_shutdown PROTO C :VARARG
SSL_CTX_get_timeout PROTO C :VARARG
SSL_CTX_get_verify_callback PROTO C :VARARG
SSL_CTX_get_verify_depth PROTO C :VARARG
SSL_CTX_get_verify_mode PROTO C :VARARG
SSL_CTX_load_verify_locations PROTO C :VARARG
SSL_CTX_new PROTO C :VARARG
SSL_CTX_remove_session PROTO C :VARARG
SSL_CTX_sessions PROTO C :VARARG
SSL_CTX_set_cert_store PROTO C :VARARG
SSL_CTX_set_cert_verify_callback PROTO C :VARARG
SSL_CTX_set_cipher_list PROTO C :VARARG
SSL_CTX_set_client_CA_list PROTO C :VARARG
SSL_CTX_set_default_passwd_cb PROTO C :VARARG
SSL_CTX_set_default_passwd_cb_userdata PROTO C :VARARG
SSL_CTX_set_default_verify_paths PROTO C :VARARG
SSL_CTX_set_ex_data PROTO C :VARARG
SSL_CTX_set_generate_session_id PROTO C :VARARG
SSL_CTX_set_msg_callback PROTO C :VARARG
SSL_CTX_set_purpose PROTO C :VARARG
SSL_CTX_set_quiet_shutdown PROTO C :VARARG
SSL_CTX_set_session_id_context PROTO C :VARARG
SSL_CTX_set_ssl_version PROTO C :VARARG
SSL_CTX_set_timeout PROTO C :VARARG
SSL_CTX_set_tmp_dh_callback PROTO C :VARARG
SSL_CTX_set_tmp_ecdh_callback PROTO C :VARARG
SSL_CTX_set_tmp_rsa_callback PROTO C :VARARG
SSL_CTX_set_trust PROTO C :VARARG
SSL_CTX_set_verify PROTO C :VARARG
SSL_CTX_set_verify_depth PROTO C :VARARG
SSL_CTX_use_PrivateKey PROTO C :VARARG
SSL_CTX_use_PrivateKey_ASN1 PROTO C :VARARG
SSL_CTX_use_PrivateKey_file PROTO C :VARARG
SSL_CTX_use_RSAPrivateKey PROTO C :VARARG
SSL_CTX_use_RSAPrivateKey_ASN1 PROTO C :VARARG
SSL_CTX_use_RSAPrivateKey_file PROTO C :VARARG
SSL_CTX_use_certificate PROTO C :VARARG
SSL_CTX_use_certificate_ASN1 PROTO C :VARARG
SSL_CTX_use_certificate_chain_file PROTO C :VARARG
SSL_CTX_use_certificate_file PROTO C :VARARG
SSL_SESSION_cmp PROTO C :VARARG
SSL_SESSION_free PROTO C :VARARG
SSL_SESSION_get_ex_data PROTO C :VARARG
SSL_SESSION_get_ex_new_index PROTO C :VARARG
SSL_SESSION_get_id PROTO C :VARARG
SSL_SESSION_get_time PROTO C :VARARG
SSL_SESSION_get_timeout PROTO C :VARARG
SSL_SESSION_hash PROTO C :VARARG
SSL_SESSION_new PROTO C :VARARG
SSL_SESSION_print PROTO C :VARARG
SSL_SESSION_print_fp PROTO C :VARARG
SSL_SESSION_set_ex_data PROTO C :VARARG
SSL_SESSION_set_time PROTO C :VARARG
SSL_SESSION_set_timeout PROTO C :VARARG
SSL_accept PROTO C :VARARG

SSL_add_client_CA PROTO C :VARARG
IFNDEF __UNICODE__
  SSL_add_client_C equ <SSL_add_client_CA>
ENDIF

SSL_add_dir_cert_subjects_to_stack PROTO C :VARARG
SSL_add_file_cert_subjects_to_stack PROTO C :VARARG
SSL_alert_desc_string PROTO C :VARARG
SSL_alert_desc_string_long PROTO C :VARARG
SSL_alert_type_string PROTO C :VARARG
SSL_alert_type_string_long PROTO C :VARARG
SSL_callback_ctrl PROTO C :VARARG
SSL_check_private_key PROTO C :VARARG
SSL_clear PROTO C :VARARG
SSL_connect PROTO C :VARARG
SSL_copy_session_id PROTO C :VARARG
SSL_ctrl PROTO C :VARARG
SSL_do_handshake PROTO C :VARARG
SSL_dup PROTO C :VARARG
SSL_dup_CA_list PROTO C :VARARG
SSL_free PROTO C :VARARG
SSL_get1_session PROTO C :VARARG
SSL_get_SSL_CTX PROTO C :VARARG
SSL_get_certificate PROTO C :VARARG
SSL_get_cipher_list PROTO C :VARARG
SSL_get_ciphers PROTO C :VARARG
SSL_get_client_CA_list PROTO C :VARARG
SSL_get_current_cipher PROTO C :VARARG
SSL_get_current_compression PROTO C :VARARG
SSL_get_current_expansion PROTO C :VARARG
SSL_get_default_timeout PROTO C :VARARG
SSL_get_error PROTO C :VARARG
SSL_get_ex_data PROTO C :VARARG
SSL_get_ex_data_X509_STORE_CTX_idx PROTO C :VARARG
SSL_get_ex_new_index PROTO C :VARARG
SSL_get_fd PROTO C :VARARG
SSL_get_finished PROTO C :VARARG
SSL_get_info_callback PROTO C :VARARG
SSL_get_peer_cert_chain PROTO C :VARARG
SSL_get_peer_certificate PROTO C :VARARG
SSL_get_peer_finished PROTO C :VARARG
SSL_get_privatekey PROTO C :VARARG
SSL_get_quiet_shutdown PROTO C :VARARG
SSL_get_rbio PROTO C :VARARG
SSL_get_read_ahead PROTO C :VARARG
SSL_get_rfd PROTO C :VARARG
SSL_get_session PROTO C :VARARG
SSL_get_shared_ciphers PROTO C :VARARG
SSL_get_shutdown PROTO C :VARARG
SSL_get_ssl_method PROTO C :VARARG
SSL_get_verify_callback PROTO C :VARARG
SSL_get_verify_depth PROTO C :VARARG
SSL_get_verify_mode PROTO C :VARARG
SSL_get_verify_result PROTO C :VARARG
SSL_get_version PROTO C :VARARG
SSL_get_wbio PROTO C :VARARG
SSL_get_wfd PROTO C :VARARG
SSL_has_matching_session_id PROTO C :VARARG
SSL_library_init PROTO C :VARARG
SSL_load_client_CA_file PROTO C :VARARG
SSL_load_error_strings PROTO C :VARARG
SSL_new PROTO C :VARARG
SSL_peek PROTO C :VARARG
SSL_pending PROTO C :VARARG
SSL_read PROTO C :VARARG
SSL_renegotiate PROTO C :VARARG
SSL_renegotiate_pending PROTO C :VARARG
SSL_rstate_string PROTO C :VARARG
SSL_rstate_string_long PROTO C :VARARG
SSL_set_accept_state PROTO C :VARARG
SSL_set_bio PROTO C :VARARG
SSL_set_cipher_list PROTO C :VARARG
SSL_set_client_CA_list PROTO C :VARARG
SSL_set_connect_state PROTO C :VARARG
SSL_set_ex_data PROTO C :VARARG
SSL_set_fd PROTO C :VARARG
SSL_set_generate_session_id PROTO C :VARARG
SSL_set_info_callback PROTO C :VARARG
SSL_set_msg_callback PROTO C :VARARG
SSL_set_purpose PROTO C :VARARG
SSL_set_quiet_shutdown PROTO C :VARARG
SSL_set_read_ahead PROTO C :VARARG
SSL_set_rfd PROTO C :VARARG
SSL_set_session PROTO C :VARARG
SSL_set_session_id_context PROTO C :VARARG
SSL_set_shutdown PROTO C :VARARG
SSL_set_ssl_method PROTO C :VARARG
SSL_set_tmp_dh_callback PROTO C :VARARG
SSL_set_tmp_ecdh_callback PROTO C :VARARG
SSL_set_tmp_rsa_callback PROTO C :VARARG
SSL_set_trust PROTO C :VARARG
SSL_set_verify PROTO C :VARARG
SSL_set_verify_depth PROTO C :VARARG
SSL_set_verify_result PROTO C :VARARG
SSL_set_wfd PROTO C :VARARG
SSL_shutdown PROTO C :VARARG
SSL_state PROTO C :VARARG
SSL_state_string PROTO C :VARARG
SSL_state_string_long PROTO C :VARARG
SSL_use_PrivateKey PROTO C :VARARG
SSL_use_PrivateKey_ASN1 PROTO C :VARARG
SSL_use_PrivateKey_file PROTO C :VARARG
SSL_use_RSAPrivateKey PROTO C :VARARG
SSL_use_RSAPrivateKey_ASN1 PROTO C :VARARG
SSL_use_RSAPrivateKey_file PROTO C :VARARG
SSL_use_certificate PROTO C :VARARG
SSL_use_certificate_ASN1 PROTO C :VARARG
SSL_use_certificate_file PROTO C :VARARG
SSL_version PROTO C :VARARG
SSL_want PROTO C :VARARG
SSL_write PROTO C :VARARG
SSLv23_client_method PROTO C :VARARG
SSLv23_method PROTO C :VARARG
SSLv23_server_method PROTO C :VARARG
SSLv2_client_method PROTO C :VARARG
SSLv2_method PROTO C :VARARG
SSLv2_server_method PROTO C :VARARG
SSLv3_client_method PROTO C :VARARG
SSLv3_method PROTO C :VARARG
SSLv3_server_method PROTO C :VARARG
TLSv1_client_method PROTO C :VARARG
TLSv1_method PROTO C :VARARG
TLSv1_server_method PROTO C :VARARG
d2i_SSL_SESSION PROTO C :VARARG
i2d_SSL_SESSION PROTO C :VARARG
ssl2_ciphers PROTO C :VARARG
GetEnvironmentStringsA PROTO 
__imp__GetEnvironmentStrings equ <__imp__GetEnvironmentStringsA>
GetEnvironmentStrings equ <GetEnvironmentStringsA>

  ; ssl3_ciphers arg type unknown

ELSE
  echo -------------------------------------------
  echo WARNING duplicate include file ssleay32.inc
  echo -------------------------------------------
ENDIF
