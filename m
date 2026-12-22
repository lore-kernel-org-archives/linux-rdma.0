Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976311;
	b=NoqLnXP9coIN02bAi+c7Lc1FcqMquYVMe0PjbKoEAKI6qLnrAzfm1TaGqOPJjNFLjDEl
	 i8C9BZPmLJ4WWrE0893UIsGx6ZWM22NEU0FKgM3BFv7iXaB1UjU3PFW+KPczReKRF0LUn
	 0IGTOzydpUZRbUZXTWutbKSnEj5OlZhkDu66dHDLuvDyvIC8w1Br788IzG1trkFzBzIdJ
	 Kx+pAqGVoYyA/3MnJt63geozh7gWVzHvNdeHbH4CxxsPAyz2EOCbf8yk9uysnWZ3UWjxG
	 IPW0q4FgKlWClh8Q1Xctlo7T1mX61GoUZxuyN3l0u16Rw5wv39Qg8pucrN7f0/JfQfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yCPlcgiP62VIwwvsly/iCGna9VjN3N/0OjQo0bKgLD8=;
	b=uouZE4h5ujeInTAC4V/SZ+nwbPvqHuBkCx7ZiaUC76W7VpemzBPkkxfbICO8iOzXE6d9
	 iRDBzZXKX46KfJ3N7SUrowkB3U/MIQQg860DorX6PZqtCdiAWxBmYewlRbEbzM7WCybdG
	 YIikkhsI14cmV6WPVn75AXUTHqiM0d7mscZddJaYQ4DMWWnGVUAuFFl5aQD3gs+ISLv0/
	 01Jeb1jI1e2vy1q9BXiPj1z7kMdd79oQx+7hAK3Ln9hldUfZURlXxmg6xeZEngFHgsBPR
	 CXsuW3dE88ayYwMleCH1KThPmWYrMxjVz00G+//3ORNcWBA9WPz231Ee/g9l+oVbRZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kb0/fYTf";
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B36606A333
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 21:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B36606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kb0/fYTf
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8665b03d4b5so1121462a34.0
        for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 13:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976310; x=1798581110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yCPlcgiP62VIwwvsly/iCGna9VjN3N/0OjQo0bKgLD8=;
        b=kb0/fYTfFBnBh9YASljkWtjDgVJ7NuR9bugUiYBe1Xf5vl4/SiEizyRFWi8jZcY4Yl
         YP2CVNuCEmLc2zCKTYUQ1+LP6+QqEZLr+krFANblawpWiAP4GqhEFRLTHVCtGyy6Wkz1
         21t0sJsHEV+US56UAR4A6fMwAqz3ua0StF03bzQg/vEJworqGzvpPR+Q49NuqCoNbjgz
         Mypv0N1iw9ExoLZAJTxNZoRnXC23GGEyQ8dtIjD+Eg2dDMh2004/4pgpTmvDywwhj+YI
         N3uAToWI6mAKFq12/7aQFKDIpcQjOKlSeFVXVbwmqUBRbgxuYYeyZkURiENrVmxBhZ4V
         PrJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976310; x=1798581110;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yCPlcgiP62VIwwvsly/iCGna9VjN3N/0OjQo0bKgLD8=;
        b=LQ64fxeSvBBR//36fWF4E1CD4jV2HLPfDiO2j25W2VVAh9KRvNxfd8QwFsPHCgSSD+
         B+ebvLLaYO2N2dJR+uSsw8zL27j0zcY9ugtcn0Na5lV392gCza+BkKKhMsQBCcPV771R
         KiNu5gcMttVz5WIXOlU53EnKDVGcGKrzxrWFa2pT9gAcHStGOIbJem6d2D67LeYtsE0/
         R+H6P6cZTtPuUvJeDf4a4lTGaHBu5XPY+DQ/duxdJJoRgUa5oqV00gvE9gMdwVgz6BZX
         4mn5VKN6GG7zCu0gNXM5EBQIgowJY24RxbFD0TwLebUDU99IRoZ3khW1d6OzCAaZkdfp
         89qw==
X-Gm-Message-State: AB4q+uGz/wF9ZRa2+OgMSNdb5qfM0TKWC4hbuZwVibFHjObV2i5SZg1z
	nNxm+VVTiJQ8qJH0RfgOtYZf4H/U1Pbq7rMhzjuCrLJuNK5EtnATnOkG
