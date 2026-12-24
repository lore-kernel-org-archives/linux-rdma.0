Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137754;
	b=CLnB1hstzsYTYGxCkg6XCdeBdjMKmLNn0Ke1/0gIYY+ryUfN25dzhrsmPltuOoPMDJAW
	 0fnDD0ewp9jkv08WLnQ1zf01NfbH9za77EYVvBOrl0lBb1mOUMYlgCQLdDczu+ZJz7Of9
	 u+oCjzIMRN/ydTAXUeSxIXdK5hVnPll+BDLdAFI+1bF4hYd5zASNxkK/7s1M9x0xAVQlg
	 SJxdToMJ34R95ISUaevqw81xC+QMkdwtP83bx1JGKzl9HzYb+on7S6W4WEJexCladBFeZ
	 v6rKnuAl544y9FPos/KshqgGIkhDQZZshE1AOyz2iGab6qiJeB093iiiSXKEPcogTNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137754;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DrT47ac3g+PenZ1jSzKa2LbtTJ1BoCzUMhE4F9ywUAE=;
	b=g1d66QSAwlkRrLYuJTK3Y3bE2pUqmKkPjVGGTSsEPclV0vmpCzOLyuK8p+tvuai8HClS
	 5Gtmlat94dZsCiP0pQ8Yc7GrkPmf30D6UTdmAzzEppIb0oFs2jZBScMhbCPamArO9yamd
	 ZsimiYJ2Akl9WcUJhU63ziAl8ffDhg7uE9jJGwGi8hpVZjpypP8yFIAln9QKXXcyGBu61
	 SJnDq9gY/1srWVVDJZXOXPWomwDfY+R9TNe602AR1SBKPoRzu5gyohDlQZxHaTu/OmFar
	 VMT1b3a4+koO6O2j/NWnIEqB4aU+A221dOEVzZx5ZAJ+8XsTn66mh7Lx7jHRN7L4LdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiatcTB2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F45F606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 18:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiatcTB2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5BF61F000DA;
	Thu, 24 Dec 2026 18:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798137754;
	bh=DrT47ac3g+PenZ1jSzKa2LbtTJ1BoCzUMhE4F9ywUAE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aiatcTB272xshm8ge4stCC/yTnVvXlIcmUgkFom24Evy/tW2PrtFVRKnP84o1P9q8
	 jI0N4ygdz0TjnYn82vY2jn7LbZdXOI/aqtn/Orz2a1xfrUHHlT7fvAJ+yYKswbYn5h
	 My04j+2vAPJch4F/ehnt/NgEoWht5O+xdrFeDirjMpg61iTbTZIVQpw9fxumSt43eo
	 L992UZ2hj2JZz0VWcSLupnC0B6PTrbxBmlsYJV9fOo0+NkZX50KMev8YNr4CJMvkvu
	 8wHVMY4hj8OP3s09j7w23ACS8yUixNIjAmnI2qxKjj/xATJytYuXDHsdoM+gSjB97e
	 qojGz0vi4+dhQ==
Message-ID: <sashiko-outbox-287598@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] RDMA/rxe: Complete over-length SENDs with
 IB_WC_LOC_LEN_ERR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vangelis Tasoulas" <vangelis@tasoulas.net>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261224-b4-rxe-send-queue-errors-v2-3-1f7e227d54ba@tasoulas.net>
References: <20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net>
 <20261224-b4-rxe-send-queue-errors-v2-3-1f7e227d54ba@tasoulas.net>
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
Date: Thu, 24 Dec 2026 18:42:33 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] RDMA/rxe: rxe_requester() length check breaks ATOMIC_WRITE and
  FLUSH
- [High] RDMA/rxe: rxe_requester() checks stale wqe->dma before
  WR_LOCAL_OP_MASK
- [Medium] RDMA/rxe: IB_SEND_INLINE skips WR_INLINE_MASK check in
  rxe_requester()
- [Low] RDMA/rxe: rxe_requester() re-sums all SGE lengths on every
  packet
--

commit cb3840712ad7e7fc4c3c43b2e7201ababc8f45c1
Author: Vangelis Tasoulas <vangelis@tasoulas.net>

RDMA/rxe: Complete over-length SENDs with IB_WC_LOC_LEN_ERR

This commit adds a 64-bit SGE length summation and message-length check to
rxe_requester() so RC and UC work requests exceeding RXE_PORT_MAX_MSG_SZ
complete with IB_WC_LOC_LEN_ERR, and rejects work requests whose dma.resid
exceeds that sum.

> diff --git a/drivers/infiniband/sw/rxe/rxe_req.c b/drivers/infiniband/sw/=
rxe/rxe_req.c
> index add15708dc29e..692718d590a27 100644
> --- a/drivers/infiniband/sw/rxe/rxe_req.c
> +++ b/drivers/infiniband/sw/rxe/rxe_req.c

