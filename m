Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533373;
	b=OTFh1xKRuiIS+fJv9FagKf+tTmCdffzUG9aYqAgEwA4gF+/eOLxBR4YiY7QF2ky+iZzl
	 PnBWe04UcBf80kGB3cebKFK1+m6k5og/bgK88Y2RblcNVhC9CGFwzH2SsXKp0aYvFMLVl
	 NUdM25B+8eboDW4f7HuZwE4TB1m7gx6rU+ObeSRs4vEulta95KTxJI/ESqhojOBfzBrX8
	 7EHwzK81szQLU3C5DvboEye4UWJwr5X0VZsP60+GaZ9HU1ijfLHDhDz8PdD0Yqdg01kfT
	 k0bqgamQslMSJmGn3O9VQAxvC98AnBy+U7fo+TKnuj6Id8N5Kl8GDmvFZY75SKJfUOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533373;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0RAUjvyqFD3TtHbOjqIxLV3ArhHQ3G4iqNmRRjgCZLw=;
	b=rxSKKlRSiSPpLTOVJn6jR5TNvHKXdyLlWnt5Zuk5XT++sSHxd79epw9sEti1N4AZXwY+
	 fUv86aP/57tiX5JRQ3xJC7gqTwImWlmqUbDS/Y3vetqDQnKOzizxnKT8ixLCrKn0vt6xM
	 pBc7pGDz0w5qDe1sZHAZDwpEoz1fFvdyKE1Ht6rIKVqmE4GawC6ydf0SjQor6ADolDMEx
	 X2KjbUJl1teqsUDWDk308Wc0zB7jIKTCiXpNKJalGnFVqHUCp88lDH9XdGFcWtQlZZ/1V
	 nxMIq7Xc4Th/jM81d3O4AqHj20AmmmnoafvN7A7ReTqfujSidGuEBhWjZoNet5Fg9Gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLpoask5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82ED4606B797;
	Thu, 17 Dec 2026 18:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLpoask5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797533373;
	b=rs+xxq8f/exsGXCbKV1+Ibfmbm+SiGEz/gxUNsciBx8fXcwvcv2YN4tQydUp2+UNuyUq
	 7hiOfD161nUu9rQBSz2PobH2iEtBdE9M8ABEPs+HiXDdWVz2Hz4KnLaBTYa8cxLsmY58x
	 R3w2gGGVWhpVFYBusARxGZeK83hgFktne0Rhn+biki8jQ8zG69BE+iAiOVhm0brk+DvPZ
	 uuvbRJmMlmRnv+MT8P13eOuIFG1wa4pIouL76LQOKIlbj4jiWkD7i5Izf15rzt5VeS3PW
	 Ju2cpCAPYcxfU+9COv10hlT1ZOgYIaqnKVUZZHul+D9LgaZvtEKcrU0AwMZ649vxGPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533373;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0RAUjvyqFD3TtHbOjqIxLV3ArhHQ3G4iqNmRRjgCZLw=;
	b=bxJ6pIE1F2aBM+JPAGp6BcX+NzNysWD6mv0nBhgvrz51yt4sswHThrMSbWi++P0vUBLY
	 76GmzIjv0SbtR2ukhRwH4R3WUo8Ezvo9N2JW8WU7EQDPm1CbOWojnNftGkCxlr5Ah1s0f
	 2uNbgUqAN8opBW+OR5abZJW7d2byxXr6WwqALXK+BjDE/QEoRIBn/s3pM4A3NNLRSTWLS
	 2NT+JMeBpp0pjOem75PYc6ma9aHSzS70+x0Ptg4fefJtvRxi/QsxYcs9hi1Mm9jeS5Kg7
	 O12Ra8GGWBO3kCcDhMzJA9oVQ4Cz07/1i5sw1uHUy/QKsf3jAnaRayv4cSYZfwZTcMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B06D1F00AFB;
	Thu, 17 Dec 2026 18:49:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533373;
	bh=0RAUjvyqFD3TtHbOjqIxLV3ArhHQ3G4iqNmRRjgCZLw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aLpoask5AR1ZA2uTwZZQ1xfGlrV/V+EwQBmEk4Tvjy+px5h86Hh0QmXDXtud/zUTH
	 GnOowMJI7kqIvFUZVmyipYFWBrmkjKdhYDpT/OkLhDNGDM/R3LGNJdfugckVVYUlw6
	 RSqRRuRbDjTAc/qX8mm6k5gnfsHzHc3sR4kbxCf6OodVhVUZKsQD++sZwY35u3zwpR
	 rXbmwSyjKAgzPsreP4/iOTGc/wHCiVHOFSxmy1aIa4R6qDfgO9/2IY9eb9hd93G786
	 e3UxyUFWbTNEX/xnS2qn6n5UN5gVWtB9HuwLKrtgmTejQy1Jc2WJ9tmgi3+MVTJu9n
	 9JKnBr/k31AKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1BD9F41224;
	Thu, 17 Dec 2026 18:49:21 +0000 (UTC)
