Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533372;
	b=LHLH9GLsSnVUBRcq7L1YWgZgb2J1GDcKFD9m8GuqETQFsZpjj5fXMcU0V8J/eVxu03Us
	 Wrr9AOviUJ24wXp+lBQzytMoBZE68NUTLVkyGM+w1ofAycedhTyVmFjWkuJqHwkC2EagQ
	 VL7/E5gTPLrCq06B+TYe3Kyu6NLdzvs+VV/5ruuhF42eh2gVRzCEMw1fxDavjd5Cl34ZN
	 mCj0FmbmM0dzsm0mhy6D/s+0SEdOa8AYjieonxOPvujnruRg9a8gAvO99FQtNg+LlexoO
	 LJCWOFs5YtbmpxZcJpEP67/QdWx6o83tnTPRPw1lIO++t1zVEonVNa1o4yfQB6yeAnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533372;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9WdinDCaxDu17HrHVzbi3rOXA8XY+M9RYnri0CXAg0U=;
	b=M0yPicAs9mOK/JHMI+BHjzs2851O1jCX4IAxKf3TgTDPEgyWP6ltRQmZtyKdPJUAgb2k
	 SzFyp8hZ4UrwVVp6/VTJX/NW36GFLbXYP7+cYvDWN05wUbJyGBYvTZwo7vVPJpB2WWV0L
	 1IluL28irgRtGlKNiZzC27zvb++AwX4jtR5UHFA2SaBlSj5287kacZul+ObSyl7vNbEgZ
	 S2GX8uFobqtTYVP8wdqyscmzfkpumgn2qL2mB9PuINiBzJMWlLx8Y+nv7itiPfjTCYFGZ
	 zF9GIXEfSxUtnKdQ61qIzroD5VDDAxaiSOAURnf9pVWuESp0Y8RaiQkiZAvaHZgBTsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9nnujUK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F58606F3DA;
	Thu, 17 Dec 2026 18:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9nnujUK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797533372;
	b=OAiL4C5I1e8Mye+20ETKhPFopO6H4dCgD+u8erpcZFSP7jdg6yJThwdcVLX6H6u3R1O1
	 JZL/3KXVloPL1c8Rnnzxa3k1dv8wpAMRDABnHcqls9Nff8l6tKsAXjha2ZOdZRr/HjC2D
	 Cs0hqOCtLrpf5hqiIKsMhtGiL9B21dxN8r53fO4/LH/EyOh3Iz+dVxb5m7F7k1ege6vYI
	 KET5K7UFu3x74TUXd9fMD2PyyBCpX67TizgjRFMQDHGrnw8BAgenPgkUrPAOv8HQ7eiA6
	 kKU9Ix6pY4yn6dVfcqqvxvL0nO0ibTfRG/xtVSoOy7UlyPVHkd8e1vtchbBwTOUvhUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533372;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9WdinDCaxDu17HrHVzbi3rOXA8XY+M9RYnri0CXAg0U=;
	b=IPiXq2aQ5Fi4WUHgfbwj5D6Xo/4lC4VvcXgD0qrY9Z90AjeP+5ouWqsa7eLvpDpNYhP3
	 Hf7M5+LXkKUdP/MrAKQO5GjDIdwhxdkbVM1xE85ESXCh2M5LTP7sw0ZpixRyXOrdLiWjW
	 OgmqPOqGY21BTK+qMzBvJoLg05uHOaMyg2V0L6YSLZjzAQwgHTGaTXHlfNYpl12N7SLxr
	 kxWQT6t0Zn6gREdEafjGsdv0yAprQZjDO0mmnPnCRWbwlrRmW6Nn4WPRGv/GsJaCyriXF
	 029hyQHSVoMIf+z6i1tTlkmBAUWSI9TAm9F9eritvzTrJtZORHC+IqCUWSVDi1hox2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B891E1F000DE;
	Thu, 17 Dec 2026 18:49:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533372;
	bh=9WdinDCaxDu17HrHVzbi3rOXA8XY+M9RYnri0CXAg0U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y9nnujUK9bVgkPrWO+R6Eva60IDvN7vXfFA0B9/VdR8S3P4U94zH0BDTzLCK/MVZc
	 wpO3qbG1ZqPDeza6TKz8CNVXyEEaWhHh5q3dDhohiFYHNClezGRjCsRqdH6tGZT8Rp
	 yX47ITkCmzCEG0YxAZJen6/5ayBxzfygUlyaZ5rupCYWKRRmdISjaWsfMqlNOy/5r3
	 kdt9hGcHr+Q1aFU8MiItzcelz/vsa6KPxm+HDviNf8rarYtPk068X3+nXysZv33YHq
	 UGsWBojod+/cGnawD2R4GtK4tmQqpKozqCPKCDHMfmkFe3sEi3apUCupl5WvB6FGCl
	 QB0YqYceCvp8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D1E0F4122F;
	Thu, 17 Dec 2026 18:49:21 +0000 (UTC)
