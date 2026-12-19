Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681592;
	b=46dmTjC0SJVdSIx8B47446VnEiWGX6WuGvlWMaZWVwwDhl1vjI5COpvroJqcd3feNe/E
	 Hb2AycbvBD20TmPUGqE2hfLBwQDHV5zDzqrhyXy4fjY6cgTy7OUEOiTrriJgWnrZjUD0b
	 4ILRz8sab3C6Y4+b4LRnBK/WwjQ8W/BMxMcwB1fy+T8cfH9y666C1FCT22ANvLNvb1YPq
	 ih+goTVEzdSPyJ5w0zmrjghsUaB50YKwMaNV3ZVOhPslrI4hicEjo+/sNW6Z4R8BS7FEs
	 62gbMjsr/9n9X7UdBvAs5GIp9OWCOVBNHP8uRfUUvDWpNfZmJ+60xdApY6Ykk18OX1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681592;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VsQssM5dmVYhwwO2lE3BGUGmz8yBd5RxL0FuLFoaYbk=;
	b=l0n30HW2F2iWIu0NF4/aygE1+HBNNYYF6ZDpc+j1q75EXTFmftu4eEjXMw11V71hguSa
	 coPSMYWXL2fKonVIjjDaIMMf/i9sILqCUEscqHkQoO5aq7e9MWFvAYSx/5DmIXKzEEQ5f
	 LWksIWW2WH0DmBoslvNUX7xQOUbYyVTMWJmBB1xRGYlc310lKjYhqMcWrrw+hIm2svulj
	 TetzTH+mXSja64giChp84mhI/9tKm11u55gHD3yBFM+oPDYr048QwPEz1/Ax17h6xiv/4
	 ZXUk14kT2MytJsxDJqpwx1DYEhWFvv41TTNkR8630SAPmZMqHoMS34wAHA8ZzQSitCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdKMbK0u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12591606A332
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 11:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdKMbK0u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDD881F000D9;
	Sat, 19 Dec 2026 11:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681591;
	bh=VsQssM5dmVYhwwO2lE3BGUGmz8yBd5RxL0FuLFoaYbk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EdKMbK0uJnmvtM603DUMTFioNLf3xw/7J6KDium/oyL7PBCScPT9sESsaosJkj2Dh
	 y+2XoZhJcC62DSo4ibcoUZ08tw8B9zpB62sUR9u4grYR1z9cV4EYuTnheQQjA868ZB
	 qf8Cc+qy8dO9cfC1BFBASYsTb722PupqBe14WQrsWkZeFXGGyS18Ob61vVt1HFrTVi
	 olHIc5hl6DWX5IYk7JFoHl4uJtQwIvdKs+5YricQBg2tPWKv/AMBrtmBKGoRH5nCcm
	 OFihPZQ0wpRhESiNbevEtCTmpHJOkRQQpcv+/6dPu/14hc6IhNsUs4MP2S7Gby6TjD
	 QJ0Ic0HhRG5bg==
Message-ID: <sashiko-outbox-279427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v2] RDMA/bnxt_re: Don't sleep in the UD QP
 stall workaround
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261219114343.1551469-1-sashal@kernel.org>
References: <20261219114343.1551469-1-sashal@kernel.org>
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
Date: Sat, 19 Dec 2026 11:59:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/bnxt_re: TOCTOU race on qp state in
  bnxt_re_ud_qp_hw_stall_work()
--

commit 109e45e74e3fc442bce068051dcfea97cb4008dc
Author: Sasha Levin <sashal@kernel.org>

RDMA/bnxt_re: Don't sleep in the UD QP stall workaround

This commit moves the pre-P5 UD/GSI QP stall workaround out of
bnxt_re_post_send() into a per-QP work item, serialised with
bnxt_re_modify_qp() via a new per-QP mutex and cancelled on QP destroy.

> diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniban=
d/hw/bnxt_re/ib_verbs.c
> index 92d8995b58952..1f165c56d5623 100644
> --- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
> +++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
[ ... ]
> @@ -2441,6 +2446,25 @@ static int bnxt_re_modify_shadow_qp(struct bnxt_re=
_dev *rdev,
>  	return rc;
>  }
> =20
> +static void bnxt_re_ud_qp_hw_stall_work(struct work_struct *work)
> +{
> +	struct bnxt_re_qp *qp =3D container_of(work, struct bnxt_re_qp,
> +					     hw_stall_work);
> +	struct bnxt_re_dev *rdev =3D qp->rdev;
> +
> +	guard(mutex)(&qp->modify_lock);
> +	if (qp->qplib_qp.cur_qp_state !=3D CMDQ_MODIFY_QP_NEW_STATE_RTS ||
> +	    qp->qplib_qp.state !=3D CMDQ_MODIFY_QP_NEW_STATE_RTS)
> +		return;
> +
> +	qp->qplib_qp.modify_flags =3D CMDQ_MODIFY_QP_MODIFY_MASK_STATE;
> +	qp->qplib_qp.ext_modify_flags =3D 0;
> +	if (bnxt_qplib_modify_qp(&rdev->qplib_res, &qp->qplib_qp))
> +		return;
> +	if (qp->ib_qp.qp_type =3D=3D IB_QPT_GSI && rdev->gsi_ctx.gsi_sqp)
> +		bnxt_re_modify_shadow_qp(rdev, qp, IB_QP_STATE);
> +}
> +
>  static bool bnxt_re_is_modify_ok(enum ib_qp_attr_mask ext_mask,
>  				 enum ib_qp_type type, enum ib_qp_state cur,
>  				 enum ib_qp_state next)

[Severity: Medium]
Can an asynchronous QP error race with the qp->qplib_qp.state check here
and corrupt qp->qplib_qp.cur_qp_state?

qp->modify_lock only serialises against bnxt_re_modify_qp().  The CREQ
tasklet and CQ polling paths write qp->state =3D CMDQ_MODIFY_QP_NEW_STATE_E=
RR
in bnxt_qplib_mark_qp_error() without taking qp->modify_lock, so qp->state
can change to ERR after the check passes:

CPU0 (kworker)                    CPU1 (CREQ tasklet)
bnxt_re_ud_qp_hw_stall_work()
  guard(mutex)(&qp->modify_lock)
  check qp->state =3D=3D RTS
  bnxt_qplib_modify_qp()
    bnxt_qplib_rcfw_send_message()
                                  bnxt_qplib_process_qp_event()
                                    bnxt_qplib_mark_qp_error()
                                      qp->state =3D ERR
    qp->cur_qp_state =3D qp->state  <-- cur_qp_state becomes ERR

Normally bnxt_qplib_mark_qp_error() leaves cur_qp_state at RTS so callers
such as ib_mad_error_handler() can recover from SQE back to RTS via
ib_modify_qp().  Once cur_qp_state is overwritten with ERR,
ib_modify_qp_is_ok() rejects that recovery transition with -EINVAL.

If qp->state flips to ERR before bnxt_qplib_modify_qp() builds the command,
it also sends an unsolicited ERR transition to firmware instead of
skipping.  If it flips before bnxt_re_modify_shadow_qp(), gsi_sqp is
transitioned to ERR without being added to a CQ flush list.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219114343.1551=
469-1-sashal@kernel.org?part=3D1
