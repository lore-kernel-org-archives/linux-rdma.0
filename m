Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798135418;
	b=J6/09bEy9+FwFeT2EqQbpmBM0bAfptQTwdZ25CAvTCOOLYf4f9OnrglTtPmkbr9qaqe1
	 SrhhrSKh5dSzngB6KUDSAqAxxMqa5ehlX7fOJQ5omf2nC0pa8jQLTYZZSzFJfdmrpTWcl
	 HYgj/kg4ke7dbXZFzMzTrBfJ9+rebKFWNtJdOa0KSLhMhqDC3yK4OWnzHSxHrf5EEzuj1
	 EagVmW1/63yx2q6U7A3JrdAup+hjnNM7rqW/OrJS4kz9cwPEzQwUBYxxarI/C0ydUUr7n
	 ZsX66rJQ1VCTziTNnS3TJ1zaFoggfok/eTH+Jyzapw0USerJ+TI6xOyw+fEtULsQx1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135418;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ljt0v4xl4wnaTrO2HHWrGjfSjReLUg8ikqaRg+pm35w=;
	b=pV7oQqEtWqnWYm3AjlN+n8leed3xIN/HTl3jlubBDsHfiMqNBn1QiTDJdDk+2gH+UgN9
	 chuLtiySr5l1D8mBeshQ1YkkAhT1SKBAmpEbBSnHjlUmyvM+FcVhFn2qzT0u9B2vyKdjw
	 +1PJTmtCBo8B/u9ZWMRKzVh2pLRHIKOK3I6VG2wCSS4A4PAaHcyRgb0NCOT8D/cVLHVno
	 VRWRJvsoMswBscQtcEiP3reFqeBeyigPQ4Yd0y9jYDbNR9hrDA8vPoP5ZHBWReKxeAH8Z
	 mHugj+KGQeQxNhxDAF1TQfalZlt/nf6LJSNNfaFUf587nkVSCAvebqLe4I/Bwg7mC/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWcc8hlQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0E5606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 18:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWcc8hlQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798135418;
	b=ej74cDj2vj5pJwUExZHiT/M2U9hIXAThaf9XL4IcC6AYESYuDjJ26vP9LryPo91Z4gmA
	 csArOAsRVLuF7v7tfDAG/R+hH87Knwqdw66XhmM6kUbVWHm19B5KAHm+kx0ChoW3nlXZr
	 DXao9VGdLqFuXgdcGgwChNoPppUx5ql8MyV6v8dR/iIrK4HsLRlZf9SqKsQqmmo35EXhj
	 CWz/sLMQln+fGGkbZRHv1Cwc8GK6YGbOwYWknKnZlClFH8uSzXEOechgzU83cZMTXrcLS
	 WMYpcFAfLI1n1kCT2snf7bbhaZPwStVpk1q5l5WZHnRc4M8Pf+ZaOxekNVIQX5ZENQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135418;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ljt0v4xl4wnaTrO2HHWrGjfSjReLUg8ikqaRg+pm35w=;
	b=iBgBKunh41FwPdmZsg4vuOr0+2lCegdKAW7nI64NrXqyeL7r47PRcxftUX/KKiAde3lL
	 pfSoHx7vNM+zZ/gfS/sZWPazW0x435Bsx2ep5uJnsILn7DADLfvot9mkMiaR0tyLAjgZS
	 jAJ8XF+zjX1PPGIYNeaJepMr4ufgqJ0Sq41u873gBPPsDwLwcVD8aE8kYf35uHgmC8CFc
	 9NyEothd+eGInLa/reOKl8iVEL1tP6gcXSNDCovoJU5SfvQBMy530fg7n+4YMwNSegVsL
	 nUiaRVbM6Nq6CkanGiwH83q7W4bKqFKQV4wVM3OX1iOo57582iltHYfLP+9cUTVwfTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 669CC1F000D9;
	Thu, 24 Dec 2026 18:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798135417;
	bh=ljt0v4xl4wnaTrO2HHWrGjfSjReLUg8ikqaRg+pm35w=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VWcc8hlQOpS7cvP/eRaZxuvy3dQXIChG5Hnh6Vb/1+rVZjyMlydcco/njyttk2DMa
	 ftinY8MCClVdcUBoZYy3QL0HNp+Ss9NiT1Tnw2lCNpR9KgHMC0WTjek73oRgxd3eIt
	 R1Get1EtAV0fe/fLv2RtFhXm/KidS9e7NNE6dv9wHTdzgnpHSGcItkb+BgIifJ40Fb
	 VQHmU5ziljxr5YZbYZ9e9kkD4O7Qch+RrSf156IZR/5MLAFMtwL2EtXvgQrCV1RaGI
	 82ddHgdxq/zWvQ4k80SjhynSJmOj2VceGNMSIT8g9y6HMbff+0f2fcfQMnwsKP8GX9
	 zh8rQgpgLn3/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7BA257657;
	Thu, 24 Dec 2026 18:03:36 +0000 (UTC)
From: Vangelis Tasoulas via B4 Relay <devnull+vangelis.tasoulas.net@kernel.org>
Subject: [PATCH v2 0/3] RDMA/rxe: Fix send-queue completion error statuses
Date: Thu, 24 Dec 2026 20:03:13 +0200
Message-Id: <20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGFeLWsC/x3MQQqDQAxG4atI1g20QVR6leKi4/yj2YyaoAji3
 R1cfov3TnKYwulbnWTY1XXOBfKqaJj+eQRrLCZ5S/MRqTnUbAfYkSOvGzYwzGZzHlLXhhi7gDZ
 RyRdD0uNZ//rrugHhH2wRagAAAA==
