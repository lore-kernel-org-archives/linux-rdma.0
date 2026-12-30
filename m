Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642781;
	b=5dUNaTwFWcflBjj+qVqLg4ikKWFUhpCJFt+3+TW3YzP5FmJXibgkpvOQCZhrR+6byShT
	 LTl+yLOzj+AA+fVgZA7SLVfU1Vt39b8pUFMmu95pBeSSgLwPQvTlsGdjQsc32LxWQB+4F
	 o+7JRsfGh/YpftwEflWYtlWHAHEB3vkZyQ8ijpTmMFOsH3xjeLN1lmtbBdvnXFR+RLgT7
	 LzXu8bq01Kyzu8yJFneX1GUQax7OTbP719NjAcOUYrjM578Hgt5sCA+h2VJfaCfmgiA4e
	 7UbsOfxM4eYKHNZf16g5wYmm3EifiPlCS5fsJQOt3GdnQkXpp2k2Sl7WeKyFsQEoVaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g2A+Wj8OTTn7HSkIu4OtBTS5f4TTp/SY09uNvZXb4QE=;
	b=DXHFl9EMm9F74R8m9ZQFDjctkGTDxvGF+TaLIvYoI8Cy6pFALhFraRu2Lu3g2uEPLj38
	 rg/kIknve67AJ/YZuSAF/KMJ/n4KoCYtLw+J1RYMKv0MDjRafDNfuDIRAy23fceRTCfPt
	 J3qVKxI7C+ZS+xxTAKcKd7IHRjidc2NmqJkJnS4WtWRjNi27APWa/Pj5QtfDHBARfkTAA
	 +dpLjv6vDVHut4beXiKbXJaDabMmvRU9oMnmq+x9/H3MucOunaFAuwKHudp6L96//KnlH
	 n9WvZt0kkGfrf4gzBNbugWAFDj+F7E+T3LzZiThfUoZ0SsuBc4ezslauMsxbMjiSgyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3sOCRWP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E741606A68B
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 14:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3sOCRWP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28CD61F000E4;
	Wed, 30 Dec 2026 14:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798642781;
	bh=g2A+Wj8OTTn7HSkIu4OtBTS5f4TTp/SY09uNvZXb4QE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J3sOCRWPJyyg69fALothhkCRRGlY5T/AnnXWv5NQBqmL1D4cNQEBKOLV3gikscuLx
	 e5mRl6KdmfOdr/DHP7zdBCX+3HLo8aC42iTJirjm72kMfCGDKQ70DkqQWPHVEIOV7S
	 EHW4qAsOEA1SVuZu+LqBfPtfPjQ0B3EFx7a4gGymBN8YrBAZTGKCwx3ExqpOUqyNNQ
	 8pLCYwS0dajVabVlR2rFPw+mCmlbgjw9Q0rOKj8h4ollQNwzHWbFPHbjxSpn/35C3G
	 EB5EdP17jRMJjnJW1yuEpdnGbVNatsdHuNddy7qxPRBLVa95ym1oHLxs2fa8F2Ot5N
	 +LROFXD/f3UZg==
Message-ID: <sashiko-outbox-292959@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v2] RDMA/siw: Associate QP and CEP under the
 QP state lock in siw_connect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shahak Morag" <smorag@akamai.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261230-siw-cep-v2-1-71bd2b28c509@akamai.com>
References: <20261230-siw-cep-v2-1-71bd2b28c509@akamai.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 14:59:40 +0000

> From: Arad Cohen <arcohen@akamai.com>
>=20
> siw_connect() sets qp->cep and drops it on its error path without
> qp->state_lock, racing with modify_qp() to ERROR, so the cep reference
> can be put twice.
>=20
> An unprivileged user who controls the TCP peer can hit this by resetting
> the connection while another thread moves the QP to ERROR:
>=20
>   BUG: KASAN: slab-use-after-free in siw_cep_set_inuse+0x2a4/0x310
>   Read of size 4 at addr ffff8880027c6028 by task kworker/u16:0/13
>   CPU: 3 UID: 0 PID: 13 Comm: kworker/u16:0 Not tainted 7.4.0-next-202612=
21 #3 PREEMPT(lazy)
>   Workqueue: siw_cm_wq siw_cm_work_handler
>   Call Trace:
>    siw_cep_set_inuse+0x2a4/0x310
> [ ... ]
>=20
> Fixes: 6c52fdc244b5 ("rdma/siw: connection management")
> Signed-off-by: Arad Cohen <arcohen@akamai.com>
> Co-developed-by: Shahak Morag <smorag@akamai.com>
> Signed-off-by: Shahak Morag <smorag@akamai.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-siw-cep-v2=
-1-71bd2b28c509@akamai.com?part=3D1
