Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613454;
	b=Au2mplVOYnIUNs8GaLbYLXQG2Ja9xfrwq7xmyzgM/GkXV0PZ5hABcOZmM54VKcoXvn0u
	 j7r8xKEGG+QFo9c9K3RARnJX/uhlsCdJ6/5+mztfNdJr/rXetQoKD/6BvwP5pEFtrrQXF
	 BqPsDVBWE/ajv/f+nxYwYQt3qhpTKZfejjQCSQgYizrzRP1p9GIXLQB0SfNulU1//QV+N
	 BhnHoicIW3ZKe0yO8ynTOpQEqAse8T9sAqXEQP+UAb9rF1NIZKvkyZmkBB4Z6MhJiva3X
	 B2bKz6ljwuyAn6NEl/9H6dEIXvZLEUUaxs+z4zPIuFVvpk8EwBOaxc/S+39Vl9Sl8Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2SkAWKL8WHAJ2CbWh+HeJPwKAfiKrMBD4phikdHdLxs=;
	b=WxOKN45a5gFIzAxpETUcCcC39/MNuGOCRIeEz/NIyh1zB+IOBklKmTZzdsnmNdyzUlmA
	 NVqvXLZOCnAe211MfrChZRzDLPK0R1wdqpYYcyDIvPoem+7Oh1b1EZ3QvnbJhKTGhZhxR
	 jjGWkScUXuowxu8MP/GbMgF6tKmV5ga23MxZI/vm5ZNB2k02lKN5YX9xOU//Zm6NijS2A
	 1kIg2Fk+nGEYneStGiSeQ+hlyj7bcbBPnTxDl8aOYZYVmU440DHYQNv7PDMWo5HSGKhyw
	 RNXqfUGR9Ll40HJL5r/7Nxpybhy/d/nLIvD/zHSMpJuyeNJ7yJLSZ2MVyiBaowKU/EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvlDWzvt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9AFE606A333
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 17:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvlDWzvt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DFD11F000DB;
	Fri, 18 Dec 2026 17:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613454;
	bh=2SkAWKL8WHAJ2CbWh+HeJPwKAfiKrMBD4phikdHdLxs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fvlDWzvtWdnBtZxQ9dDa1uXds6GB2e1m5817I2r7jdCUqTLQqwafpyWmiU6+MaBi5
	 +H/VCdLQKgJB941KQr0z1lOcOOc9n15ZNt7df0VYTBrdmGqZkEsYtmQR8y7t44q1Fd
	 deFTno5d2YzPhyY86Di+aR7Ociy6M3qh5dGtMUywPP0DrpU13x5aLnsU9o7dKZP3sy
	 O8JoFnMH8o8Cp36G4QlVemkgt5abw696Nm6eYaqJ5kHc052tGHFXpi9geSBHXO1Shj
	 Kznqf0h3oXNsGl9uUUIKVah5/GKsxvw7Sht6m7tppdzvYm3nV24pprAaQK1AuHdcSo
	 m33ZsZ02QH+pw==
Message-ID: <sashiko-outbox-278257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/bnxt_re: Don't sleep in the UD QP stall workaround
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218164753.3544136-1-sashal@kernel.org>
References: <20261218164753.3544136-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 17:04:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] RDMA/bnxt_re: hw_stall_work races with concurrent
  bnxt_re_modify_qp()
- [Medium] RDMA/bnxt_re: hw_stall_work races with atomic
  bnxt_qplib_mark_qp_error()
--

commit 06be128e84c0c5678f328dd45fc64ae26edce2e2
Author: Sasha Levin <sashal@kernel.org>

RDMA/bnxt_re: Don't sleep in the UD QP stall workaround

This commit defers the RTS-to-RTS QP modify in the UD QP hardware stall
workaround to a per-QP work item, and cancels that work item when the QP is
destroyed.

> diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniban=
d/hw/bnxt_re/ib_verbs.c
> index 92d8995b58952..8f1499b99687a 100644
> --- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
> +++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c

[ ... ]

