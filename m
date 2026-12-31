Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697211;
	b=fk4qFGXOCwCZXHgsPM7ERAztyC76zvjpNFApaZKwvRZzn9KQlyWOwOk2hBOnu9owR+oR
	 eP0boUT1c4RuY9FjaWkgJAipa4NpkoXOSCLzroM4hdGUkNdmFy7Etz1C+BFTfGqDpeMWN
	 j82KlKVMNsSiwFyBHpyyc6kDWkcW7qtkbjMdFMaiHM/i6psBO8z4saQpzOw5jf7gow5Bh
	 GUj7TVxy4/htHacJ8pAJsHnMOrqsngpn7Z/jdFDMrnJG5ZgFNTHKqwGuayfZNq7NkQXFW
	 1P1CGw9Mb416lr8nj5qRDXd6DyPyeC6ZAUlBskUycVHFqVV4K+j1tj67YExNYDrLBaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697211;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=eRF8FH/uOQP2VPu4NzmqHyRFW+Zf5YY0DvJXA+1otTI=;
	b=tJbbLTOoBD5dbsmIE02scXw2fHzEyQfM2O4r4x/ckF4nUurSRjFxdVcbzeKKeo/f5RGj
	 wcDkJSPFAIL+qyQHeJG/rzXcf1Y4hn3IX41sqdDxzsJSM/qM1I7C0UnOOXNkQITAkE3dJ
	 XfVtfQXdc8BqKC0kEQ85/T0NYS6J8OgmOjKsRPVo/qsDYBbgtDFRMz1s4+jvmg5+8PNa+
	 w14WV8Y4fPT6OD2rqNcR2s5X1fZ7d76PYSKGtMwdd6tJERVFEWAOmbnjEv+Wtf4M9ljE/
	 YROm3NcC1JQqxGonIWheedF3Vhmx4DDM+y7ShWGkIdvCqrkTCXxU1+NLbylz97Te7rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=cqT9LABC;
	arc=none smtp.remote-ip=79.135.106.26
Received: from mail-10626.protonmail.ch (mail-10626.protonmail.ch [79.135.106.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618E2606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 06:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 618E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=cqT9LABC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798697208; x=1798956408;
	bh=eRF8FH/uOQP2VPu4NzmqHyRFW+Zf5YY0DvJXA+1otTI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cqT9LABCjQCeTxI5Mc3DSGfNe1Uk0Ni0FyOMAnzto70XAci+6fE9YvwBHUFvitcBh
	 WvomQVSXztMCFz5afjHzri2wfswgpFLleRTmNk4LQTMepSsHtlBbBXHGhBIwMH8F10
	 IH1uMd5IRjO57fWxoaQdrcIV2b0L0VwKxsEafu8kYRz9JlHqm6uIPOXBBLbUcaMyhT
	 BIf5sXfEiuW1xzYUQTO+j2O77X0MeHTZi26OzycKswspCDpAiO81o6aecpdG/qniWf
	 uf+GYaG33hk5O/rR6+fs8a4Bdnawj3j0W983nDM1CP4SW+JSZNqqNag47M//IbRsE4
	 fo0EF21eoubuw==
Date: Thu, 31 Dec 2026 06:06:45 +0000
To: Bernard Metzler <bernard.metzler@linux.dev>
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] RDMA/siw: Keep listener endpoint alive until socket release on errors
Message-ID: <20261231.siw.v4.2.10f3be2b283ad83d@jaeyeong.cc>
In-Reply-To: <20261231.siw.v4.1.d9758d483f75bb2e@jaeyeong.cc>
References: <20261105022253.368316-1-lee@jaeyeong.cc> <850a06b0-d77b-40a2-acb9-4b3f974aa064@linux.dev> <20261231.siw.v4.1.d9758d483f75bb2e@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 483c596c38184e818dde74c42ca6b17b6418b455
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

siw_create_listen() can fail after listen() has started accepting TCP
connections, for example when allocating id->provider_data. Unaccepted
child sockets still inherit the listener endpoint through sk_user_data.

The error path disassociates only the listening socket and drops the
endpoint reference before sock_release() tears down those children.
A child socket callback can then access an endpoint that has already
been freed. Pending ACCEPT work can also run as soon as the endpoint
is marked free.

Release the socket while the listener endpoint is still in use and its
reference is held. Only then mark the endpoint closed and drop its
reference, matching the order in siw_drop_listeners().

Fixes: 6c52fdc244b5 ("rdma/siw: connection management")
Link: https://lore.kernel.org/r/sashiko-outbox-198482@kernel.org
Cc: stable@vger.kernel.org
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
LLM assistance was used for the patch and commit message.

New in v4. This addresses the listener creation error path raised
in the v3 review; the existing Acked-by applies only to patch 1.

The error path was checked by source inspection. The build and SIW
connection tests for the combined series are listed in patch 1.

 drivers/infiniband/sw/siw/siw_cm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/sw/siw/siw_cm.c b/drivers/infiniband/sw/siw=
/siw_cm.c
index effb17bee..c95c6967b 100644
--- a/drivers/infiniband/sw/siw/siw_cm.c
+++ b/drivers/infiniband/sw/siw/siw_cm.c
@@ -1976,11 +1976,13 @@ int siw_create_listen(struct iw_cm_id *id, int back=
log)
 =09if (cep) {
 =09=09siw_free_cm_id(cep);
 =09=09siw_socket_disassoc(s);
+=09}
+=09sock_release(s);
+=09if (cep) {
 =09=09cep->state =3D SIW_EPSTATE_CLOSED;
=20
 =09=09siw_cep_set_free_and_put(cep);
 =09}
-=09sock_release(s);
 =09dev_put(ndev);
=20
 =09return rv;