From: Eric Davis via B4 Relay <devnull+eric.davis.broadcom.com@kernel.org>
Date: Thu, 17 Dec 2026 10:49:05 -0800
Subject: [PATCH rdma-next v4 07/14] RDMA/core: query the semantics a queue
 pair type guarantees
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-uet-ib-core-v4-7-e4e3e9075b44@broadcom.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
In-Reply-To: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Michael Margolin <mrgolin@amazon.com>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Eric Davis <eric.davis@broadcom.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797533358; l=13863;
 i=eric.davis@broadcom.com; s=20261014; h=from:subject:message-id;
 bh=oDUKDC0bI2XWK9OvaVHuKIbeJlVmoPvuSAoaHGseEFM=;
 b=dnAhlXYhsJoI19QQYSNis2FZxwruhUKya/8JE1UM9NlYtzCbKU7Pur1cohy9yVaw9yOZg3H0l
 55UJSY8KdDZB1T6+DLqJBQH93XGnpj8v0Eo6lX9QM7rdq5d7+jyaJpL
X-Developer-Key: i=eric.davis@broadcom.com; a=ed25519;
 pk=uy3oCTOYBipIPjryXGMynBmtPvbO6qN2FOrduzpiI4A=
X-Endpoint-Received: by B4 Relay for eric.davis@broadcom.com/20261014 with
 auth_id=1186
X-Original-From: Eric Davis <eric.davis@broadcom.com>
Reply-To: eric.davis@broadcom.com
Content-Transfer-Encoding: 7bit

From: Eric Davis <eric.davis@broadcom.com>

An unconnected transport orders far less than a connected one, and how
much varies by device. Add a device method that reports, for a queue pair
type, which operations it orders against which and up to what size the
data stays in that order, whether its completions keep the order of
posting, the largest packet it puts on the wire, how wide an immediate it
carries, and whether an RDMA write with immediate can consume a posted
receive, complete without one, or both.

Signed-off-by: Eric Davis <eric.davis@broadcom.com>
---
 drivers/infiniband/core/device.c                  |  1 +
 drivers/infiniband/core/uverbs.h                  | 72 +++++++++++++++++++++
 drivers/infiniband/core/uverbs_std_types_device.c | 77 +++++++++++++++++++++-
 include/rdma/ib_verbs.h                           | 20 ++++++
 include/uapi/rdma/ib_user_ioctl_cmds.h            |  6 ++
 include/uapi/rdma/ib_user_ioctl_verbs.h           | 79 +++++++++++++++++++++++
 6 files changed, 254 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/core/device.c b/drivers/infiniband/core/device.c