From: Eric Davis via B4 Relay <devnull+eric.davis.broadcom.com@kernel.org>
Date: Thu, 17 Dec 2026 10:49:08 -0800
Subject: [PATCH rdma-next v4 10/14] RDMA/core: create a queue pair ready to
 send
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
Message-Id: <20261217-uet-ib-core-v4-10-e4e3e9075b44@broadcom.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
In-Reply-To: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Michael Margolin <mrgolin@amazon.com>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Eric Davis <eric.davis@broadcom.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797533358; l=9419;
 i=eric.davis@broadcom.com; s=20261014; h=from:subject:message-id;
 bh=qY15z9wb/PvEz/W+8IVi0x+q/L+rRjO0Y14jARyCF/Y=;
 b=ttB4Fcv4uJSP08GpLpQSPjE70cKAdyslYRHd+0Q94eLSj6WBUkNbZhYenfzGfXoT0Jjm/HfkW
 G7UCcewQnPhD65ucOHstw0olU/0hxpwxi4tML1P3vjNaLF7EG8jBtOO
X-Developer-Key: i=eric.davis@broadcom.com; a=ed25519;
 pk=uy3oCTOYBipIPjryXGMynBmtPvbO6qN2FOrduzpiI4A=
X-Endpoint-Received: by B4 Relay for eric.davis@broadcom.com/20261014 with
 auth_id=1186
X-Original-From: Eric Davis <eric.davis@broadcom.com>
Reply-To: eric.davis@broadcom.com
Content-Transfer-Encoding: 7bit

From: Eric Davis <eric.davis@broadcom.com>

Some transports have nothing to negotiate, so a queue pair can be ready
to send the moment it exists and the modify sequence carries no useful
information. Let a queue pair be created with the attributes that
sequence would have supplied, in the same form the modify command uses,
and apply them as that modify to RTS once the queue pair exists, so its
checks run. Without them, the queue pair starts in RST as before. The
modify command's own rules apply too: an address vector must come with
the port it names, and the fields a modify ignores for the queue pair
type are dropped. The driver refuses it for a queue pair type it can't
do this for, and a queue pair whose modify fails is destroyed. RST to
RTS isn't in the core state table, so a driver that checks the move
with ib_modify_qp_is_ok() refuses it. A counter in auto mode binds the
queue pair on that move to RTS, as it does on the move to INIT.

A reliable unconnected queue pair takes no attribute of a connection,
there or in a later modify. It becomes creatable through the ioctl with
the attributes of the following patch.

Note that the QP handle and current state fields are refused, since the
create is what makes the handle and the queue pair has no state yet.

Signed-off-by: Eric Davis <eric.davis@broadcom.com>
---
 drivers/infiniband/core/uverbs.h              | 11 ++++
 drivers/infiniband/core/uverbs_cmd.c          |  8 ++-
 drivers/infiniband/core/uverbs_std_types_qp.c | 82 +++++++++++++++++++++++++++
 drivers/infiniband/core/verbs.c               |  8 ++-
 include/uapi/rdma/ib_user_ioctl_cmds.h        |  1 +
 5 files changed, 107 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/core/uverbs.h b/drivers/infiniband/core/uverbs.h
index c8bd4f547ce4..8bb0fd194329 100644
--- a/drivers/infiniband/core/uverbs.h
+++ b/drivers/infiniband/core/uverbs.h
@@ -325,6 +325,17 @@ int ib_uverbs_copy_qp_attr(struct uverbs_attr_bundle *attrs,
 			   const struct ib_uverbs_ex_modify_qp *src,
 			   u32 mask);
 
+int modify_qp_mask(enum ib_qp_type qp_type, int mask);
+
+/* what a reliable unconnected QP may be created ready to send with, and
+ * all a later modify may change: no attribute of a connection. A driver
+ * refuses what it doesn't support.
+ */
+#define QP_ATTR_RU_MASK		(IB_QP_STATE | IB_QP_PKEY_INDEX |	\
+				 IB_QP_PORT | IB_QP_ACCESS_FLAGS |	\
+				 IB_QP_PATH_MTU | IB_QP_QKEY |		\
+				 IB_QP_SQ_PSN | IB_QP_RNR_RETRY)
+
 int ib_uverbs_kern_spec_to_ib_spec_filter(enum ib_flow_spec_type type,
 					  const void *kern_spec_mask,
 					  const void *kern_spec_val,
diff --git a/drivers/infiniband/core/uverbs_cmd.c b/drivers/infiniband/core/uverbs_cmd.c
index a00a584006e4..09d421309bf1 100644
--- a/drivers/infiniband/core/uverbs_cmd.c
+++ b/drivers/infiniband/core/uverbs_cmd.c
@@ -1738,7 +1738,7 @@ static int ib_uverbs_query_qp(struct uverbs_attr_bundle *attrs)
 }
 
 /* Remove ignored fields set in the attribute mask */