> @@ -1930,6 +1931,21 @@ static int bnxt_re_add_unique_gid(struct bnxt_re_d=
ev *rdev)
>  	return rc;
>  }
> =20
> +static void bnxt_re_ud_qp_hw_stall_work(struct work_struct *work)
> +{
> +	struct bnxt_re_qp *qp =3D container_of(work, struct bnxt_re_qp,
> +					     hw_stall_work);
> +	int qp_attr_mask;
> +	struct ib_qp_attr qp_attr;
> +
> +	if (qp->qplib_qp.state !=3D CMDQ_MODIFY_QP_NEW_STATE_RTS)
> +		return;
> +
> +	qp_attr_mask =3D IB_QP_STATE;
> +	qp_attr.qp_state =3D IB_QPS_RTS;
> +	bnxt_re_modify_qp(&qp->ib_qp, &qp_attr, qp_attr_mask, NULL);
> +}
> +
>  int bnxt_re_create_qp(struct ib_qp *ib_qp, struct ib_qp_init_attr *qp_in=
it_attr,
>  		      struct ib_udata *udata)
>  {

[Severity: High]
Can bnxt_re_ud_qp_hw_stall_work() race with a concurrent bnxt_re_modify_qp()
call on the same QP?

Previously the workaround ran synchronously inside bnxt_re_post_send(), so a
caller that quiesced sends before ib_modify_qp() could not overlap with it.
Now hw_stall_work runs on system_percpu_wq without a per-QP lock, and
bnxt_re_modify_qp() does not cancel hw_stall_work:

CPU0 (ib_modify_qp -> RESET)        CPU1 (hw_stall_work)
bnxt_re_modify_qp()                 bnxt_re_ud_qp_hw_stall_work()
                                      state =3D=3D RTS
                                      bnxt_re_modify_qp()
  modify_flags =3D STATE
  state =3D RESET
  bnxt_qplib_clean_qp()
                                      modify_flags =3D 0
                                      cur_qp_state is still RTS
                                      state =3D RTS  <-- clobbers RESET
  bnxt_qplib_modify_qp()
    sends RTS to firmware, returns 0

Because cur_qp_state is only updated after the firmware command completes,
CPU1 passes ib_modify_qp_is_ok() and overwrites qp->qplib_qp.modify_flags a=
nd
qp->qplib_qp.state.  CPU0 then returns 0 to the RESET caller after
bnxt_qplib_clean_qp() resets the ring indices, leaving hardware in RTS.

For IB_QPT_GSI on pre-P5 adapters, the two concurrent calls also race on
rdev->gsi_ctx.gsi_sqp->qplib_qp in bnxt_re_modify_shadow_qp().

[Severity: Medium]
Does the lockless check on qp->qplib_qp.state also race with
bnxt_qplib_mark_qp_error() in atomic context?

On a hardware QP error, bnxt_qplib_process_qp_event() calls
bnxt_qplib_mark_qp_error() under rcfw->tbl_lock and sets qp->state to
CMDQ_MODIFY_QP_NEW_STATE_ERR without updating qp->cur_qp_state:

CPU0 (CREQ QP error)                CPU1 (hw_stall_work)
                                    bnxt_re_ud_qp_hw_stall_work()
                                      state =3D=3D RTS
bnxt_qplib_process_qp_event()
  bnxt_qplib_mark_qp_error()
    qp->state =3D ERR
                                      bnxt_re_modify_qp()
                                        cur_qp_state is still RTS
                                        qp->state =3D RTS  <-- clobbers ERR
  bnxt_re_handle_qp_async_event()
    state !=3D ERR, skips flush list

bnxt_re_handle_qp_async_event() then skips bnxt_qplib_add_flush_qp(), leavi=
ng
pending WQEs unflushed.  Even if the firmware rejects the RTS modify,
qp->qplib_qp.state is left at RTS, so later bnxt_qplib_post_send() calls al=
so
miss the error flush path.

Serializing bnxt_re_modify_qp() with a mutex alone will not close this race
because bnxt_qplib_mark_qp_error() runs in atomic context under spinlocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218164753.3544=
136-1-sashal@kernel.org?part=3D1