index 9a2265bba13c..b5210c8404df 100644
--- a/drivers/infiniband/core/device.c
+++ b/drivers/infiniband/core/device.c
@@ -3020,6 +3020,7 @@ void ib_set_device_ops(struct ib_device *dev, const struct ib_device_ops *ops)
 	SET_DEVICE_OP(dev_ops, query_port);
 	SET_DEVICE_OP(dev_ops, query_port_speed);
 	SET_DEVICE_OP(dev_ops, query_qp);
+	SET_DEVICE_OP(dev_ops, query_qp_semantics);
 	SET_DEVICE_OP(dev_ops, query_srq);
 	SET_DEVICE_OP(dev_ops, query_ucontext);
 	SET_DEVICE_OP(dev_ops, rdma_netdev_get_params);
diff --git a/drivers/infiniband/core/uverbs.h b/drivers/infiniband/core/uverbs.h
index 6aaac1c309f0..5fe002a13223 100644
--- a/drivers/infiniband/core/uverbs.h
+++ b/drivers/infiniband/core/uverbs.h
@@ -407,5 +407,77 @@ static inline void ib_uverbs_comp_dev(struct ib_uverbs_device *dev)
 	complete(&dev->comp);
 }
 
+/* the semantics fields, ordering bits and usage flags uverbs knows of */
+#define QP_SEMANTICS_MASK_ALL	((IB_UVERBS_QP_SEMANTICS_MASK_USAGE << 1) - 1)
+#define QP_ORDER_ALL		((IB_UVERBS_QP_ORDER_RQ_COMP << 1) - 1)
+#define QP_USAGE_IMM_MODES	(IB_UVERBS_QP_USAGE_IMM_DATA_RQ |	\
+				 IB_UVERBS_QP_USAGE_IMM_DATA_NO_RQ)
+#define QP_USAGE_ALL		QP_USAGE_IMM_MODES
+
+/* the ordering bits each data-ordering size limits */
+#define QP_ORDER_RAW_SIZED	(IB_UVERBS_QP_ORDER_RDMA_RAW |	\
+				 IB_UVERBS_QP_ORDER_RAW)
+#define QP_ORDER_WAR_SIZED	(IB_UVERBS_QP_ORDER_RDMA_WAR |	\
+				 IB_UVERBS_QP_ORDER_WAR)
+#define QP_ORDER_WAW_SIZED	(IB_UVERBS_QP_ORDER_RDMA_WAW |	\
+				 IB_UVERBS_QP_ORDER_WAW)
+
+/* a plain ordering bit and the RDMA_ and ATOMIC_ bits it covers */
+static inline u32 qp_order_expand(u32 order)
+{
+	if (order & IB_UVERBS_QP_ORDER_RAR)
+		order |= IB_UVERBS_QP_ORDER_RDMA_RAR |
+			 IB_UVERBS_QP_ORDER_ATOMIC_RAR;
+	if (order & IB_UVERBS_QP_ORDER_RAW)
+		order |= IB_UVERBS_QP_ORDER_RDMA_RAW |
+			 IB_UVERBS_QP_ORDER_ATOMIC_RAW;
+	if (order & IB_UVERBS_QP_ORDER_WAR)
+		order |= IB_UVERBS_QP_ORDER_RDMA_WAR |
+			 IB_UVERBS_QP_ORDER_ATOMIC_WAR;
+	if (order & IB_UVERBS_QP_ORDER_WAW)
+		order |= IB_UVERBS_QP_ORDER_RDMA_WAW |
+			 IB_UVERBS_QP_ORDER_ATOMIC_WAW;
+
+	return order;
+}
+
+/* A driver's QP semantics as uverbs reports them: the fields comp_mask
+ * selects, and the bits and flags uverbs knows of. A plain ordering bit
+ * covers its RDMA_ and ATOMIC_ bits, the sizes limit all but ATOMIC_,
+ * and a pair whose data-ordering size is 0 is not ordered.
+ */
+static inline void qp_semantics_reported(struct ib_qp_semantics *sem)
+{
+	struct ib_qp_semantics r = {
+		.comp_mask = sem->comp_mask & QP_SEMANTICS_MASK_ALL,
+	};
+
+	if (r.comp_mask & IB_UVERBS_QP_SEMANTICS_MASK_MSG_ORDER)
+		r.msg_order = sem->msg_order & QP_ORDER_ALL;
+	if (r.comp_mask & IB_UVERBS_QP_SEMANTICS_MASK_RAW)
+		r.max_rdma_raw_size = sem->max_rdma_raw_size;
+	if (r.comp_mask & IB_UVERBS_QP_SEMANTICS_MASK_WAR)
+		r.max_rdma_war_size = sem->max_rdma_war_size;
+	if (r.comp_mask & IB_UVERBS_QP_SEMANTICS_MASK_WAW)
+		r.max_rdma_waw_size = sem->max_rdma_waw_size;
+	if (r.comp_mask & IB_UVERBS_QP_SEMANTICS_MASK_PDU)
+		r.max_pdu = sem->max_pdu;
+	if (r.comp_mask & IB_UVERBS_QP_SEMANTICS_MASK_USAGE)
+		r.usage_flags = sem->usage_flags & QP_USAGE_ALL;
+	if (r.comp_mask & IB_UVERBS_QP_SEMANTICS_MASK_IMM)
+		r.imm_data_size = sem->imm_data_size;
+
+	r.msg_order = qp_order_expand(r.msg_order);
+
+	if (!r.max_rdma_raw_size)
+		r.msg_order &= ~QP_ORDER_RAW_SIZED;
+	if (!r.max_rdma_war_size)
+		r.msg_order &= ~QP_ORDER_WAR_SIZED;
+	if (!r.max_rdma_waw_size)
+		r.msg_order &= ~QP_ORDER_WAW_SIZED;
+
+	*sem = r;
+}
+
 
 #endif /* UVERBS_H */
