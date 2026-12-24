Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798135418;
	b=OLmgz+eOhuh0JI4f6bY6IEsLXeTCGBUpGIp6N6hU/kEEvNGKGb8Q//sSqme8GSE0jjTZ
	 +mGNhPzsYh4H3PWzQhB8tFXBM+xtezLbosB1TqRY8HxpX9dnsxcIuMP8VXoD9VmZEH75U
	 SIvny/gnT5H7tAyW2XuRnC7haY54UHX6Wp0W6MPm1dgrp9fjqNtMTEtAiaQDarV9FuXB8
	 1BryUJaQTVg6jIcRJMC8zquxl+83grDRyfmsfSH3irZjkk71sSxCkEPHRdKvRs+QS2IP6
	 MP6ILo6WRwfA7mU55cGLHe9FKG1FzBH+25B9MkgQbhS1NWLJg5cpffyCB3InYibP7Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135418;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wex7P3tg0LKLc5cEb7u03PAiHOa9f8I/jfNR4HHpVcQ=;
	b=V5kQamGNn6YgbuLBrHuIQiZc9Mu7hEoFGpVr2tSxQDP5b8iLJjUyHoeTnLrZ4LyxTlqH
	 RJNsmgOp/UPKXZZ2Vn4tzhm/zRCnOOT7nuvgVf7bNAMobAlOV9WDz/IwqrUyDdiNHL+R9
	 VCAf2uRF9cN/ifW9+2UdSBKTiMZo281uX6fGCalu/LdgmFzumS16Ln9VIIfbCWQPwUvIl
	 t8ImXsyhRRHbkEOafr97cYzG3vBATr/qjzZb5NYCfqxqEFIxosODwLhlSvVi2JW+Wcsn5
	 6xKuZCNUvX10TyVqpQytuvt9MhrZu8RH0oZrRAyqPG1AAml5hEjKDR9CpgXpgRseUWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3bvrmhh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A755606A326
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 18:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3bvrmhh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798135418;
	b=Oogs8kLkMK7tFXRv0vhH1lvaNwqRsJ+vVFQmns97euozK35M5Dkz7/jyv783jLL4wxFf
	 1HlfFTMVHUqZMwQTTv1RBl8FaYr3f8XFoRCaFFk2JY6Oee3lR/jbJB5r7Q2jkqLfw+stL
	 uUtKrWiSXUKiWJaeAmC/4ON762oCfV7pgQuQolAbELII11koRlFPXNRqtkI7sKVZ+kQ4a
	 nlzXtzvtx10mF4u3eBVVE8HN3CkMCzIOU+348+T3ivmChqkomFM2L3kvTugvEtts052lM
	 6x0mllSE1Otm6SLYjWyGyYSOeA0o1N2j4ECQ7xNja8Ovj0em1IhKQ/w8DhF921ne+0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135418;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wex7P3tg0LKLc5cEb7u03PAiHOa9f8I/jfNR4HHpVcQ=;
	b=NFspKw8HrB5r4LaWcf43Eugkdxw8Th0DpkGudkJ98PJwFxd+KJ0AGjkTBwIKauJasm2z
	 PjnQcsV+fv/7oXtobNc7KJHMU8AHElCi2EA0yODMsNr9nqyaxCoHZDs+raHhqySi8TH6r
	 3/fDzEMJ5MDdhY/irG1KUQ8oQUB/9ML+wGDyZSuD8RJmx8QAnN6DoTv23X0LYRLXCM8KX
	 CyDBol93+bky3md3PhQM9jjK0IMKIqoezJuSASd3mrcE5u+HNi9qdCfgJhzL5vKx1+GcY
	 lMdF4/e5nXNj0b/YvborFCuiltuAAb5TMGr/Evs1hCf4RpTfyWVDRIaTOVVKLga/Tig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B93101F000DB;
	Thu, 24 Dec 2026 18:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798135418;
	bh=wex7P3tg0LKLc5cEb7u03PAiHOa9f8I/jfNR4HHpVcQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I3bvrmhhHPtgCyfvPVE1dCMDA/HGTYYIXhq0D7Ek4jy0VHLju5kuptt0cjVRXAmvD
	 oofe8An7/RKLwRXv4vnz/hfBK0ve45EaB2iu0Z1dQv1gBYW9++6I4MGtNd2otROSMK
	 MbnfcCTUwIMCfN6l8V21BKEZSXJ4kw2yanCfOiPScwmzs4U+OX4p1BoDPBsWrWlrPp
	 AuLhcl1txke6XF/VSIvFLK5m2fLtZP3kxKMRIGDLIXcQaUBGFOsM+KSCMZX5RS+EBW
	 khkaYK9w2qtyZuh4lEdFY0RZPBhNogA5Koflw5yzz/0Fwg4DIsmYqX5u5URpAWEYiP
	 kZYFjbj9tl2Zw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4405B57661;
	Thu, 24 Dec 2026 18:03:37 +0000 (UTC)
