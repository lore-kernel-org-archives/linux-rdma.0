Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.19.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454684;
	b=LokAyiWGDfrm9VwdxChW+iNQ/CrrnIYzXoPyf12xpIi6EkzbqKWobm4+S4jX4teDznpb
	 VjR/GCduI7oBkpsQ+z3Op6YiSaLPMPcS7P/sJJ5gBiGyHf1J1yCqAslxYosNebKj1OSsI
	 1PTHVEWnF5Pc+BDx5+V4jKPWkHA8FOERq6MfQ/jLjNU7l54LEMH1WCp87a8jQWsDJ9tGw
	 qaDgLWo0ebuUfzshCxW3uurRh1mSkCgSjqWkclR8s44wNxP3rR/fETjg/xF9gkPEnTrB7
	 vty5XNKxG3zP/hC2cPcc/XlM+k7Pi76yG4wCI/bZYP+v7VXudbGqx0lrM5qXI4UFUZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454684;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=hxViWm37k27mQo34BzfcdCoVfpITg7YPr8u21S9wmxs=;
	b=HDYHlDYbp1b7xp3V1P/X4BPIhHJ4NEuUXsa5paJP5R8YbCsMrtOCZ+v3+WPWJK5zYYXN
	 OQge7DrdKLBbai4Lf+wSnU+SvRILFcroIV5ETZBMM2nXJ5Dlt60coQJPZ7mxW5yJ4ohPF
	 5A4X9V2OivTwTxGVAW0O1CuxIr5gyT5K0RMirPCBk4wpAizj5tls5D/AxSwlG1Qvek1ot
	 eivix/Pv+OdN0N/Xw23/leNYRFCmGOn5qvjXWbd0ZeCeJP7d0jd4ajrPN2/8FDOyXg+xF
	 F5Jtv9gk3SxIp5V94dUf7kcWmHWgNy4rzWUr5YlFW2nSlseVVIoHdSXY5wfAHVz8Fig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smail.nju.edu.cn;
	spf=pass smtp.mailfrom=smail.nju.edu.cn;
	dkim=pass header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=Cz2QODjF;
	arc=none smtp.remote-ip=54.207.19.206
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE283606A31F;
	Mon, 28 Dec 2026 10:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE283606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=Cz2QODjF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
	s=iohv2404; t=1798454658;
	bh=hxViWm37k27mQo34BzfcdCoVfpITg7YPr8u21S9wmxs=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=Cz2QODjFiHqcwdvGlGV7QyEqkfWk14jqqC6TrvN9F9X4KmLY4KiECoVenRfMcI2RN
	 PtMv2Ucq7h0X6rU22fwFctGZw/OaDLbpdFvALwN2K/ScjKktKcStdlqy7Kz/GWtTpy
	 euyuq9SlKq3KIDYRTi9i5zxodfNL+DD9MVNEKZHA=
X-QQ-mid: zesmtpsz3t1798454654t8d056f3c
X-QQ-Originating-IP: VgMLC14E5TvyfcjHzoZ+MCuBCKqxlG5kp71HVQ1Fyl8=
Received: from hepeiyang-vm.wu.lxd ( [114.212.83.113])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 28 Dec 2026 18:44:12 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1875459491119968301
EX-QQ-RecipientCnt: 6
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Peiyang He <peiyang_he@smail.nju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH rdma-rc] RDMA/ucma: Check cm_id->device under ctx->mutex
Date: Mon, 28 Dec 2026 18:43:23 +0800
Message-ID: <66768E0329B0F79D+20261228104323.993634-1-peiyang_he@smail.nju.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: NY7N4KDmsCacA7LBSssn9Y/YKmwtbfLSTHmKZdk2WGcKBUcEAm6mmI8z
	rNVdz2fwqzOhK+Y0XL+VHOG8/CkrH3JSPHWxJMWSyEr/i5sYx3daFGXcEZ6XiVqxm0RbUJS
	PRnrIMJdI9GCMPqbs1Oy+xVsKvNPhHCGjjWnSgaWCOkNhaClzgXnHH4vUWMXa4sJZnN1Cad
	G5GEwWiKt1T112oBL2+YayjJFjxkWSApYIe7d0NwYyNwMBx4aTzeWv94Qy/ERdrGEx3/OoI
	VU+l3FBDHCe4vNFLQ7zM02jXQFK71rPryRVjTuaJrIacoCQTbrPRuqABGt6xKa/VuzmX5YV
	bSJ+H9Rpp8YiL5+B8iETLUceJZbDLi7ESny6xBYgG/452xMCOmcTrlmPtbVayHLnpFP55uR
	k4An97LsQ4Ta5ZOPAJglvZ2Cxw8bkFGOK++Lft80sVxV7zts1YJLTICzjZdFwmio0Mrlmb8
	kn5ED6jdeULXAaH0Eqr7cFOfQFFJAl3aXgl9EtNxbUaOPVRnnHTLeluUBBNFxTcU0Edzo4X
	UcMnKFvJYvxTuyq/4L6LWSsgtdUOTazTYkUaAw5UDotlbHOy2X1oCG4k5vsM1ErX09/8Hep
	N+bhGMVqjIkajj6HJSeflGUCeqZq97PajcEq1Dmuy++kgkP4G1IlcWvPu5IGw+eziwwPOZt
	QQbGJXSn2/V1ycNbocPnH/DJpZBvadR/tLE0exXaInw3cdiLjb2E8OcE9B/AVGt/EI71UQk
	chiVGUfLNkIWQ2ztug5vRqewc3+mXYPDsWNf5XiwHJRlZoUleRwh1tc2RIZlXpHqjg0sY79
	eZCvpUFsSmu2fdtkZ1JSHfOvCINS6yNFX5LtNyiKeN450ckuE27j0d5Sq60KxjhL+1fmyp+
	pd6bEaHpG6/ljY7KlsW5HP947T+4NdMJpX4G2/XHfr5fBWwtBAv1qdO4JR53BYt3VfcuPgV
	5/f0W1B+x852Vv0/Bp3YSNfj8cSq2VK0uCTcGVagLSBNQIp6x2SrcV1ctwGKgAqD+reK8Sc
	C2QSaOW7AdS05uqXXqJ5LNv7UkEByJyJLgaBpuWp3zdI4BRBmE
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

