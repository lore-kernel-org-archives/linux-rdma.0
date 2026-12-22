Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916588;
	b=BASaWcjnRMXSS1ep60piAkqkT9Kh8XMr18Eb6mKwyegSe3sCO5fJ0bwY8OIz5W6uiNXY
	 Xjnjl/FmhBaEC20Hkh/KW5HITwyY2NxEk9nr+J4G4ju7WFdTt+M5B/MUkDd1B/3JzulI2
	 FBd1WLxM+OarjOEjrrYHzuSfAwLADmzXRoreqmY3Hs5hb6UE45kyMQMzsQqYH5JjqaDGY
	 hDhI4ZkfkPkEwe7vHxBnr9FgzQsdFtsdZX2cs8i9l91ztvmYSsMI/HI23diN4rbt5qxEP
	 htrB7rXQEGQeZmKjh4aduNLVeZaIurOESUxM4xor2phyqnefXUbD+bpXpJGqDm2O+Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916588;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=no3oQCmrW+v34QP5pLvCswE7EffJK98fYMS07huDInY=;
	b=LGg2li93SjjiKpA2qUeVeCFfh0yysrADfy07B2fUep/jkcSIwTNrN6DjdnFEqeF5LjYG
	 jjzggrcoN48U2cPB1+zQZSGJNnPaaF4pHYhPsHULZ+oemFq/zc37GX610j3OKespknUA1
	 JJ5pMBuoZbX59MKU31QnuKMUrXY8/OgCttZwhB/LUiF6cpiftvC3aISRZpQB2LqgQAvEF
	 +goi9eMzBce7cnJAEvi0HtYIl2DSmlQlRysrG0lyjRAoZzITICah7G44cIEfzdMhRZziU
	 5VqMm3eoDV6BwE3t2SCVGtn4Flaj5yQwxaNeyFwmwCp0IAb+CR3/AFRXCB5eUowYiDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smail.nju.edu.cn;
	spf=pass smtp.mailfrom=smail.nju.edu.cn;
	dkim=pass header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=IvuWjaQv;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5722B606A31A;
	Tue, 22 Dec 2026 05:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5722B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=IvuWjaQv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
	s=iohv2404; t=1797916511;
	bh=no3oQCmrW+v34QP5pLvCswE7EffJK98fYMS07huDInY=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=IvuWjaQvkd4DYI+CfT3Vzr/rgETkKuRqFoCIOlDDZsuOjNUQ6noFi+9RhR753YNW4
	 3QXHbg5ojVS+D4Cw5pwO0l85Yw1ljDQEq8UsnevD8sSlNSOQXREc7kY8Anl8eq4Q8o
	 AQe9lh7J0aIK3LI/QHtJEmd+14/2vlhMmRQ5T3I0=
X-QQ-mid: zesmtpgz7t1797916510t499f65a8
X-QQ-Originating-IP: mbDjg6/WaTSs6oNsGPC1XZ5Mls2PyeflO282u64zB1A=
Received: from hepeiyang-vm.wu.lxd ( [36.152.24.145])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 22 Dec 2026 13:15:05 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1454236950665965106
EX-QQ-RecipientCnt: 8
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	Chiara Meiohas <cmeiohas@nvidia.com>,
	Yishai Hadas <yishaih@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Peiyang He <peiyang_he@smail.nju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH rdma-rc] RDMA/uverbs: Move UCAP FD parsing out of ib_init_ucontext