[ ... ]

> @@ -787,6 +789,35 @@ int rxe_requester(struct rxe_qp *qp)
>  		goto exit;
>  	}
> =20
> +	/* C10-93: an RC/UC message whose data segment lengths
> +	 * sum past the port maximum is a Local Length Error
> +	 * (11.6.2). UD is exempt (C10-93.1.1). Sum the SGE
> +	 * lengths in 64 bits instead of trusting the derived,
> +	 * 32-bit dma.length. Inline WQEs carry no SGEs, so
> +	 * dma.length is the only total recorded; finish_packet()
> +	 * bounds their payload by max_inline regardless.
> +	 */
> +	length_sum =3D 0;
> +	if (wqe->wr.send_flags & IB_SEND_INLINE)
> +		length_sum =3D wqe->dma.length;

[Severity: Medium]
Should this also require (wqe->mask & WR_INLINE_MASK)?

User QPs skip validate_send_wr() in rxe_post_send(), leaving
wqe->wr.send_flags under userspace control, and finish_packet() only
checks IB_SEND_INLINE and qp->sq.max_inline for RXE_WRITE_OR_SEND_MASK.

Setting IB_SEND_INLINE on a user IB_WR_RDMA_READ WQE therefore bypasses
the 64-bit SGE summation and dma.resid check, allowing crafted WQEs to
evade IB_WC_LOC_LEN_ERR and emit invalid RDMA read requests on the wire.

> +	else
> +		for (i =3D 0; i < wqe->dma.num_sge; i++)
> +			length_sum +=3D wqe->dma.sge[i].length;

[Severity: Low]
Does this loop re-sum the entire SGE array on every packet of a
multi-packet WQE?

req_next_wqe() snapshots the WQE into qp->req.send_wqe once and leaves the
SGE list immutable while qp->req.send_wqe_valid is set, whereas
rxe_requester() runs once per transmitted packet and on every stall wakeup.

Caching the computed sum (or a validated flag cleared alongside
qp->req.send_wqe_valid) would avoid rescanning up to RXE_MAX_SGE entries
per packet.

> +
> +	if (unlikely(wqe->dma.resid > length_sum)) {
> +		rxe_dbg_qp(qp, "invalid dma.resid in send wqe\n");
> +		wqe->status =3D IB_WC_LOC_QP_OP_ERR;
> +		goto err;
> +	}

[Severity: High]
Does this check reject valid IB_WR_ATOMIC_WRITE and IB_WR_FLUSH requests?

Neither opcode sets IB_SEND_INLINE or carries local SGEs describing its
length.  For IB_WR_ATOMIC_WRITE, the 8-byte payload is stored in
wqe->dma.atomic_wr (aliased with wqe->dma.sge[]) and req_next_wqe() forces
wqe->dma.resid to sizeof(u64), so with num_sge =3D=3D 0 length_sum is 0 and
every atomic write fails with IB_WC_LOC_QP_OP_ERR and moves the QP to
IB_QPS_ERR.

Likewise, IB_WR_FLUSH carries no local payload (num_sge =3D=3D 0), while
init_req_packet() encodes the remote flush range length into RETH from
wqe->dma.resid, so any non-zero flush range also fails here with
IB_WC_LOC_QP_OP_ERR.

> +
> +	if ((qp_type(qp) =3D=3D IB_QPT_RC || qp_type(qp) =3D=3D IB_QPT_UC) &&
> +	    unlikely(length_sum > RXE_PORT_MAX_MSG_SZ)) {
> +		rxe_dbg_qp(qp,
> +			   "message length exceeds the port maximum (local length error)\n");
> +		wqe->status =3D IB_WC_LOC_LEN_ERR;
> +		goto err;
> +	}
> +
>  	if (wqe->mask & WR_LOCAL_OP_MASK) {

[Severity: High]
Can running these checks before the WR_LOCAL_OP_MASK dispatch inspect
stale wqe->dma fields from a reused SQ slot?

In init_send_wqe(), local operations (IB_WR_REG_MR, IB_WR_LOCAL_INV,
IB_WR_BIND_MW) return early without clearing wqe->dma.  When a circular SQ
slot previously held an IB_SEND_INLINE WQE with num_sge >=3D 1,
wqe->dma.inline_data (unioned with wqe->dma.sge[]) retains the prior
payload bytes.

Reusing that slot for a local op sums those stale bytes as sge[i].length
and can spuriously fail the local op with IB_WC_LOC_LEN_ERR or
IB_WC_LOC_QP_OP_ERR, putting the QP into IB_QPS_ERR.  Moving the length
checks after the WR_LOCAL_OP_MASK block avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-rxe-sen=
d-queue-errors-v2-0-1f7e227d54ba@tasoulas.net?part=3D3