X-Change-ID: 20261224-b4-rxe-send-queue-errors-cf87bdd8be7f
To: Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Leon Romanovsky <leon@kernel.org>, Bob Pearson <rpearsonhpe@gmail.com>
Cc: linux-rdma@vger.kernel.org, Vangelis Tasoulas <vangelis@meta.com>, 
 Wei Lin Guay <wguay@meta.com>, Dag Moxnes <dagmoxnes@meta.com>, 
 Vangelis Tasoulas <vangelis@tasoulas.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2552;
 i=vangelis@tasoulas.net; s=DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF;
 h=from:subject:message-id;
 bh=9TPpgW2Gp7acSfjkhXPfrC9Ayl7ihYztIk7I4Aapfzk=;
 b=owGbwMvMwMUo6mQVvnLGrUTG02pJDNm6cYV396qdXDrxm7hDyZbAi38/aG2pfZJe662dFD8rS
 bXglZlRJ6MxCwMjF4OsmCJLTeOrnbMT7RhOvPxxG2YQKxPIFAYuTgGYSLExB8OEApHdFx9WKqTc
 qfZqqXTcwx5U+S5I7VKk6vdop/jqc56+hQklV29kVWSsOfvRKUjvz4U4gXTJvZ/ebEl5zVJW+/6
 D/ne+uSp77GdJ3eWS/h4Sq/rzm96uhlmv/JgVrjb5B59JttheM3tz6cV1xV9u64Uvr+vnvfK08+
 bD3qym0+ozc8K5k9Pmmfw+9EKWx+j3xIDySOnjv7l+HlJdnS2z3MCjNu7gynT/jsMCHGvPl3T3X
 H7Eukv3d2b9tmf2Xu7Zknen2tjZaXVe6BLY/MsvlV9YR+/wpMsvn+6zzX8jVtFsLrTX7qQy39R/
 LqbluvMC11lpVX2sWx0vkN3UcFwpIWe13hrFueWmOwokAA==
X-Developer-Key: i=vangelis@tasoulas.net; a=openpgp;
 fpr=DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF
X-Endpoint-Received: by B4 Relay for
 vangelis@tasoulas.net/DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF with
 auth_id=1991
X-Original-From: Vangelis Tasoulas <vangelis@tasoulas.net>
Reply-To: vangelis@tasoulas.net

This series fixes three send-queue completion behaviors in rdma_rxe to
match the IBTA spec 11.6.2 and Table 83.

The flush fix is a prerequisite for the two status fixes: the send-queue
flush completed every drained WQE with IB_WC_WR_FLUSH_ERR, including the
WQE the error occurred in, overwriting the status rxe_requester() had
assigned it. It now keeps that WQE's own status and flushes all other
uncompleted WQEs.

With that in place: return -EFAULT for an invalid MR lookup in
copy_data(), so the request path completes the work request with a
Local Protection Error (IB_WC_LOC_PROT_ERR) instead of a
Local QP Operation Error (IB_WC_LOC_QP_OP_ERR); and complete a SEND whose
data segments sum past the port's maximum message size with a
Local Length Error (IB_WC_LOC_LEN_ERR), which rxe_requester() previously
did not detect.

To: Zhu Yanjun <zyjzyj2000@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
To: Leon Romanovsky <leon@kernel.org>
To: Bob Pearson <rpearsonhpe@gmail.com>
Cc: linux-rdma@vger.kernel.org
Cc: Vangelis Tasoulas <vangelis@meta.com>
Cc: Wei Lin Guay <wguay@meta.com>
Cc: Dag Moxnes <dagmoxnes@meta.com>
Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>

Changes in v2:
- Addressed Sashiko review comments from v1
  https://lore.kernel.org/linux-rdma/20261219190033.1659786-1-vangelis@tasoulas.net/
- Patch 1: keep only the first errored WQE's status by adding a
  seen_error latch - only the first errored WQE keeps its status;
  read state with smp_load_acquire(), read status once; Fix the comment.
  Add 'Fixes: 98e891b5e4d9' in the commit message.
- Patch 2: add 'Fixes: c1a411268a4b' in the commit message.
- Patch 3: move the length check after the fence check; gate the
  error check on RC/UC only as required by the IBTA spec; recompute
  the SGE sum in 64 bits and reject dma.resid past the sum.

---
Vangelis Tasoulas (3):
      RDMA/rxe: Respect WC statuses when flushing SEND WQEs
      RDMA/rxe: Return -EFAULT for an invalid MR lookup in copy_data()
      RDMA/rxe: Complete over-length SENDs with IB_WC_LOC_LEN_ERR

 drivers/infiniband/sw/rxe/rxe_comp.c | 37 +++++++++++++++++++++++++++++++-----
 drivers/infiniband/sw/rxe/rxe_mr.c   |  9 +++++++--
 drivers/infiniband/sw/rxe/rxe_req.c  | 31 ++++++++++++++++++++++++++++++
 3 files changed, 70 insertions(+), 7 deletions(-)
---
base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
change-id: 20261224-b4-rxe-send-queue-errors-cf87bdd8be7f

Best regards,
--  
Vangelis Tasoulas <vangelis@tasoulas.net>


