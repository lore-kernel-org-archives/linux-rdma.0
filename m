Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535519;
	b=BxZqEzd1PtUnWeWwd96n/+i7U+E7VlBg67TXEzhfR0AdxcheHOlcXWwya+EgAo212Ld6
	 fCDllKQ4z72RgM2JeE7Jgzg8GV3JPAZ26wgBySqKs1BjRlEujy6v6rHzYHMDJPYgiN2si
	 IFEaNWPQK3IsOkVH/jfeeNjbwvBqelgoH2hh/pOIm6oxEhgyCPPzQ+uo8tslYhHPFdVlt
	 KE8USLmRIlB4W4GW0ZQTRECg6iP6s9tHyuBYtoqvbBOOeAH+ZH+zpZsxFvLJZUawwoEWz
	 mZS1iXsv64LV4FrP650eFlY5lKxafKsbbclQrjL87YjARAjJG2UehUlh0MiTYVBb8UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V/80YojFYK0c744mRqRM7LbMq+V3km5ugZYCWB96GvM=;
	b=ZBNZdH/5AelMbWviBxx0HTNSTMEodvQxb7EX9h6xKrJtrgv6BD5lhu3yviPcgkaDCbBI
	 Hte2DF22Px4qNouY9s4uNV8brf6SXH6KpDZgpdzCFGKCr1xFJQVxGg/f4/TpmGVpvZwqp
	 Dk238DLn+CiyFIbOaHaj7m5MVH0pPzrJet30d8sB1GYONRjkelusFJhfdjHOD6Z/os8NY
	 Ofnnh4xwiTNOKdwyAlfiuHvF75xckaNtbBQc63QF76y+adQzR0tc/2Kv3riX/jzvHAWyY
	 7p42QpD0Mr8fadAec+OlrVQL8w53kIY19bviZLtnBhyAsnZK7NVr+ZcsANdmJw3efYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WnmTdqME;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835FA606A69A
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 19:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WnmTdqME
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 051441F000DC;
	Thu, 17 Dec 2026 19:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535519;
	bh=V/80YojFYK0c744mRqRM7LbMq+V3km5ugZYCWB96GvM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WnmTdqMEu1o0WmmVlk01QVpUE3dPT9/ba1jQO1JSGOTthj98EO3f7uiivIYwxgqGx
	 SdTwMgMMelDpl/bZYrYt1WuzfkvP203qcmV6mkfU6m4+RdCIUa9ShfMCTY295UVyBL
	 RjiqmIWbM9w5ifvxV0aKybaX0QO5cMPPhpBY7Amcx4Bt2UiWOF73yrXwkWvuOIRCZ2
	 ySb715188BdN14XteTA7sGu8cxlbM9ch8JCZyU0Fnt1DdWWW3UITVH//09AowFfUr1
	 TH+V+95cuq68fX2iIcyCcfRDlshBM+xs1tGiMyPo+FPSGvj7me2wHcFaV5LXk85UX9
	 uLAapOEIVnwIw==
Message-ID: <sashiko-outbox-276046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v4 10/14] RDMA/core: create a queue pair ready
 to send
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Davis" <eric.davis@broadcom.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217-uet-ib-core-v4-10-e4e3e9075b44@broadcom.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
 <20261217-uet-ib-core-v4-10-e4e3e9075b44@broadcom.com>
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
Date: Thu, 17 Dec 2026 19:25:18 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] RDMA/uverbs: modify_qp() rejects IB_QP_CUR_STATE for
  IB_QPT_RU QPs
- [Medium] RDMA/core: create-to-RTS lacks driver opt-in and succeeds on
  qedr iWARP
- [Low] RDMA/uverbs: unvalidated dest reserved fields in
  create_qp_attr_set()
- [Low] RDMA/uverbs: wrong errno for unknown attr_mask bits on RU QPs
--

commit 6a8466418692dbacf1a5afa44c88877546f8cf47
Author: Eric Davis <eric.davis@broadcom.com>

RDMA/core: create a queue pair ready to send

This commit adds an optional UVERBS_ATTR_CREATE_QP_ATTR attribute to
UVERBS_METHOD_QP_CREATE so a queue pair can be created directly in RTS by
applying the supplied attributes through ib_modify_qp_with_udata().  It also
restricts IB_QPT_RU queue pairs to QP_ATTR_RU_MASK and binds auto-mode
counters on the RST-to-RTS transition.

> diff --git a/drivers/infiniband/core/uverbs_cmd.c b/drivers/infiniband/co=
re/uverbs_cmd.c
> index a00a584006e48..09d421309bf15 100644
> --- a/drivers/infiniband/core/uverbs_cmd.c
> +++ b/drivers/infiniband/core/uverbs_cmd.c

[ ... ]

> @@ -1923,6 +1923,12 @@ static int modify_qp(struct uverbs_attr_bundle *at=
trs,
>  		goto out;
>  	}
> =20
> +	if (qp->qp_type =3D=3D IB_QPT_RU &&
> +	    (cmd->base.attr_mask & ~QP_ATTR_RU_MASK)) {
> +		ret =3D -EINVAL;
> +		goto release_qp;
> +	}

[Severity: Medium]
Should modify_qp() allow IB_QP_CUR_STATE for IB_QPT_RU queue pairs?

QP_ATTR_RU_MASK omits IB_QP_CUR_STATE, so any post-creation ibv_modify_qp()
passing IB_QP_CUR_STATE on an IB_QPT_RU QP is rejected with -EINVAL here
before reaching the driver.  IB_QP_CUR_STATE is a state-transition
precondition rather than a connection attribute, and create_qp_attr_set()
already rejects it explicitly at creation time, so allowing IB_QP_CUR_STATE
in modify_qp() would keep creation validation intact while letting drivers
support state-guarded modifies.

