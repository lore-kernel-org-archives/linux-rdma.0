Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798289787;
	b=fB4b058iieHrspKjyCilB+E7CPlm8keFqi8dz1g8wl1VnBES+yFOk5a/sV93AHVataQ7
	 f78LtdQZtrDoGxljFcVzxguqFQHJfqQcjzyvfYWmpTEudZTlCXzgdLgaJ2/tojAFBBqYC
	 ywhwA5WWuImRt3W6KuAAPDa0iiBDgWwMLAHly58p7gRW6y4TdH0W2LSEYCacsYhE10NkZ
	 xWZu6uBcD8NGeCgm64O6Ax5qwB8vb57sk8aQI2cDxHMtpDrkJRTsk16BfqQHQHCX5fwPf
	 pHmREoRdWewInVe1AbZiVOAFkQ4XBjvCYxKZOBpiW/WLlul09TLGJyW+UjERS3csBYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798289787;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=52tHU8J14Pc2kO/lgi9MegbCv6557mdI6zIPMZ1tQcc=;
	b=ymYw4hoNlrg5NpH1jqzHApsXq1Vxhrrq+BuYBskuOl2uNIdjDsfxjuVR7Lu57wr58mBf
	 +382PXXZYiQ8TEM8qZ/gbtWaeVLrrgBr7u6uyM1vIiLCaKjK6iCZ1lYxVXRQy35bLpqDg
	 BfxuJ5AS32clW4S9u1QQ2K/BAuGPVGTFuqSBkJsg2raC6FXnStaT7Eb6XnXb67Ne9GvWQ
	 D9E0eqBzTsJ9vB0OFkQ9F34qNaMhkOqrtDVVtBnsjq6uuZLK50Zwjcpri+05pmBwtDFQC
	 jrXbxoDzeODlRm79JqdyXoaW/q7r4zPQ2OrMvOLyL/cNv+nYbkaPhBtdK0/xa6ZEWww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U67yorlH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE13606A31F
	for <linux-rdma@vger.kernel.org>; Sat, 26 Dec 2026 12:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U67yorlH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798289786;
	b=Vi1Z3wS9kBSk2QA0CD18BSBJM/NnxqYWxh3iue4k9qRTeiRDOPwneTqy+KsQMBCV68EJ
	 TEk915pwRucnVcsDS/KLkXIN5HfiHx5sFFK+tbqjCMOcIc4yxFTMxG9FnwwJ0Uo5C1elS
	 j49T5a9qxcnuhuh09tUXp3IgTAQ/fSinzvhGkAOFZHnMu7T9zg2fdoJRZMOQ7F9tJFThN
	 8d6HLy+itt2Aq5DxJX857LSwh+ib2Ce83/HB8NPqUN50OrsVEj8gEpNVFPNk7fR0LBZyg
	 Qi1JipsCh30pc6UH75p8OjT86RFHlj2mgNHC+15+CbZSQJqy+auUBz2HoBfqXyDugcg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798289786;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=52tHU8J14Pc2kO/lgi9MegbCv6557mdI6zIPMZ1tQcc=;
	b=WS5fxf1XkcCvFoVzPTWQH7JA2Zm61y6qiGnuLY7StuqFfTGjhsvekY0WU5g96elBoF2v
	 TbTGci3J07H0THJ02Z3XOSpNODI1QTMlRud12IjSrexYPUpjEcpRek5equV+Chmy/68Fa
	 9LhRKKO/+RG6yQl/WtUqa3DJkoW6X+dzA4htcLdIfpoLL+xFtVy1BYGwyTT2OUjSpw1BG
	 +ZEQvOAsSIUAawPJHEbvvQfYlC5MpCrJ3tAvi6Px3FYtWxhhnmsFHAI/XZkqJ6MLaYl2O
	 joJNAr1xpLb5ThNBLT5CrhOpybj7HZYyZRt4rIDHrVFAKJh7OVn37k12v9ZhJL6xIBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE8E31F000D9;
	Sat, 26 Dec 2026 12:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798289786;
	bh=52tHU8J14Pc2kO/lgi9MegbCv6557mdI6zIPMZ1tQcc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=U67yorlHBLq8B4E1NMyuK1XqBVYaNXf6X+G6G1dBHI+hku184/QJxckCBEUX8u1IO
	 Zp2PyOevjaz+2evVl/1y8wFUF0TSChd01/P37ezEMCPWYAwmuZ1n/KkEbENfdlwZpF
	 /1g0iQ5QDGtI1ySMDqvu7EPVuq7AhiZ+idAaeZTnajEDRMAKBYV1iKMPJcoK2lzypt
	 LJeNdZGUKvjGZOe6RQ0hVUZUf1MBF68wrdZs3+bLEaRZSPwB8R7j9B/E2mnMFGUwA6
	 Qq7U00JH/F6Kko1U/ZhQ0iUWauMRPBdxAqH/+1e1/IiT/Us2FiedZbx7UYqPDaogxE
	 coNjRLTvDLwCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B4C357CC6;
	Sat, 26 Dec 2026 12:56:25 +0000 (UTC)
From: Vangelis Tasoulas via B4 Relay <devnull+vangelis.tasoulas.net@kernel.org>
Subject: [PATCH v3 0/2] RDMA/rxe: Fix send-queue completion error statuses
Date: Sat, 26 Dec 2026 14:56:06 +0200
Message-Id: <20261226-b4-rxe-send-queue-errors-v3-0-9ea40b0f9b97@tasoulas.net>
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
X-B4-Tracking: v=1; b=H4sIAGa5L2sC/42NQQ6CMBBFr0K6dgyMaIkr72FYtHQqTUyrM0Awp
 He3cgKX7yX//U0JcSBR12pTTEuQkGKB06FSw2jigyC4wgprvDSILdgWeCUQig7eM80ExJxYYPC
 dts51lrRXZf5i8mHd0/e+8BhkSvzZnxb82T+iC0INjdeEqN25teY2GUnz08gx0qT6nPMX/lyws
 8MAAAA=