From: Vangelis Tasoulas via B4 Relay <devnull+vangelis.tasoulas.net@kernel.org>
Date: Thu, 24 Dec 2026 20:03:15 +0200
Subject: [PATCH v2 2/3] RDMA/rxe: Return -EFAULT for an invalid MR lookup
 in copy_data()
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
Message-Id: <20261224-b4-rxe-send-queue-errors-v2-2-1f7e227d54ba@tasoulas.net>
References: <20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net>
In-Reply-To: <20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net>
To: Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Leon Romanovsky <leon@kernel.org>, Bob Pearson <rpearsonhpe@gmail.com>
Cc: linux-rdma@vger.kernel.org, Vangelis Tasoulas <vangelis@meta.com>, 
 Wei Lin Guay <wguay@meta.com>, Dag Moxnes <dagmoxnes@meta.com>, 
 Vangelis Tasoulas <vangelis@tasoulas.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1692;
 i=vangelis@tasoulas.net; s=DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF;
 h=from:subject:message-id;
 bh=7JbXpj43f31NG3j5bG7VDdnSy0Iu+/EEmXgOmYqJVHY=;
 b=owEBbQGS/pANAwAKARVCOlepmNphAcsmYgBrLV52KJWPnonElf9XW5KAAHDJVPONIUcq4tvCv
 5NdOKfFDpGJATMEAAEKAB0WIQR8geq5m2E+AMjp+NsVQjpXqZjaYQUCay1edgAKCRAVQjpXqZja
 YbCtB/9sfjTmhJIR7BpdvI9tijp/EHMKFclYibMe1KOIdrmCMLthNAggyfOw+IoSQCUrnWO3FqA
 yjWTkZ6TU+Q5aLJKoi0is9A3ahiOxgV9SLuc5nDpISJkS/AqpcaYIxvzt7uPeBMW2tYWw2SP/Yp
 GIlPFaMH90GZfuUDl+t39GpsNSAge0WAV7tlkQER7/gOKeus5NCt3Q+Y58a50TLsCOoYD6/c4xi
 T1bzQjC3Gm+0bjieLuEnV2zqeTW/pFdQcZWcQ2bnAsE9nBZXL8lEXmZNVdsCCkHhh7HSE7DNVH8
 pOZwfSzm9+NJkyX53Q9CVNmmqTKErUvOqK2SJRSSpjxC5mFu
X-Developer-Key: i=vangelis@tasoulas.net; a=openpgp;
 fpr=DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF
X-Endpoint-Received: by B4 Relay for
 vangelis@tasoulas.net/DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF with
 auth_id=1991
X-Original-From: Vangelis Tasoulas <vangelis@tasoulas.net>
Reply-To: vangelis@tasoulas.net
Content-Transfer-Encoding: 7bit

From: Vangelis Tasoulas <vangelis@tasoulas.net>

An lkey that does not reference a memory region valid for the
operation is a Local Protection Error (IBTA spec 11.6.2), and
must be completed with IB_WC_LOC_PROT_ERR. rxe_requester()
already handles this by expecting finish_packet() to return
-EFAULT, but copy_data() returns -EINVAL for an invalid MR
lookup. This sets the WQE error status to IB_WC_LOC_QP_OP_ERR
instead of the expected IB_WC_LOC_PROT_ERR.

Fixes: c1a411268a4b ("RDMA/rxe: Move local ops to subroutine")
Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>

---
Changes in v2:
- Add 'Fixes: c1a411268a4b' in the commit message.

v1: https://lore.kernel.org/linux-rdma/20261219190033.1659786-3-vangelis@tasoulas.net/
---
 drivers/infiniband/sw/rxe/rxe_mr.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_mr.c b/drivers/infiniband/sw/rxe/rxe_mr.c
index 4b111aad4f4d..f84a1a27a9eb 100644
--- a/drivers/infiniband/sw/rxe/rxe_mr.c
+++ b/drivers/infiniband/sw/rxe/rxe_mr.c
@@ -442,7 +442,12 @@ int copy_data(
 	if (sge->length && (offset < sge->length)) {
 		mr = lookup_mr(pd, access, sge->lkey, RXE_LOOKUP_LOCAL);
 		if (!mr) {
-			err = -EINVAL;
+			/* IBTA spec 11.6.2: an lkey that does not reference a
+			 * memory region valid for the operation is a local
+			 * protection error; rxe_requester() maps -EFAULT to
+			 * IB_WC_LOC_PROT_ERR.
+			 */
+			err = -EFAULT;
 			goto err1;
 		}
 	}
@@ -468,7 +473,7 @@ int copy_data(
 				mr = lookup_mr(pd, access, sge->lkey,
 					       RXE_LOOKUP_LOCAL);
 				if (!mr) {
-					err = -EINVAL;
+					err = -EFAULT;
 					goto err1;
 				}
 			} else {

-- 
2.43.0