rdma_bind_addr_dst() attaches the RDMA device via
cma_acquire_dev_by_src_ip() before reserving the source port in
cma_get_port(). If port reservation fails with -EADDRINUSE or -EACCES,
the error path calls cma_release_dev() and resets id->device back to
NULL.

Both ucma_get_ctx_dev() and ucma_set_ib_path() check ctx->cm_id->device
*without* holding ctx->mutex. A concurrent RDMA_USER_CM_CMD_BIND_IP or
RDMA_USER_CM_CMD_RESOLVE_IP on the same cm_id can therefore expose a
transient non-NULL device pointer to RDMA_USER_CM_CMD_INIT_QP_ATTR or
RDMA_USER_CM_CMD_SET_OPTION with RDMA_OPTION_IB_PATH. Once the bind
rolls back id->device to NULL, rdma_init_qp_attr() or ucma_set_ib_path()
dereferences NULL->port_data and crashes (found when fuzzing siw with
our Syzkaller-based research tool, then reproduced with a separate PoC):

  [  106.079289][ T8261] Oops: general protection fault, probably for non-canonical address 0xdffffc00000000f5: 0000 [#1] SMP KASAN NOPTI
  [  106.083343][ T8261] KASAN: null-ptr-deref in range [0x00000000000007a8-0x00000000000007af]
  [  106.083970][ T8261] CPU: 1 UID: 0 PID: 8261 Comm: cma-bind-addr-d Not tainted 7.4.0-rc2-00245-g3e89eb91d933 #3 PREEMPT(full)
  [  106.083970][ T8261] RIP: 0010:rdma_init_qp_attr+0x8c/0xa90
  [  106.122981][ T8261] Call Trace:
  [  106.122981][ T8261]  <TASK>
  [  106.122981][ T8261]  ucma_init_qp_attr+0x21c/0x3c0
  [  106.125293][ T8261]  ucma_write+0x1fb/0x330
  [  106.134060][ T8261]  vfs_write+0x2af/0x1040
  [  106.134060][ T8261]  ksys_write+0x1fd/0x250
  [  106.134060][ T8261]  do_syscall_64+0x119/0x760
  [  106.134060][ T8261]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  [  106.134060][ T8261]  </TASK>

The rdma_cm layer requires single-threaded access per cm_id, and ucma
is designed to enforce this by serializing all context operations and
cm_id reads with ctx->mutex, matching how ucma_notify() and
ucma_query_route() already validate ctx->cm_id->device.

Convert ucma_get_ctx_dev() into ucma_get_ctx_dev_lock() so ctx->mutex
is held across the device check and subsequent cm_id accesses in
all callers, and move ib_copy_qp_attr_to_user() into that same
critical section in ucma_init_qp_attr(). In ucma_set_ib_path(),
acquire ctx->mutex before checking ctx->cm_id->device and keep it held
through rdma_cap_opa_ah() and rdma_set_ib_path().

Fixes: 7c11910783a1 ("RDMA/ucma: Put a lock around every call to the rdma_cm layer")
Cc: stable@vger.kernel.org
Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>
---
 drivers/infiniband/core/ucma.c | 51 +++++++++++++++-------------------
 1 file changed, 23 insertions(+), 28 deletions(-)

diff --git a/drivers/infiniband/core/ucma.c b/drivers/infiniband/core/ucma.c
index c5ce094f91c4..266e4ea249ea 100644
--- a/drivers/infiniband/core/ucma.c
+++ b/drivers/infiniband/core/ucma.c
@@ -158,16 +158,19 @@ static void ucma_put_ctx(struct ucma_context *ctx)
 }
 
 /*
- * Same as ucm_get_ctx but requires that ->cm_id->device is valid, eg that the
- * CM_ID is bound.
+ * Same as ucma_get_ctx() but acquires ctx->mutex and requires that
+ * ->cm_id->device is valid, eg that the CM_ID is bound.
  */