X-Change-ID: 20261224-b4-rxe-send-queue-errors-cf87bdd8be7f
To: Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Leon Romanovsky <leon@kernel.org>, Bob Pearson <rpearsonhpe@gmail.com>
Cc: linux-rdma@vger.kernel.org, Vangelis Tasoulas <vangelis@meta.com>, 
 Wei Lin Guay <wguay@meta.com>, Dag Moxnes <dagmoxnes@meta.com>, 
 Vangelis Tasoulas <vangelis@tasoulas.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3575;
 i=vangelis@tasoulas.net; s=DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF;
 h=from:subject:message-id;
 bh=s/UjdAWKyaeWj9iSP2whAVOiug4LES5UCyenem9CelM=;
 b=owEBbQGS/pANAwAKARVCOlepmNphAcsmYgBrL7l2PljEmCAGpRT7irp9XFwT7m7NAJv+PLBjA
 gQkPUsg1+GJATMEAAEKAB0WIQR8geq5m2E+AMjp+NsVQjpXqZjaYQUCay+5dgAKCRAVQjpXqZja
 YTtlB/48ZAvY3mpdrlhgaQTrw2HzW7fezohCVoqVEa5/hZtQaPKVXm6svCkKoLVUC4ZLKjRula1
 2XExYMAlwZwg9FWRfQPyK7IxlvN1N2wP5SsdbvqFgjRLm84PYlyckq4GzXn1PP3XbaWCN4l4Ka5
 Xp1jcBYnc64DCSZkGA0PoEzviQyhj55N/fKJHeS3dYyBkwx3dmTSq61DvfEK+kG2GhSM+lhLPmU
 raPyxVF+81Z+37L9b8MEKO3RURmuc0Nfst9HI7jv6P/Z+hTPVt/fT9uj5uAWwLkXm4IU74qx06W
 Xd8QZd2GxdfsfTLepNMR/TnEwHvk7K75SPd/bgWKYTDuClXa
X-Developer-Key: i=vangelis@tasoulas.net; a=openpgp;
 fpr=DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF
X-Endpoint-Received: by B4 Relay for
 vangelis@tasoulas.net/DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF with
 auth_id=1991
X-Original-From: Vangelis Tasoulas <vangelis@tasoulas.net>
Reply-To: vangelis@tasoulas.net

This series fixes two send-queue completion behaviors in rdma_rxe to
match the IBTA spec.

The flush fix is a prerequisite for the two status fix: the send-queue
flush completed every drained WQE with IB_WC_WR_FLUSH_ERR, including the
WQE the error occurred in, overwriting the status rxe_requester() had
assigned it. It now keeps that WQE's own status and flushes all other
uncompleted WQEs (C9-209, C10-160.2.1/Table 95).

With that in place: return -EFAULT for an invalid MR lookup in
copy_data(), so the request path completes the work request with a
Local Protection Error (IB_WC_LOC_PROT_ERR) instead of a
Local QP Operation Error (IB_WC_LOC_QP_OP_ERR) (11.6.2, Table 83).

Sashiko-bot flagged patch 1 in v1 and v2 in this series and questioned
if the status of the errored WQE can follow IB_WC_WR_FLUSH_ERR
completions of WQEs posted before it. The IBTA spec allows this
behavior:
- C9-209: "For locally detected transport errors that are detected
  during transmission of request packets, a CA shall stop transmission
  for the affected QP, shall store the state associated with the error
  until any previous incomplete WQEs are completed, and finally complete
  the affected WQE". C9-209 asks for stopping of transmission and
  completion ordering requirements - it does not require the completed
  WQEs preceding the errored WQE to complete successfully.
- Table 95 (C10-160.2.1): "other WQEs: Work Request Flushed Error
  completion". This is not limited to the WQEs following the failing
  one.
- C10-142: "In the case of local send queue errors, any and all Work
  Requests on the Send Queue in which the error occurred are completed
  in error".

To: Zhu Yanjun <zyjzyj2000@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
To: Leon Romanovsky <leon@kernel.org>
To: Bob Pearson <rpearsonhpe@gmail.com>
Cc: linux-rdma@vger.kernel.org
Cc: Vangelis Tasoulas <vangelis@meta.com>
Cc: Wei Lin Guay <wguay@meta.com>
Cc: Dag Moxnes <dagmoxnes@meta.com>
Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>

Changes in v3:
- Patch 1: read wqe->status with READ_ONCE(); explain why WQEs posted
  before the failing one are flushed as well.
- Patch 2: no changes.
- Patch 3: dropped, to be sent separately.
- Link to v2: https://lore.kernel.org/linux-rdma/20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net/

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
Vangelis Tasoulas (2):
      RDMA/rxe: Respect WC statuses when flushing SEND WQEs
      RDMA/rxe: Return -EFAULT for an invalid MR lookup in copy_data()

 drivers/infiniband/sw/rxe/rxe_comp.c | 41 +++++++++++++++++++++++++++++++-----
 drivers/infiniband/sw/rxe/rxe_mr.c   |  9 ++++++--
 2 files changed, 43 insertions(+), 7 deletions(-)
---
base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
change-id: 20261224-b4-rxe-send-queue-errors-cf87bdd8be7f

Best regards,
--  
Vangelis Tasoulas <vangelis@tasoulas.net>


