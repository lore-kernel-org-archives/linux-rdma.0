Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548800;
	b=cclem0Rck/PT/h+/8x7Lzeuaz0XlhcHUpas/nnhFGvDyWbr6Dik2GhLA9Erm5HyKstGp
	 7wRhwqypJRqCxMN/bFl5WUycbdzhyoSnxK1F3reIPeGSHbSijR/PYeU3g3Ia+dwmH2uOg
	 CnCg4a+9T8qt/KepdwUZFhixbNxntJA+QT1ZkN0agVjLQ88tQSTHq3PyCFdYK7hCG8el4
	 1F0JK8XQiZp8tlylez049lvtGNgCPSDjCXwqGrO/JWGALAVnFmvMpaTY7eocs6A2FDpqu
	 vVzYjRQ2UnhLhjAQKFAKTuB/U70gFcd8BSqG/V2PYFX3p2aMCkDQrogf9iumoMhw3fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548800;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bReo1yoR2RHe5ux7T4ohE+F3Gsnve6CdAmEJQLi2pUc=;
	b=HuSPGQNZagLdyFFyULiKYoOLUzaloPj5CAh7J2yskT8EMXOs3E4lKBKAGX2JKIhVKr9d
	 YwNMo3fLoO1Wbewx3S9qYmEYHRsvPIx1MB03kJET3fGLlfpIMP5wI7PMq34/xhzDcWSnS
	 EUintXcKwhqwSvTJzFBjpxtpNzKhyB3748ODGdHfSeeShSYWMUV6ArH5BcQo2TIZtSorX
	 V31PGllv54vSSDhTBKoAle+ktXhqyrO2B/qsjjOXMmkKxCiXl9aLII3+SNMK3NOzGqqz3
	 a359fapNVu/1C6GGeGZJ5Y0/qiEtv5CbuhiOuWdbSBeUqeyOEpI7ljyZgpx2nABGuVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FU17yvml;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232CF606A31F;
	Tue, 29 Dec 2026 12:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FU17yvml
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798548800;
	b=m2KU2mXBHow2J/deMSCMwVqgQC1UMA9KQ4goljpeXjrBJkikQAJVc/lZv+5n+fYJN2cj
	 m9C43p5PR/vX/l5/noOJHghhuQTOUj+QrQTRPsWmntCkR5t1QLOKdUuqJhOMpnZQD1kk5
	 zYnyTHlqv755V03nvHd5OHev7QFCOXy48OZKimri0zIm3DZhmD3XZ5vRj1sY2jwjsuPLC
	 nYB5e71MgVyGXDugsHzKCkPEwSfbQhlwBSlcgXaTPdiUbwUlQ476NdkbDz1KmiQclvJ3t
	 6HrN4dntZnFbeirAIpVJp7j2WkQvtKtupc7uWQlssBZiNPrRb8l8ACeIIq8xR1XVShA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548800;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bReo1yoR2RHe5ux7T4ohE+F3Gsnve6CdAmEJQLi2pUc=;
	b=QpfpLfZwiWf38rl1v4mFkEoeleKO/VO7WZxUKWG1r399grLhyyYFGRGveeJGycJ1JYvW
	 N+vwvLI3UuMSMHZIWpXRU3DqdG3+cypXHhSdo0Ip6gcpUNJAMunDtyjcU0zmhshlnsLh9
	 YggyWdlyu+y51fUecpgzCIx6U8xDn1MUxMZaN7ol5asX8PIJwtEsGF0sVrrfkcJr1qcqs
	 zAzI340Clcmc4bcCEqIhkuk92+Ekexd1pbK8ug79W+7FN8jU0QO3RWMXtkA7QnCf9q1cI
	 Bh3T98qkvhk9MWOSj/WLki0Apm3Q36wOvldXKseMfPEngk+OPxJsX8f2cPjFv+M8kIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A0421F000D9;
	Tue, 29 Dec 2026 12:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548799;
	bh=bReo1yoR2RHe5ux7T4ohE+F3Gsnve6CdAmEJQLi2pUc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=FU17yvml79OcT0mGHhYnoBTS+Up/lUyJ/UeD3GjndtoCpyHn7I1tGUv8/kDoxS5lC
	 58mRfEk+j7kvzCW1xLV/DSq3ITrEachjgMUKPTiSP2D2H+6HuqcWg/b3RGh5f5VyJK
	 GgnBHor/W6X/9YF5YG6huQWisl9XkY95WTmJKrB97CwsszXtu5pqu3OVnQcPv2CGRo
	 /nLKc2cUa/E1liUevsF0fivwN8C6zLcixhle7zRaxOr8CnJqf0MyW+nA2PP4NzrYKa
	 d9IzPrdAm3u1/Yw0eg3CGKpNbjbTwWQ/bbmlnRwi2qFqTm5eXfBikjbAzLJ/kuUBcX
	 pBW/qfX3N8VFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1990258663;
	Tue, 29 Dec 2026 12:53:19 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:53:19 +0200