X-Gm-Gg: AZFdTZeVrEPHEkw4gMxgAcnalIPLB/yka6Gj5f7IJf0xL6Q4xdTdD2bOSQmQPIq1Sjx
	lC+jxuUDp2tBcX7Ial5PW7ORRze/zQkbE92xgeajKK/F3LXh11pNwVxVidvrND5flNCwUg1Nsll
	5kThpBKpqPpO5XnCRScn2JyyT6qPYbXox3FR1jEj7nu8o3q4fE8m0sLrvfsVnRe+QQGTo4loFwU
	XvY780oM4NLmA5HukPLrK51AdYWFwlM/EuPNBeu4CHCHf2mEpyKTjCxqAceaggHV5RAhY3RSEj3
	OniwNrv1qiqj9H3t4uTwH6jb2nRcCfpGfgZgwscI3R+IQohvUtc414YLdzLA/XOW+fbPGBovmuK
	1vSgGMu0FAevpFP89psuaE9bPC3QdGbFvMptTbLev7C/Av2cfbJugFAervqShjXJGZ9U9FzZb6s
	QmxC+HvAUAzVR/jHN0cokbv6BVbJ1j7Hei0W5qv7bhO+n5PwsahlgdcQDp6nQcrHr9Y5gETaxKu
	6oT8sm5rzgEMbKPgVxEZUI8niY4ZNZWN9L7hsDyHMElYk9gfomJYoRNV/GunhIOeUfOcOy+hnkj
	gMgk8TI2cd5koO/zBtbsUxJ1yfq3h2/PsqoKKBdwGVt5SYT1LyIGsg+H32ytQekDOLofO+8pBdH
	rnx4LYwNIE8N308RzBy5lbNieDEluDE+HXJ8KMZQ=
X-Received: by 2002:a05:6820:2221:b0:722:d915:6e61 with SMTP id 006d021491bc7-73ac524a3ebmr2056542eaf.25.1797976309727;
        Tue, 22 Dec 2026 13:51:49 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab918sm12340904a34.6.2026.12.22.13.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:51:49 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Jacob Moroni <jmoroni@google.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Mustafa Ismail <mustafa.ismail@intel.com>,
	Shiraz Saleem <shiraz.saleem@intel.com>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] RDMA/irdma: Also close the failed HMC object type on create error
Date: Tue, 22 Dec 2026 21:51:45 +0000
Message-ID: <20261222215145.2691323-1-bailuyao1997@gmail.com>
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

irdma_sc_create_hmc_obj() allocates the backing pages for every new SD
of an object type, marks the SDs valid and then programs them through
the CQP. If that last step fails (no CQP WQE, or the CQP poll times out
or reports an error), the error is returned with the pages still
allocated and the SDs still valid.

irdma_create_hmc_objs() then unwinds with "while (i) { i--; ... }",
which closes only the types before the failing index i, never type i
itself. The error goes up to irdma_ctrl_init_hw(), which never reaches
HMC_OBJS_CREATED, so irdma_ctrl_deinit_hw() skips
irdma_del_hmc_objects() and irdma_del_init_mem() frees the SD table but
not the pages its entries point to. The DMA-coherent backing pages of
the failed type are leaked on every such probe failure.

Close the failed type as well in the unwind loop, so
irdma_sc_del_hmc_obj() releases the SDs it set up.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU without an adapter: a test module calls
irdma_ctrl_init_hw() for a GEN_1 function against a software model of
the CQP registers and makes one "update SDs" command fail. Without this
patch each of 12 failed initialisations leaves between one and nine 2
MiB backing pages allocated, 39 in total. With it none is left.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 44d9e52977a1 ("RDMA/irdma: Implement device initialization definitions")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/infiniband/hw/irdma/hw.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant and checked by a separate AI review pass; I reviewed the
analysis and the change before sending. The test code is not part of
this patch; I can send it if that is useful.

irdma_create_hmc_objs() also returns the result of
irdma_sc_static_hmc_pages_allocated() directly, without closing the
object types it created. That exit is not changed by this patch; I can
send a follow-up for it if that is wanted.

diff --git a/drivers/infiniband/hw/irdma/hw.c b/drivers/infiniband/hw/irdma/hw.c
index 1d57b3c9f490..13ec7ac3676b 100644
--- a/drivers/infiniband/hw/irdma/hw.c
+++ b/drivers/infiniband/hw/irdma/hw.c
@@ -965,14 +965,13 @@ static int irdma_create_hmc_objs(struct irdma_pci_f *rf, bool privileged,
 		return irdma_sc_static_hmc_pages_allocated(dev->cqp, 0, dev->hmc_fn_id,
 							   true, true);
 
-	while (i) {
-		i--;
-		/* destroy the hmc objects of a given type */
+	/* destroy the hmc objects of the failed type and all earlier ones */
+	do {
 		if (dev->hmc_info->hmc_obj[iw_hmc_obj_types[i]].cnt)
 			irdma_close_hmc_objects_type(dev, iw_hmc_obj_types[i],
 						     dev->hmc_info, privileged,
 						     false);
-	}
+	} while (i--);
 
 	return status;
 }

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