Date: Tue, 22 Dec 2026 13:14:42 +0800
Message-ID: <A668865D983CA06D+20261222051442.2809352-1-peiyang_he@smail.nju.edu.cn>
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
Feedback-ID: zesmtpgz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: Ocns8ug84zPhOMQDmDyOJVswdJZWPK/J2uUxSj7fmDySml5tuWdu5wX8
	QVL+E1Ci4E8ldA11ARSCQv1bAoetQhK1E2CYXIWlZpCBf7aSqq43GZdhHPgIAFIqLl8t3g8
	38RqmAm9bzA3oQDmuO/2eji8SUUCN9J0LvXhmsApJheqNjW+35295lCLBEETTh9U6rbAP8u
	jBsXndy/hBxIr7rrHGnnrEwefcEnCoHCuN7x4M5KOUetjedeKnXdh11nykMnMfwIslMOmCy
	OF2DZeOgoIHVacpqNzlzEsqn9Q9cHgHfXcpydcVrhTIOroPztbCgO1gK2VSsPKUROcRojyL
	ab0yLIFuWgsx/7mhR4YLfP6U3xSJNpEiw/fBvSc6ErZN9oy0pIl32MmMYUfdItJ+wRRecO9
	0HADjZnO5L3F9rg2Y5QlBsyK8gP0qJ3vIkGXONeywStxOlgfFRX8UK4x4Wh1vJsUw/wBJgT
	NYifaxNkJt7Ayg4bhiRmDp3G86luK2bO6pKGUAdg2kcJ6RGdnUkKGWZyQTwvpfPi5QQwXkw
	17rqLN/bOnuI+mkYgWs43p+guCr8vGViJLI4GTlXFGx03m5zNE7OFXlJUC8JOiB8zVb2JDd
	vA+OfAwjpcMfXBe9rSuMjhIhFbEGVLpgJBmjPX7JrPSg7QVF9Kpzn76lD5SC6qbTli5IemQ
	nHRQ4SoKPjXqu8P2EBMGwo1Ss+xxacCFoIzMaXkY5CvQCeR4QyWkay2A8WcXNvd4F77xO2r
	cKUuXK1vlGfE342QSDS7R4NX5YYyPtJsMfKQ4V3Njuwz9/XxvMZH7f9YXbj5NFmZwuOeRaU
	pWe7SkbjxXpLvIzp1lwRaTJF1iA0PWBGt+waJoG3Nky49ml5B7LUmO+Pn67mGud0HuN7E0V
	CFjigOvsU3rj//eQ7QO/vUX/L5zjH85LPsmOD1M4Um31Fbe1RjNgVrX9YYbWAOrh7R1T0Au
	up6h6ljIGw717qNWwezEmVZdi+pOKx8oX1sb72kSmzuDwAlDB1fPhTQDKxo+PdDPzpwSvws
	CQAZuv7Qu1ABxjC9ePjmxRgXP+q1T7a8PTWBPYPw==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

RDMA uverbs allows userspace to invoke legacy write commands through the
RDMA_VERBS_IOCTL ioctl using the UVERBS_METHOD_INVOKE_WRITE method. When
that method is used to call IB_USER_VERBS_CMD_GET_CONTEXT, the kernel is
supposed to create a legacy ib_ucontext and return async_fd and
num_comp_vectors via UVERBS_ATTR_CORE_OUT.

Currently, ib_init_ucontext() is *shared* by both
UVERBS_METHOD_GET_CONTEXT and ib_uverbs_get_context(). When called
via UVERBS_METHOD_INVOKE_WRITE, the handler forwards the INVOKE_WRITE
attribute bundle straight into ib_uverbs_get_context() and then into
ib_init_ucontext(). Inside ib_init_ucontext(), the kernel checks whether
UVERBS_ATTR_GET_CONTEXT_FD_ARR is present in the bundle.

The problem is that UVERBS_ATTR_WRITE_CMD and
UVERBS_ATTR_GET_CONTEXT_FD_ARR both have attribute ID 2 in their
respective enums. Since UVERBS_ATTR_WRITE_CMD is mandatory and always
present in an INVOKE_WRITE bundle, the check succeeds by mistake.
ib_init_ucontext() then reads the 8-byte UVERBS_ATTR_WRITE_CMD value,
which is 0 for IB_USER_VERBS_CMD_GET_CONTEXT, as two 32-bit file
descriptors {0, 0} and passes them to ib_get_ucaps().

In a normal process, fd 0 is stdin rather than a UCAP character device,
so get_devt_from_fd() fails with -EBADF. As a result, calling
IB_USER_VERBS_CMD_GET_CONTEXT via UVERBS_METHOD_INVOKE_WRITE fails. Even
worse, if fd 0 happens to be an open UCAP character device, ib_get_ucaps()
silently grants that capability even though the caller never asked for it.

Move the UVERBS_ATTR_GET_CONTEXT_FD_ARR check and ib_get_ucaps() call out
of ib_init_ucontext() into UVERBS_HANDLER(UVERBS_METHOD_GET_CONTEXT). All
other UVERBS_METHOD_GET_CONTEXT attributes are already handled there.
Store the resulting bitmask in attrs->context->enabled_caps right after
ib_alloc_ucontext().

Fixes: fe9d7822baee ("RDMA/uverbs: Add support for UCAPs in context creation")
Cc: stable@vger.kernel.org
Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>
---
We caught this bug while testing IB_USER_VERBS_CMD_GET_CONTEXT via
UVERBS_METHOD_INVOKE_WRITE on rxe0. Before this fix, the ioctl
consistently failed with -EBADF; after this fix, it succeeds as expected.

 drivers/infiniband/core/uverbs_cmd.c          | 19 -------------------
 .../infiniband/core/uverbs_std_types_device.c | 19 +++++++++++++++++++
 2 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/drivers/infiniband/core/uverbs_cmd.c b/drivers/infiniband/core/uverbs_cmd.c