Subject: [PATCH rdma-next] RDMA/siw: publish a new QP only after creation
 can no longer fail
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
Message-Id: <20261229-p-04-v1-1-894d9ce281ff@akamai.com>
X-B4-Tracking: v=1; b=H4sIAD6tM2sC/yWMzQqDMBAGX0W+cxd0/cH2VUoPMa66QlNJrAjiu
 xv1OMwwG4J4lYBXssHLokF/LkL2SGAH43ohbSODU64y5pomSguqmJ/G5mUpDSOmk5dO12vzhm+
 /hpysMz63Cv9mFDufG+z7AThEiKpzAAAA
X-Change-ID: 20261228-p-04-6229ac355eb2
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arad Cohen <arcohen@akamai.com>, Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548798; l=3182;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=iSVg2YckSfxE1Nzc5dnUNcu0UxIiVTUnyhc9CRW6qBw=;
 b=Am1c6uZW9G8+nkUvEYzIOdojkDR97WOkBCN/LL8nVXO+/pMz35YGzy+/4ORs15aeRDsNod4p+
 4qt/F/r8UIUD/3AtcU5lYONKS6Jxrg1aG5snbamT6Dpqp7N3/wQrokH
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

siw_create_qp() still inserts the QP into sdev->qp_xa (siw_qp_add())
before it writes the udata response. If that fails (udata->outlen too
small, or ib_respond_udata() faulting), the error path erases the QP
and frees its queues, and the RDMA core kfree()s it, ignoring any
reference taken by QPN meanwhile.

iw_cm_connect() and iw_cm_accept() take such a reference from the user
supplied qp_num, and siw_connect()/siw_accept() store the QP in
cep->qp. A local user can stall the response copy (e.g. on a FUSE page),
connect with the QPN, then let the copy fail; the siw CM work and the
cm_id teardown then use the freed QP.

Only reserve the QPN in siw_qp_add() (xa_alloc() of a NULL entry, which
xa_load() does not return) and store the QP once nothing can fail
anymore. The existing xa_erase() on the error path frees the slot.

Found with an AI-assisted code review.

Fixes: 303ae1cdfdf7 ("rdma/siw: application interface")
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Retested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM): the bug
reproduces without this patch and does not with it.
A reproducer is available to the maintainers on request.
Tested on a KASAN kernel in QEMU (siw on a dummy netdev) with the
reproducer; not tested on real hardware.
---
 drivers/infiniband/sw/siw/siw_qp.c    | 9 +++++++--
 drivers/infiniband/sw/siw/siw_verbs.c | 7 +++++++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/sw/siw/siw_qp.c b/drivers/infiniband/sw/siw/siw_qp.c
index 31e7a6b4dd03..06177d0911d0 100644
--- a/drivers/infiniband/sw/siw/siw_qp.c
+++ b/drivers/infiniband/sw/siw/siw_qp.c
@@ -1285,10 +1285,15 @@ void siw_rq_flush(struct siw_qp *qp)
 	}
 }
 
+/*
+ * Reserve a QPN for @qp without making the QP visible to siw_qp_id2obj().
+ * siw_create_qp() publishes it with xa_store() once creation can no
+ * longer fail.
+ */
 int siw_qp_add(struct siw_device *sdev, struct siw_qp *qp)
 {
-	int rv = xa_alloc(&sdev->qp_xa, &qp->base_qp.qp_num, qp, xa_limit_32b,
-			  GFP_KERNEL);
+	int rv = xa_alloc(&sdev->qp_xa, &qp->base_qp.qp_num, NULL,
+			  xa_limit_32b, GFP_KERNEL);
 
 	if (!rv) {
 		kref_init(&qp->ref);
diff --git a/drivers/infiniband/sw/siw/siw_verbs.c b/drivers/infiniband/sw/siw/siw_verbs.c
index b1776dca5078..0dbc40408173 100644
--- a/drivers/infiniband/sw/siw/siw_verbs.c
+++ b/drivers/infiniband/sw/siw/siw_verbs.c
@@ -489,6 +489,13 @@ int siw_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attrs,
 	list_add_tail(&qp->devq, &sdev->qp_list);
 	spin_unlock_irqrestore(&sdev->lock, flags);
 
+	/*
+	 * Publish the QP only now: once a QPN lookup (iWARP CM connect or
+	 * accept) can take a reference, creation must not fail anymore.
+	 * The slot was reserved by siw_qp_add(), so this cannot fail.
+	 */
+	xa_store(&sdev->qp_xa, qp_id(qp), qp, GFP_KERNEL);
+
 	return 0;
 
 err_out_xa:

---
base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
change-id: 20261228-p-04-6229ac355eb2

Best regards,
--  
Shahak Morag <smorag@akamai.com>