diff --git a/drivers/infiniband/core/uverbs_std_types_device.c b/drivers/infiniband/core/uverbs_std_types_device.c
index 72c67f09533e..a2ccb78742c1 100644
--- a/drivers/infiniband/core/uverbs_std_types_device.c
+++ b/drivers/infiniband/core/uverbs_std_types_device.c
@@ -607,6 +607,80 @@ DECLARE_UVERBS_NAMED_METHOD(
 			    UVERBS_ATTR_TYPE(u32),
 			    UA_OPTIONAL));
 
+/* What a QP type guarantees on this device. Which operations it orders
+ * against, how large a packet it puts on the wire, how wide an immediate it
+ * carries.
+ */
+static int UVERBS_HANDLER(UVERBS_METHOD_QUERY_QP_SEMANTICS)(
+	struct uverbs_attr_bundle *attrs)
+{
+	struct ib_uverbs_qp_semantics resp = {};
+	struct ib_qp_semantics sem = {};
+	struct ib_ucontext *ucontext;
+	struct ib_device *ib_dev;
+	enum ib_qp_type qp_type;
+	int ret;
+
+	ucontext = ib_uverbs_get_ucontext(attrs);
+	if (IS_ERR(ucontext))
+		return PTR_ERR(ucontext);
+	ib_dev = ucontext->device;
+
+	if (!ib_dev->ops.query_qp_semantics)
+		return -EOPNOTSUPP;
+
+	ret = uverbs_get_const(&qp_type, attrs,
+			       UVERBS_ATTR_QUERY_QP_SEMANTICS_QP_TYPE);
+	if (ret)
+		return ret;
+
+	/* only the types userspace can create, less the driver type, whose
+	 * subtypes one answer can't describe
+	 */
+	switch (qp_type) {
+	case IB_UVERBS_QPT_RC:
+	case IB_UVERBS_QPT_UC:
+	case IB_UVERBS_QPT_UD:
+	case IB_UVERBS_QPT_RAW_PACKET:
+	case IB_UVERBS_QPT_XRC_INI:
+	case IB_UVERBS_QPT_XRC_TGT:
+	case IB_UVERBS_QPT_RU:
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	ret = ib_dev->ops.query_qp_semantics(ib_dev, qp_type, &sem);
+	if (ret)
+		return ret;
+
+	/* only the fields, bits and flags uverbs knows of reach userspace */
+	qp_semantics_reported(&sem);
+
+	resp.comp_mask = sem.comp_mask;
+	resp.msg_order = sem.msg_order;
+	resp.max_rdma_raw_size = sem.max_rdma_raw_size;
+	resp.max_rdma_war_size = sem.max_rdma_war_size;
+	resp.max_rdma_waw_size = sem.max_rdma_waw_size;
+	resp.max_pdu = sem.max_pdu;
+	resp.usage_flags = sem.usage_flags;
+	resp.imm_data_size = sem.imm_data_size;
+
+	return uverbs_copy_to_struct_or_zero(
+		attrs, UVERBS_ATTR_QUERY_QP_SEMANTICS_RESP, &resp,
+		sizeof(resp));
+}
+
+DECLARE_UVERBS_NAMED_METHOD(
+	UVERBS_METHOD_QUERY_QP_SEMANTICS,
+	UVERBS_ATTR_CONST_IN(UVERBS_ATTR_QUERY_QP_SEMANTICS_QP_TYPE,
+			     enum ib_uverbs_qp_type,
+			     UA_MANDATORY),
+	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_QP_SEMANTICS_RESP,
+			    UVERBS_ATTR_STRUCT(struct ib_uverbs_qp_semantics,
+					       imm_data_size),
+			    UA_MANDATORY));
+
 DECLARE_UVERBS_GLOBAL_METHODS(UVERBS_OBJECT_DEVICE,
 			      &UVERBS_METHOD(UVERBS_METHOD_GET_CONTEXT),
 			      &UVERBS_METHOD(UVERBS_METHOD_INVOKE_WRITE),
@@ -616,7 +690,8 @@ DECLARE_UVERBS_GLOBAL_METHODS(UVERBS_OBJECT_DEVICE,
 			      &UVERBS_METHOD(UVERBS_METHOD_QUERY_CONTEXT),
 			      &UVERBS_METHOD(UVERBS_METHOD_QUERY_GID_TABLE),
 			      &UVERBS_METHOD(UVERBS_METHOD_QUERY_GID_ENTRY),
-			      &UVERBS_METHOD(UVERBS_METHOD_QUERY_COMP_CNTR_CAPS));
+			      &UVERBS_METHOD(UVERBS_METHOD_QUERY_COMP_CNTR_CAPS),
+			      &UVERBS_METHOD(UVERBS_METHOD_QUERY_QP_SEMANTICS));
 
 const struct uapi_definition uverbs_def_obj_device[] = {
 	UAPI_DEF_CHAIN_OBJ_TREE_NAMED(UVERBS_OBJECT_DEVICE),
diff --git a/include/rdma/ib_verbs.h b/include/rdma/ib_verbs.h
index 3b3008f2be81..0ce773f21062 100644
--- a/include/rdma/ib_verbs.h
+++ b/include/rdma/ib_verbs.h
@@ -2497,6 +2497,18 @@ struct ib_counters {
 	atomic_t	usecnt;
 };
 
+/* what a queue pair of a given type guarantees (query_qp_semantics) */
+struct ib_qp_semantics {
+	u32	comp_mask;		/* enum ib_uverbs_qp_semantics_mask */
+	u32	msg_order;		/* enum ib_uverbs_qp_msg_order */
+	u32	max_rdma_raw_size;
+	u32	max_rdma_war_size;
+	u32	max_rdma_waw_size;
+	u32	max_pdu;
+	u32	usage_flags;		/* enum ib_uverbs_qp_usage_flags */
+	u8	imm_data_size;		/* bits */
+};
+
 struct ib_counters_read_attr {
 	u64	*counters_buff;
 	u32	ncounters;
@@ -2755,6 +2767,14 @@ struct ib_device_ops {
 				       int mr_access_flags, struct ib_pd *pd,
 				       struct ib_udata *udata);
 	int (*dereg_mr)(struct ib_mr *mr, struct ib_udata *udata);
+	/* Report what a QP of the type guarantees, setting comp_mask for each
+	 * field filled in. Called in process context and may sleep. The core
+	 * keeps only the fields and bits it knows, and drops an ordering bit
+	 * whose data-ordering size is 0.
+	 */
+	int (*query_qp_semantics)(struct ib_device *device,
+				  enum ib_qp_type qp_type,
+				  struct ib_qp_semantics *sem);
 	struct ib_mr *(*alloc_mr)(struct ib_pd *pd, enum ib_mr_type mr_type,
 				  u32 max_num_sg);
 	struct ib_mr *(*alloc_mr_integrity)(struct ib_pd *pd,
diff --git a/include/uapi/rdma/ib_user_ioctl_cmds.h b/include/uapi/rdma/ib_user_ioctl_cmds.h
index 81bdde2c324f..8ae0015f13ba 100644
--- a/include/uapi/rdma/ib_user_ioctl_cmds.h
+++ b/include/uapi/rdma/ib_user_ioctl_cmds.h
@@ -77,6 +77,12 @@ enum uverbs_methods_device {
 	UVERBS_METHOD_QUERY_GID_ENTRY,
 	UVERBS_METHOD_QUERY_PORT_SPEED,
 	UVERBS_METHOD_QUERY_COMP_CNTR_CAPS,
+	UVERBS_METHOD_QUERY_QP_SEMANTICS,
+};
+
+enum uverbs_attrs_query_qp_semantics_attr_ids {
+	UVERBS_ATTR_QUERY_QP_SEMANTICS_QP_TYPE,
+	UVERBS_ATTR_QUERY_QP_SEMANTICS_RESP,
 };
 
 enum uverbs_attrs_invoke_write_cmd_attr_ids {
diff --git a/include/uapi/rdma/ib_user_ioctl_verbs.h b/include/uapi/rdma/ib_user_ioctl_verbs.h
index eedabb89fe14..d63b70e0599b 100644
--- a/include/uapi/rdma/ib_user_ioctl_verbs.h
+++ b/include/uapi/rdma/ib_user_ioctl_verbs.h
@@ -323,6 +323,85 @@ struct ib_uverbs_buffer_desc {
 #define IB_UVERBS_QPN_UET_RESERVED_MASK		0x7f000000
 #define IB_UVERBS_QPN_UET_ABSOLUTE_ADDR_BIT	0x80000000
 
+enum ib_uverbs_qp_semantics_mask {
+	IB_UVERBS_QP_SEMANTICS_MASK_MSG_ORDER	= 1 << 0,
+	IB_UVERBS_QP_SEMANTICS_MASK_RAW		= 1 << 1,
+	IB_UVERBS_QP_SEMANTICS_MASK_WAR		= 1 << 2,
+	IB_UVERBS_QP_SEMANTICS_MASK_WAW		= 1 << 3,
+	IB_UVERBS_QP_SEMANTICS_MASK_PDU		= 1 << 4,
+	IB_UVERBS_QP_SEMANTICS_MASK_IMM		= 1 << 5,
+	IB_UVERBS_QP_SEMANTICS_MASK_USAGE	= 1 << 6,
+};
+
+/* Ordering guarantees between operations on one QP. "X after Y" means an
+ * X may not pass a Y posted before it. A bit that is clear means the pair
+ * does not order that combination, and an application that needs it must
+ * wait for the earlier completion.
+ */
+enum ib_uverbs_qp_msg_order {
+	/* atomic after atomic */
+	IB_UVERBS_QP_ORDER_ATOMIC_RAR	= 1 << 0,
+	IB_UVERBS_QP_ORDER_ATOMIC_RAW	= 1 << 1,
+	IB_UVERBS_QP_ORDER_ATOMIC_WAR	= 1 << 2,
+	IB_UVERBS_QP_ORDER_ATOMIC_WAW	= 1 << 3,
+	/* rma after rma */
+	IB_UVERBS_QP_ORDER_RDMA_RAR	= 1 << 4,
+	IB_UVERBS_QP_ORDER_RDMA_RAW	= 1 << 5,
+	IB_UVERBS_QP_ORDER_RDMA_WAR	= 1 << 6,
+	IB_UVERBS_QP_ORDER_RDMA_WAW	= 1 << 7,
+	/* send against send, rma and atomic */
+	IB_UVERBS_QP_ORDER_RAS		= 1 << 8,
+	IB_UVERBS_QP_ORDER_SAR		= 1 << 9,
+	IB_UVERBS_QP_ORDER_SAS		= 1 << 10,
+	IB_UVERBS_QP_ORDER_SAW		= 1 << 11,
+	IB_UVERBS_QP_ORDER_WAS		= 1 << 12,
+	/* rma or atomic against rma or atomic, in any mix, so each also
+	 * covers its RDMA_ and ATOMIC_ bit
+	 */
+	IB_UVERBS_QP_ORDER_RAR		= 1 << 13,
+	IB_UVERBS_QP_ORDER_RAW		= 1 << 14,
+	IB_UVERBS_QP_ORDER_WAR		= 1 << 15,
+	IB_UVERBS_QP_ORDER_WAW		= 1 << 16,
+	/* completions rather than placement: send completions in the order
+	 * the work requests were posted, and receive completions in the
+	 * order the sender posted the messages
+	 */
+	IB_UVERBS_QP_ORDER_SQ_COMP	= 1 << 17,
+	IB_UVERBS_QP_ORDER_RQ_COMP	= 1 << 18,
+};
+
+/* How an RDMA write with immediate is received. The query reports every
+ * mode the device supports. A send always consumes a posted receive.
+ */
+enum ib_uverbs_qp_usage_flags {
+	/* an RDMA write with immediate consumes a posted receive */
+	IB_UVERBS_QP_USAGE_IMM_DATA_RQ		= 1 << 0,
+	/* an RDMA write with immediate completes without one */
+	IB_UVERBS_QP_USAGE_IMM_DATA_NO_RQ	= 1 << 1,
+};
+
+struct ib_uverbs_qp_semantics {
+	__u32 comp_mask;		/* enum ib_uverbs_qp_semantics_mask */
+	__u32 msg_order;		/* enum ib_uverbs_qp_msg_order */
+	/*
+	 * Data ordering: the largest transfer, in bytes, for which the target
+	 * memory reflects the order of the pair under its RDMA_ and plain
+	 * msg_order bits. 0 if not provided, and those bits are then clear.
+	 * The sizes don't limit the ATOMIC_ bits. There is no read-after-read
+	 * size, as two reads leave memory unchanged.
+	 */
+	__u32 max_rdma_raw_size;	/* read after write */
+	__u32 max_rdma_war_size;	/* write after read */
+	__u32 max_rdma_waw_size;	/* write after write */
+	/* the largest PDU, in bytes, a QP of the type can be set to send,
+	 * on whichever port. 0 if it can't be set.
+	 */
+	__u32 max_pdu;
+	__u32 usage_flags;		/* enum ib_uverbs_qp_usage_flags */
+	__u8  imm_data_size;		/* widest immediate, in bits */
+	__u8  reserved[3];
+};
+
 enum ib_uverbs_comp_cntr_entry {
 	IB_UVERBS_COMP_CNTR_ENTRY_COMP,
 	IB_UVERBS_COMP_CNTR_ENTRY_ERR,

-- 
2.56.1