> diff --git a/drivers/infiniband/core/uverbs_std_types_qp.c b/drivers/infi=
niband/core/uverbs_std_types_qp.c
> index 30fc20fb251fd..17c082828b696 100644
> --- a/drivers/infiniband/core/uverbs_std_types_qp.c
> +++ b/drivers/infiniband/core/uverbs_std_types_qp.c
> @@ -79,6 +79,62 @@ static void set_caps(struct ib_qp_init_attr *attr,
>  	}
>  }
> =20
> +/* The attributes the QP would be modified with via modify_qp calls. Use=
d for
> + * implementations that support having QPs be in RTS immediately after QP
> + * creation. These attributes arrive in the same format the modify comma=
nd
> + * uses so that converter serves both, and they are applied as that modi=
fy
> + * to RTS, once the QP exists.
> + */
> +static int create_qp_attr_set(struct uverbs_attr_bundle *attrs,
> +			      struct ib_device *device,
> +			      struct ib_qp_init_attr *attr,
> +			      struct ib_qp_attr *qp_attr, u32 *mask)
> +{

[ ... ]

> +	if (uqpa.reserved || uqpa.base.reserved[0] || uqpa.base.reserved[1])
> +		return -EINVAL;

[Severity: Low]
Should this also verify that uqpa.base.dest.reserved and
uqpa.base.alt_dest.reserved are zero?

Neither create_qp_attr_set() nor copy_ah_attr_from_uverbs() checks the
reserved field inside struct ib_uverbs_qp_dest.  Allowing non-zero values
through the new UVERBS_ATTR_CREATE_QP_ATTR attribute makes it harder to
repurpose those bytes later without risking breaking existing callers.

> +
> +	/* a QP being created has no current state to name */
> +	if ((uqpa.base.attr_mask & IB_QP_CUR_STATE) ||
> +	    (attr->qp_type =3D=3D IB_QPT_RU &&
> +	     (uqpa.base.attr_mask & ~QP_ATTR_RU_MASK)) ||
> +	    ((uqpa.base.attr_mask & IB_QP_STATE) &&
> +	     uqpa.base.qp_state !=3D IB_QPS_RTS))
> +		return -EINVAL;

[Severity: Low]
Does checking ~QP_ATTR_RU_MASK before ib_uverbs_copy_qp_attr() return the
wrong errno for unknown attr_mask bits on IB_QPT_RU QPs?

ib_uverbs_copy_qp_attr() returns -EOPNOTSUPP for bits outside
(IB_QP_ATTR_STANDARD_BITS | IB_QP_RATE_LIMIT), matching
ib_uverbs_ex_modify_qp().  Running the QP_ATTR_RU_MASK check first causes
unknown or future extension bits on IB_QPT_RU to fail with -EINVAL instead.

[ ... ]

> @@ -264,6 +327,21 @@ static int UVERBS_HANDLER(UVERBS_METHOD_QP_CREATE)(
>  	obj->uevent.uobject.object =3D qp;
>  	uverbs_finalize_uobj_create(attrs, UVERBS_ATTR_CREATE_QP_HANDLE);
> =20
> +	/* Given the attributes, the QP is ready to send once created. They
> +	 * are applied as the modify to RTS they stand in for, so the modify's
> +	 * checks run, and the driver refuses it for a QP type it can't do
> +	 * this for. A failure here destroys the QP.
> +	 */
> +	if (uverbs_attr_is_valid(attrs, UVERBS_ATTR_CREATE_QP_ATTR)) {
> +		qp_attr.qp_state =3D IB_QPS_RTS;
> +		/* the driver's data was for create, there is none for this */
> +		ret =3D ib_modify_qp_with_udata(qp, &qp_attr,
> +					      qp_attr_mask | IB_QP_STATE,
> +					      uverbs_get_cleared_udata(attrs));
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Can calling ib_modify_qp_with_udata() for RST-to-RTS without a driver opt-in
incorrectly succeed on drivers that do not check ib_modify_qp_is_ok()?

qedr_modify_qp() only calls ib_modify_qp_is_ok() for RoCE devices.  On a
qedr iWARP device, creating a QP with UVERBS_ATTR_CREATE_QP_ATTR (without
IB_QP_AV or IB_QP_PATH_MTU) calls qed_rdma_modify_qp() ->
qed_iwarp_modify_qp():

drivers/net/ethernet/qlogic/qed/qed_iwarp.c:qed_iwarp_modify_qp() {
	...
	case QED_IWARP_QP_STATE_IDLE:
		switch (new_state) {
		case QED_IWARP_QP_STATE_RTS:
			qp->iwarp_state =3D QED_IWARP_QP_STATE_RTS;
			break;
	...
}

This returns 0 without updating firmware, so UVERBS_METHOD_QP_CREATE
succeeds with a QP whose driver state is IB_QPS_RTS despite having no
connection and still being IDLE in firmware.  A later transition such as
IB_QPS_SQD will then issue an IWARP_MODIFY_QP_STATE_CLOSING firmware ramrod
on the unconnected QP.

mana_ib_gd_modify_qp() also skips ib_modify_qp_is_ok() and forwards
RST-to-RTS requests without IB_QP_AV directly to GDMA firmware.  Gating
create-to-RTS on an explicit driver opt-in would avoid relying on every
driver's modify_qp callback to reject RST-to-RTS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-uet-ib-cor=
e-v4-0-e4e3e9075b44@broadcom.com?part=3D10
