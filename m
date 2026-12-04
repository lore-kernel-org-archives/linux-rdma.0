Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.2.5.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380423;
	b=csCpRWeQB6UKUyXU8nS4d3cvDAC3dGOI40KOQLgwBRwLnv3DAIFw3vqKbumYMIW50pCu
	 tp91Tm57i67TS2b8zt3vQn+41AoTeImTtjMlhIyAQJjxjjBqkh7sUgRnepQZ9I+D5MfhQ
	 PXNe7nJR0YYeayuhoN9UxgHgE+MNkkFUsx0J3mrBFlLToqKf6QoSlmZ9srOs/c0lOtc8y
	 yyA1td6X/aFeI7d18V8ung365c3X9PaZnr3TMxNJ1/PNnpIh/7cMi0g3osZUUCWcBdHM2
	 WqpbAM7AIEnElg9+twDO8Gx521kDEE2fLpbMGtRqeUCJqBENh480K9y0EdTcElZ2rQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380423;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8hHRUDsr3MaIYpb38pIX3Cq51HUGlrau8OJ5g0epL+I=;
	b=NY8PIRCoPmTm44I+j0DELhUOsaX5Q7ONWTIv457LCqeGh+k1L2YHfXmJHKsKN1hUAusx
	 iO8pYa11XCXjmgknR0rb9FdoM+jglYh5QqFMVZCQsi+scESSIXIPA0sFPqjqPH9ZlM2Tg
	 mvLjOCbCFlqYNCLgVf2Iyx9ZjzVIWQrwswIz6fj7H7HmXSXS+J7zOUqcfhzXv2BX019ND
	 A5K339bOroYD/HOPEov5JZ4dAAM4eOIYULmuf4nkbuSPWv33ys581bW1PnK4eMU1+C/Gr
	 icsRAVFPeldp20ByMP2pxqNnYTlqu+f23DUb401J4zhjLKBzOXnK3xS5A0dXMhb/FaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=student.uni-tuebingen.de;
	spf=pass smtp.mailfrom=student.uni-tuebingen.de;
	dkim=pass header.d=uni-tuebingen.de header.i=@uni-tuebingen.de header.a=rsa-sha256 header.s=20211202prod header.b=RRm5mIAg;
	arc=none smtp.remote-ip=134.2.5.213
Received: from mx03.uni-tuebingen.de (mx03.uni-tuebingen.de [134.2.5.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E97606A32D
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 10:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E97606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=student.uni-tuebingen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=student.uni-tuebingen.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uni-tuebingen.de header.i=@uni-tuebingen.de header.a=rsa-sha256 header.s=20211202prod header.b=RRm5mIAg
Received: from localhost.localdomain (unknown [IPv6:2001:7c0:30c0:d701::af3])
	by mx03.uni-tuebingen.de (Postfix) with ESMTPSA id 35BBC20B3B09;
	Fri,  4 Dec 2026 11:33:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx03.uni-tuebingen.de 35BBC20B3B09
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uni-tuebingen.de;
	s=20211202prod; t=1796380421;
	bh=8hHRUDsr3MaIYpb38pIX3Cq51HUGlrau8OJ5g0epL+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=RRm5mIAg60mONpdu99Uf+JM2/Bbi1vX8MYLk8dDmLcoWUqmgmC3q3YH2/549IRG6J
	 jgp3XQVNvHf/jB7aGV1APCVIOnVahMdq9zGiPph+3wfcv8e6EDv7ptoSxZbhhlWsU+
	 AjWoj2w7ay6ekuRe1tlNY5KTRSpQ4NgPeUn3Kv8Ast0O57pBHEet9fBmBwcBUwnjeG
	 tUVVRF3lmH8PnPmuk3BXbzTwDiu/E8KVGVQaqSjXSxN9sXj+LcyInTYRmcGt2YKZaA
	 DazTG0KA1q2KwQD8r91eF/plsGDHbyMp38fj5mKhlt0wAb003C9fh3aWAxfplxujf3
	 QO1q6DH+b578Q==
From: Dezhen Lu <dezhen.lu@student.uni-tuebingen.de>
To: linux-rdma@vger.kernel.org
Cc: Jason Gunthorpe <jgg@nvidia.com>,
	Vlad Dumitrescu <vdumitrescu@nvidia.com>
Subject: [PATCH rdma-core 1/2] rdma_topo: Report a CX DMA function that has no NIC function
Date: Fri,  4 Dec 2026 11:31:23 +0100
Message-ID: <20261204103124.55569-2-dezhen.lu@student.uni-tuebingen.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261204103124.55569-1-dezhen.lu@student.uni-tuebingen.de>
References: <20261204103124.55569-1-dezhen.lu@student.uni-tuebingen.de>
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

vpd_v3s is built from every function that has a V3 UUID, so the set for
the DMA function's UUID always contains the DMA function itself and the
"does not have a matching NIC function" check can never trigger. If no
NIC function has the same UUID, NVCX_DMA_Complex gets no NIC function
and topology, check, setpci-acs and write-grub-acs fail with
"IndexError: list index out of range".

Remove the DMA function from the set before checking it.

Fixes: be213be4b32d ("kernel-boot: Add rdma_topo tool")
Assisted-by: Claude:claude-sonnet-5-5 <noreply@anthropic.com>
Signed-off-by: Dezhen Lu <dezhen.lu@student.uni-tuebingen.de>
---
 kernel-boot/rdma_topo | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/kernel-boot/rdma_topo b/kernel-boot/rdma_topo
index 3b2ffa55..293b4d2a 100755
--- a/kernel-boot/rdma_topo
+++ b/kernel-boot/rdma_topo
@@ -1285,9 +1285,10 @@ class PCITopo(object):
         if not cx_dma.vpd_v3:
             raise TopoUnexpectedError(f"CX DMA function {cx_dma} does not have a VPD V3 UUID")
 
-        # The DMA and NIC functions are matched using the UUID from the VPD
-        cx_fns = self.vpd_v3s.get(cx_dma.vpd_v3)
-        if cx_fns is None:
+        # The DMA and NIC functions are matched using the UUID from the VPD. The
+        # functions with this UUID include the DMA function itself.
+        cx_fns = self.vpd_v3s[cx_dma.vpd_v3] - {cx_dma}
+        if not cx_fns:
             raise TopoUnexpectedError(
                 f"CX DMA function {cx_dma} does not have a matching NIC function, V3 UUID matching failed"
             )
-- 
2.50.1 (Apple Git-155)