-static int modify_qp_mask(enum ib_qp_type qp_type, int mask)
+int modify_qp_mask(enum ib_qp_type qp_type, int mask)
 {
 	switch (qp_type) {
 	case IB_QPT_XRC_INI:
@@ -1923,6 +1923,12 @@ static int modify_qp(struct uverbs_attr_bundle *attrs,
 		goto out;
 	}
 
+	if (qp->qp_type == IB_QPT_RU &&
+	    (cmd->base.attr_mask & ~QP_ATTR_RU_MASK)) {
+		ret = -EINVAL;
+		goto release_qp;
+	}
+
 	if ((cmd->base.attr_mask & IB_QP_AV)) {
 		if (cmd->base.attr_mask & IB_QP_STATE &&
 		    cmd->base.qp_state == IB_QPS_RTR) {
diff --git a/drivers/infiniband/core/uverbs_std_types_qp.c b/drivers/infiniband/core/uverbs_std_types_qp.c
index 30fc20fb251f..17c082828b69 100644
--- a/drivers/infiniband/core/uverbs_std_types_qp.c
+++ b/drivers/infiniband/core/uverbs_std_types_qp.c
@@ -79,6 +79,62 @@ static void set_caps(struct ib_qp_init_attr *attr,
 	}
 }
 
+/* The attributes the QP would be modified with via modify_qp calls. Used for
+ * implementations that support having QPs be in RTS immediately after QP
+ * creation. These attributes arrive in the same format the modify command
+ * uses so that converter serves both, and they are applied as that modify
+ * to RTS, once the QP exists.
+ */
+static int create_qp_attr_set(struct uverbs_attr_bundle *attrs,
+			      struct ib_device *device,
+			      struct ib_qp_init_attr *attr,
+			      struct ib_qp_attr *qp_attr, u32 *mask)
+{
+	struct ib_uverbs_ex_modify_qp uqpa = {};
+	int ret;
+
+	*mask = 0;
+
+	if (!uverbs_attr_is_valid(attrs, UVERBS_ATTR_CREATE_QP_ATTR))
+		return 0;
+
+	ret = uverbs_copy_from_or_zero(&uqpa, attrs,
+				       UVERBS_ATTR_CREATE_QP_ATTR);
+	if (ret)
+		return ret;
+
+	/* the create is what makes the handle, can't be one specified */
+	if (uqpa.base.qp_handle)
+		return -EINVAL;
+
+	if (uqpa.reserved || uqpa.base.reserved[0] || uqpa.base.reserved[1])
+		return -EINVAL;
+
+	/* a QP being created has no current state to name */
+	if ((uqpa.base.attr_mask & IB_QP_CUR_STATE) ||
+	    (attr->qp_type == IB_QPT_RU &&
+	     (uqpa.base.attr_mask & ~QP_ATTR_RU_MASK)) ||
+	    ((uqpa.base.attr_mask & IB_QP_STATE) &&
+	     uqpa.base.qp_state != IB_QPS_RTS))
+		return -EINVAL;
+
+	/* as on a modify, an address vector is on the port the QP is set to */
+	if ((uqpa.base.attr_mask & IB_QP_AV) &&
+	    (!(uqpa.base.attr_mask & IB_QP_PORT) ||
+	     uqpa.base.dest.port_num != uqpa.base.port_num))
+		return -EINVAL;
+
+	ret = ib_uverbs_copy_qp_attr(attrs, device, qp_attr, &uqpa,
+				     uqpa.base.attr_mask);
+	if (ret)
+		return ret;
+
+	/* drop what a modify ignores for the type */
+	*mask = modify_qp_mask(attr->qp_type, uqpa.base.attr_mask);
+
+	return 0;
+}
+
 static int UVERBS_HANDLER(UVERBS_METHOD_QP_CREATE)(
 	struct uverbs_attr_bundle *attrs)
 {
@@ -86,6 +142,8 @@ static int UVERBS_HANDLER(UVERBS_METHOD_QP_CREATE)(
 		uverbs_attr_get_uobject(attrs, UVERBS_ATTR_CREATE_QP_HANDLE),
 		typeof(*obj), uevent.uobject);
 	struct ib_qp_init_attr attr = {};
+	struct ib_qp_attr qp_attr = {};
+	u32 qp_attr_mask;
 	struct ib_uverbs_qp_cap cap = {};
 	struct ib_rwq_ind_table *rwq_ind_tbl = NULL;
 	struct ib_qp *qp;
@@ -214,6 +272,11 @@ static int UVERBS_HANDLER(UVERBS_METHOD_QP_CREATE)(
 		attr.create_flags |= IB_QP_CREATE_SOURCE_QPN;
 	}
 
+	ret = create_qp_attr_set(attrs, device, &attr, &qp_attr,
+				 &qp_attr_mask);
+	if (ret)
+		return ret;
+
 	srq = uverbs_attr_get_obj(attrs,
 				  UVERBS_ATTR_CREATE_QP_SRQ_HANDLE);
 	if (!IS_ERR(srq)) {
@@ -264,6 +327,21 @@ static int UVERBS_HANDLER(UVERBS_METHOD_QP_CREATE)(
 	obj->uevent.uobject.object = qp;
 	uverbs_finalize_uobj_create(attrs, UVERBS_ATTR_CREATE_QP_HANDLE);
 
+	/* Given the attributes, the QP is ready to send once created. They
+	 * are applied as the modify to RTS they stand in for, so the modify's
+	 * checks run, and the driver refuses it for a QP type it can't do
+	 * this for. A failure here destroys the QP.
+	 */
+	if (uverbs_attr_is_valid(attrs, UVERBS_ATTR_CREATE_QP_ATTR)) {
+		qp_attr.qp_state = IB_QPS_RTS;
+		/* the driver's data was for create, there is none for this */
+		ret = ib_modify_qp_with_udata(qp, &qp_attr,
+					      qp_attr_mask | IB_QP_STATE,
+					      uverbs_get_cleared_udata(attrs));
+		if (ret)
+			return ret;
+	}
+
 	set_caps(&attr, &cap, false);
 	ret = uverbs_copy_to_struct_or_zero(attrs,
 					UVERBS_ATTR_CREATE_QP_RESP_CAP, &cap,
@@ -325,6 +403,10 @@ DECLARE_UVERBS_NAMED_METHOD(
 	UVERBS_ATTR_FLAGS_IN(UVERBS_ATTR_CREATE_QP_FLAGS,
 			     enum ib_uverbs_qp_create_flags,
 			     UA_OPTIONAL),
+	UVERBS_ATTR_PTR_IN(UVERBS_ATTR_CREATE_QP_ATTR,
+			   UVERBS_ATTR_STRUCT(struct ib_uverbs_ex_modify_qp,
+					      reserved),
+			   UA_OPTIONAL),
 	UVERBS_ATTR_PTR_IN(UVERBS_ATTR_CREATE_QP_SOURCE_QPN,
 			   UVERBS_ATTR_TYPE(u32),
 			   UA_OPTIONAL),
diff --git a/drivers/infiniband/core/verbs.c b/drivers/infiniband/core/verbs.c
index f7a202b25309..641826f15b6e 100644
--- a/drivers/infiniband/core/verbs.c
+++ b/drivers/infiniband/core/verbs.c
@@ -1960,10 +1960,14 @@ static int _ib_modify_qp(struct ib_qp *qp, struct ib_qp_attr *attr,
 
 	/*
 	 * Bind this qp to a counter automatically based on the rdma counter
-	 * rules. This only set in RST2INIT with port specified
+	 * rules. This only set in RST2INIT with port specified, or in the
+	 * RST2RTS a QP may be created with, as no other move to RTS takes a
+	 * port. As on RST2INIT, a modify the driver refuses keeps the binding,
+	 * and destroy releases it.
 	 */
 	if (!qp->counter && (attr_mask & IB_QP_PORT) &&
-	    ((attr_mask & IB_QP_STATE) && attr->qp_state == IB_QPS_INIT))
+	    (attr_mask & IB_QP_STATE) &&
+	    (attr->qp_state == IB_QPS_INIT || attr->qp_state == IB_QPS_RTS))
 		rdma_counter_bind_qp_auto(qp, attr->port_num);
 
 	ret = ib_security_modify_qp(qp, attr, attr_mask, udata);
diff --git a/include/uapi/rdma/ib_user_ioctl_cmds.h b/include/uapi/rdma/ib_user_ioctl_cmds.h
index 0ece324d5689..711bff330448 100644
--- a/include/uapi/rdma/ib_user_ioctl_cmds.h
+++ b/include/uapi/rdma/ib_user_ioctl_cmds.h
@@ -184,6 +184,7 @@ enum uverbs_attrs_create_qp_cmd_attr_ids {
 	UVERBS_ATTR_CREATE_QP_BUF_UMEM,
 	UVERBS_ATTR_CREATE_QP_RQ_BUF_UMEM,
 	UVERBS_ATTR_CREATE_QP_SQ_BUF_UMEM,
+	UVERBS_ATTR_CREATE_QP_ATTR,
 };
 
 enum uverbs_attrs_destroy_qp_cmd_attr_ids {

-- 
2.56.1