index d5d6fdeee6cc..4e9fc10d99c4 100644
--- a/drivers/infiniband/core/uverbs_cmd.c
+++ b/drivers/infiniband/core/uverbs_cmd.c
@@ -42,7 +42,6 @@
 
 #include <rdma/uverbs_types.h>
 #include <rdma/uverbs_std_types.h>
-#include <rdma/ib_ucaps.h>
 #include "rdma_core.h"
 
 #include "uverbs.h"
@@ -211,8 +210,6 @@ int ib_init_ucontext(struct uverbs_attr_bundle *attrs)
 {
 	struct ib_ucontext *ucontext = attrs->context;
 	struct ib_uverbs_file *file = attrs->ufile;
-	int *fd_array;
-	int fd_count;
 	int ret;
 
 	if (!down_read_trylock(&file->hw_destroy_rwsem))
@@ -228,22 +225,6 @@ int ib_init_ucontext(struct uverbs_attr_bundle *attrs)
 	if (ret)
 		goto err;
 
-	if (uverbs_attr_is_valid(attrs, UVERBS_ATTR_GET_CONTEXT_FD_ARR)) {
-		fd_count = uverbs_attr_ptr_get_array_size(attrs,
-							  UVERBS_ATTR_GET_CONTEXT_FD_ARR,
-							  sizeof(int));
-		if (fd_count < 0) {
-			ret = fd_count;
-			goto err_uncharge;
-		}
-
-		fd_array = uverbs_attr_get_alloced_ptr(attrs,
-						       UVERBS_ATTR_GET_CONTEXT_FD_ARR);
-		ret = ib_get_ucaps(fd_array, fd_count, &ucontext->enabled_caps);
-		if (ret)
-			goto err_uncharge;
-	}
-
 	ret = ucontext->device->ops.alloc_ucontext(ucontext,
 						   &attrs->driver_udata);
 	if (ret)
diff --git a/drivers/infiniband/core/uverbs_std_types_device.c b/drivers/infiniband/core/uverbs_std_types_device.c
index 597213febed8..704e34b6dbab 100644
--- a/drivers/infiniband/core/uverbs_std_types_device.c
+++ b/drivers/infiniband/core/uverbs_std_types_device.c
@@ -10,6 +10,7 @@
 #include <rdma/uverbs_ioctl.h>
 #include <rdma/opa_addr.h>
 #include <rdma/ib_cache.h>
+#include <rdma/ib_ucaps.h>
 
 /*
  * This ioctl method allows calling any defined write or write_ex
@@ -248,6 +249,7 @@ static int UVERBS_HANDLER(UVERBS_METHOD_GET_CONTEXT)(
 	u32 num_comp = attrs->ufile->device->num_comp_vectors;
 	u64 core_support = IB_UVERBS_CORE_SUPPORT_OPTIONAL_MR_ACCESS;
 	struct ib_device *ib_dev;
+	u64 enabled_caps = 0;
 	u32 ctx_flags;
 	int ret;
 
@@ -265,6 +267,22 @@ static int UVERBS_HANDLER(UVERBS_METHOD_GET_CONTEXT)(
 	    !(ctx_flags & UVERBS_ATTR_GET_CONTEXT_FLAG_ADVERSARIAL_SUPPORTED))
 		return -EPERM;
 
+	if (uverbs_attr_is_valid(attrs, UVERBS_ATTR_GET_CONTEXT_FD_ARR)) {
+		int *fd_array;
+		int fd_count;
+
+		fd_count = uverbs_attr_ptr_get_array_size(
+			attrs, UVERBS_ATTR_GET_CONTEXT_FD_ARR, sizeof(int));
+		if (fd_count < 0)
+			return fd_count;
+
+		fd_array = uverbs_attr_get_alloced_ptr(
+			attrs, UVERBS_ATTR_GET_CONTEXT_FD_ARR);
+		ret = ib_get_ucaps(fd_array, fd_count, &enabled_caps);
+		if (ret)
+			return ret;
+	}
+
 	ret = uverbs_copy_to(attrs, UVERBS_ATTR_GET_CONTEXT_NUM_COMP_VECTORS,
 			     &num_comp, sizeof(num_comp));
 	if (IS_UVERBS_COPY_ERR(ret))
@@ -282,6 +300,7 @@ static int UVERBS_HANDLER(UVERBS_METHOD_GET_CONTEXT)(
 	ret = ib_alloc_ucontext(attrs);
 	if (ret)
 		return ret;
+	attrs->context->enabled_caps = enabled_caps;
 	ret = ib_init_ucontext(attrs);
 	if (ret) {
 		rdma_restrack_put(&attrs->context->res);

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.43.0