-static struct ucma_context *ucma_get_ctx_dev(struct ucma_file *file, int id)
+static struct ucma_context *ucma_get_ctx_dev_lock(struct ucma_file *file,
+						  int id)
 {
 	struct ucma_context *ctx = ucma_get_ctx(file, id);
 
 	if (IS_ERR(ctx))
 		return ctx;
+	mutex_lock(&ctx->mutex);
 	if (!ctx->cm_id->device) {
+		mutex_unlock(&ctx->mutex);
 		ucma_put_ctx(ctx);
 		return ERR_PTR(-EINVAL);
 	}
@@ -766,11 +769,10 @@ static ssize_t ucma_resolve_route(struct ucma_file *file,
 	if (copy_from_user(&cmd, inbuf, sizeof(cmd)))
 		return -EFAULT;
 
-	ctx = ucma_get_ctx_dev(file, cmd.id);
+	ctx = ucma_get_ctx_dev_lock(file, cmd.id);
 	if (IS_ERR(ctx))
 		return PTR_ERR(ctx);
 
-	mutex_lock(&ctx->mutex);
 	ret = rdma_resolve_route(ctx->cm_id, cmd.timeout_ms);
 	mutex_unlock(&ctx->mutex);
 	ucma_put_ctx(ctx);
@@ -1134,7 +1136,7 @@ static ssize_t ucma_connect(struct ucma_file *file, const char __user *inbuf,
 	if (!cmd.conn_param.valid)
 		return -EINVAL;
 
-	ctx = ucma_get_ctx_dev(file, cmd.id);
+	ctx = ucma_get_ctx_dev_lock(file, cmd.id);
 	if (IS_ERR(ctx))
 		return PTR_ERR(ctx);
 
@@ -1144,7 +1146,6 @@ static ssize_t ucma_connect(struct ucma_file *file, const char __user *inbuf,
 		ece.attr_mod = cmd.ece.attr_mod;
 	}
 
-	mutex_lock(&ctx->mutex);
 	ret = rdma_connect_ece(ctx->cm_id, &conn_param, &ece);
 	mutex_unlock(&ctx->mutex);
 	ucma_put_ctx(ctx);
@@ -1192,7 +1193,7 @@ static ssize_t ucma_accept(struct ucma_file *file, const char __user *inbuf,
 	if (copy_from_user(&cmd, inbuf, in_size))
 		return -EFAULT;
 
-	ctx = ucma_get_ctx_dev(file, cmd.id);
+	ctx = ucma_get_ctx_dev_lock(file, cmd.id);
 	if (IS_ERR(ctx))
 		return PTR_ERR(ctx);
 
@@ -1203,7 +1204,6 @@ static ssize_t ucma_accept(struct ucma_file *file, const char __user *inbuf,
 
 	if (cmd.conn_param.valid) {
 		ucma_copy_conn_param(ctx->cm_id, &conn_param, &cmd.conn_param);
-		mutex_lock(&ctx->mutex);
 		rdma_lock_handler(ctx->cm_id);
 		ret = rdma_accept_ece(ctx->cm_id, &conn_param, &ece);
 		if (!ret) {
@@ -1211,14 +1211,12 @@ static ssize_t ucma_accept(struct ucma_file *file, const char __user *inbuf,
 			ctx->uid = cmd.uid;
 		}
 		rdma_unlock_handler(ctx->cm_id);
-		mutex_unlock(&ctx->mutex);
 	} else {
-		mutex_lock(&ctx->mutex);
 		rdma_lock_handler(ctx->cm_id);
 		ret = rdma_accept_ece(ctx->cm_id, NULL, &ece);
 		rdma_unlock_handler(ctx->cm_id);
-		mutex_unlock(&ctx->mutex);
 	}
+	mutex_unlock(&ctx->mutex);
 	ucma_put_ctx(ctx);
 	return ret;
 }
@@ -1244,11 +1242,10 @@ static ssize_t ucma_reject(struct ucma_file *file, const char __user *inbuf,
 		return -EINVAL;
 	}
 
-	ctx = ucma_get_ctx_dev(file, cmd.id);
+	ctx = ucma_get_ctx_dev_lock(file, cmd.id);
 	if (IS_ERR(ctx))
 		return PTR_ERR(ctx);
 
-	mutex_lock(&ctx->mutex);
 	ret = rdma_reject(ctx->cm_id, cmd.private_data, cmd.private_data_len,
 			  cmd.reason);
 	mutex_unlock(&ctx->mutex);
@@ -1266,11 +1263,10 @@ static ssize_t ucma_disconnect(struct ucma_file *file, const char __user *inbuf,
 	if (copy_from_user(&cmd, inbuf, sizeof(cmd)))
 		return -EFAULT;
 
-	ctx = ucma_get_ctx_dev(file, cmd.id);
+	ctx = ucma_get_ctx_dev_lock(file, cmd.id);
 	if (IS_ERR(ctx))
 		return PTR_ERR(ctx);
 
-	mutex_lock(&ctx->mutex);
 	ret = rdma_disconnect(ctx->cm_id);
 	mutex_unlock(&ctx->mutex);
 	ucma_put_ctx(ctx);
@@ -1296,20 +1292,20 @@ static ssize_t ucma_init_qp_attr(struct ucma_file *file,
 	if (cmd.qp_state > IB_QPS_ERR)
 		return -EINVAL;
 
-	ctx = ucma_get_ctx_dev(file, cmd.id);
+	ctx = ucma_get_ctx_dev_lock(file, cmd.id);
 	if (IS_ERR(ctx))
 		return PTR_ERR(ctx);
 
 	resp.qp_attr_mask = 0;
 	memset(&qp_attr, 0, sizeof qp_attr);
 	qp_attr.qp_state = cmd.qp_state;
-	mutex_lock(&ctx->mutex);
 	ret = rdma_init_qp_attr(ctx->cm_id, &qp_attr, &resp.qp_attr_mask);
+	if (!ret)
+		ib_copy_qp_attr_to_user(ctx->cm_id->device, &resp, &qp_attr);
 	mutex_unlock(&ctx->mutex);
 	if (ret)
 		goto out;
 
-	ib_copy_qp_attr_to_user(ctx->cm_id->device, &resp, &qp_attr);
 	if (copy_to_user(u64_to_user_ptr(cmd.response),
 			 &resp, sizeof(resp)))
 		ret = -EFAULT;
@@ -1379,8 +1375,11 @@ static int ucma_set_ib_path(struct ucma_context *ctx,
 	if (!optlen)
 		return -EINVAL;
 
-	if (!ctx->cm_id->device)
+	mutex_lock(&ctx->mutex);
+	if (!ctx->cm_id->device) {
+		mutex_unlock(&ctx->mutex);
 		return -EINVAL;
+	}
 
 	memset(&sa_path, 0, sizeof(sa_path));
 
@@ -1391,14 +1390,11 @@ static int ucma_set_ib_path(struct ucma_context *ctx,
 		struct sa_path_rec opa;
 
 		sa_convert_path_ib_to_opa(&opa, &sa_path);
-		mutex_lock(&ctx->mutex);
 		ret = rdma_set_ib_path(ctx->cm_id, &opa);
-		mutex_unlock(&ctx->mutex);
 	} else {
-		mutex_lock(&ctx->mutex);
 		ret = rdma_set_ib_path(ctx->cm_id, &sa_path);
-		mutex_unlock(&ctx->mutex);
 	}
+	mutex_unlock(&ctx->mutex);
 	if (ret)
 		return ret;
 
@@ -1528,14 +1524,14 @@ static ssize_t ucma_process_join(struct ucma_file *file,
 	else
 		return -EINVAL;
 
-	ctx = ucma_get_ctx_dev(file, cmd->id);
+	ctx = ucma_get_ctx_dev_lock(file, cmd->id);
 	if (IS_ERR(ctx))
 		return PTR_ERR(ctx);
 
 	mc = kzalloc_obj(*mc);
 	if (!mc) {
 		ret = -ENOMEM;
-		goto err_put_ctx;
+		goto err_unlock;
 	}
 
 	mc->ctx = ctx;
@@ -1543,7 +1539,6 @@ static ssize_t ucma_process_join(struct ucma_file *file,
 	mc->uid = cmd->uid;
 	memcpy(&mc->addr, addr, cmd->addr_size);
 
-	mutex_lock(&ctx->mutex);
 	list_for_each_entry(tmp, &ctx->mc_list, list)
 		if (!memcmp(&tmp->addr, addr, cmd->addr_size)) {
 			ret = -EADDRINUSE;
@@ -1584,8 +1579,8 @@ static ssize_t ucma_process_join(struct ucma_file *file,
 	xa_erase(&multicast_table, mc->id);
 err_free_mc:
 	kfree(mc);
+err_unlock:
 	mutex_unlock(&ctx->mutex);
-err_put_ctx:
 	ucma_put_ctx(ctx);
 	return ret;
 }

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.43.0

