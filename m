Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981583;
	b=tXuEcyOMPxxscrtCREBoiTez2RUVN7Ry//MCgEF5ke2KHyBB+DHEfpmAu1CYs6hKx0uK
	 kFclw9aQO5Vj2y65ulobm8//7ENcaTdy8XialC5na62xLRPcsN40MnShBVhIbihI4FP7H
	 VCL2cqAkK3HuGH1pR8R+elkwwp7rrF6p0dbVLJGtwcI4f89LQ2iHRTzuR/4+7IKeKrELG
	 GPrN93xilltDalYk4ZQh4GfwpR1kP7b8pfFg9WTANBgBV3LjGwdJCGpmwCeNzuIdhHB2B
	 oVtRuUpqbF9X906WQaZSm23PEVjkJOvJM9bg8LI48iE4HroewATGsjr4mFPcry4lk0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SDgSiUlIzzP9RVY/jNukEP98U9CWXkVjZhbSM4jacvQ=;
	b=0AIrZ8yXlFNIlYO5DFwMG7nqxQnfw79IKDy9CXyUPrjQ7YGUC9BRllv9Q3aR6UOKQp4O
	 CiCailbd5dw7KwNKEcMgNRbeAxGY1KH9tKCRfxTN7N6ytHc//ae4FIoS9ZclBKYodTcNZ
	 9vWom0a2ZCru5pqnMP8x/wFFt0nsJCgVpPphagHPn77WqeZPmezCfmi2FT0Y4gziRjZto
	 T/pzmoVIYXkqU4TWMuJCQ4zw7pZKAvct14mZDvXZQf/u9BT6XAKV6wAtwSUeU8tx7sdCZ
	 QaH/GZJ6yNYeMPBcswgNnHfmqrMa0+eTCxkqNV8xJX5evq88taZbuUX5EzEHQF/Lz6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PbRohkFU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB880606A31A;
	Tue, 22 Dec 2026 23:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PbRohkFU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C4381F000D9;
	Tue, 22 Dec 2026 23:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981583;
	bh=SDgSiUlIzzP9RVY/jNukEP98U9CWXkVjZhbSM4jacvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PbRohkFUI/wYPjGjXyYMJIKi0wFmZfDLNXO7rzkFOSZLzVPWEjNlqldXfrwmRARId
	 83SgLQmk9R4t3uTTC3T9ghcv8PzJ7T/fxhgmJLmPBbi2n2mRzUvtakVwztEp1WOJ6a
	 GyiStCTAa/idHUyTnIUyirsoBvC1M8f/nTdZ2u/cUshULaAG9/Jr0skZk5a2QX8YTV
	 6i2vpVrRR8s8rvN/hc/FM7x9VYDwcpPDMObHqwBHAUaUF3fY6IlpnEJt8OK7dG1Zus
	 p5miWxASGiJAKXh50Xj2a3ZeS3nci5q3+gQyCRUxb5NK73sZ6NrbFxU4JTwHDLaq4Q
	 ZMHtg1O1qpO+Q==
Message-ID: <sashiko-outbox-285137@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/mana_ib: Support atomic operations on
 user RC QPs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhiyue Qiu" <zhiyueqiu@microsoft.com>
Cc: =?utf-8?b?bGludXgtcmRtYUB2Z2VyLmtlcm5lbC5vcmc=?= <linux-rdma@vger.kernel.org>,
 =?utf-8?b?bGludXgtaHlwZXJ2QHZnZXIua2VybmVsLm9yZw==?= <linux-hyperv@vger.kernel.org>
In-Reply-To: <DS4PR21MB590949A0FE97331F96D7DF6FBE58A@DS4PR21MB5909.namprd21.prod.outlook.com>
References: <DS4PR21MB590949A0FE97331F96D7DF6FBE58A@DS4PR21MB5909.namprd21.prod.outlook.com>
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
Date: Tue, 22 Dec 2026 23:19:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] RDMA/mana_ib: mana_ib_query_device() advertises
  IB_ATOMIC_GLOB globally
- [Medium] RDMA/mana_ib: mana_ib_create_rc_qp() forwards DARQ flag
  without cap check
- [Medium] RDMA/mana_ib: missing pci_enable_atomic_ops_to_root() for
  PCIe PF atomics
--

commit 471bc43564dd42d4c73f5c71d94f50719e54e052
Author: Zhiyue Qiu <zhiyueqiu@microsoft.com>

RDMA/mana_ib: Support atomic operations on user RC QPs

This patch enables 64-bit atomic operations on user RC QPs by advertising
MANA_IB_UCNTX_ATOMIC_ENABLED in the ucontext response, reporting
IB_ATOMIC_GLOB in mana_ib_query_device(), and forwarding the
MANA_IB_RC_QP_DARQ creation flag to firmware as MANA_RC_FLAG_DARQ.

> diff --git a/drivers/infiniband/hw/mana/main.c b/drivers/infiniband/hw/ma=
na/main.c
> index 75403e6bdfcb6..146b599fd588f 100644
> --- a/drivers/infiniband/hw/mana/main.c
> +++ b/drivers/infiniband/hw/mana/main.c

[ ... ]

> @@ -651,7 +653,8 @@ int mana_ib_query_device(struct ib_device *ibdev, str=
uct ib_device_attr *props,
>  	props->max_qp_rd_atom =3D dev->adapter_caps.max_inbound_read_limit;
>  	props->max_res_rd_atom =3D props->max_qp_rd_atom * props->max_qp;
>  	props->max_qp_init_rd_atom =3D dev->adapter_caps.max_outbound_read_limi=
t;
> -	props->atomic_cap =3D IB_ATOMIC_NONE;
> +	props->atomic_cap =3D (dev->adapter_caps.feature_flags & MANA_IB_FEATUR=
E_ATOMIC_ENABLED) ?
> +			    IB_ATOMIC_GLOB : IB_ATOMIC_NONE;
>  	props->masked_atomic_cap =3D IB_ATOMIC_NONE;
>  	props->max_ah =3D INT_MAX;
>  	props->max_pkeys =3D 1;

[Severity: Medium]
Should mana_ib_query_device() advertise IB_ATOMIC_GLOB globally when kernel
RC QPs and older userspace providers do not support atomics?

RDMA core caches props->atomic_cap in ibdev->attrs for both kernel ULPs and
userspace via copy_query_dev_fields().  Kernel RC QPs do not allocate a DARQ
or set MANA_RC_FLAG_DARQ, and mana_ib_post_sq() rejects atomic WRs with
-EOPNOTSUPP.

Older libmana providers that ignore MANA_IB_UCNTX_ATOMIC_ENABLED also never
set up a DARQ or post atomic WRs, yet ibv_query_device() will now report
IBV_ATOMIC_GLOB to applications.

In addition, mana_ib_gd_modify_qp() forwards attr->qp_access_flags directly
to firmware without checking whether the QP was created with
MANA_RC_FLAG_DARQ.

[Severity: Medium]
Does mana_ib or mana_gd_probe() need to call pci_enable_atomic_ops_to_root()
before advertising IB_ATOMIC_GLOB on PF devices?

The PCI core does not enable PCI_EXP_DEVCTL2_ATOMIC_REQ during enumeration,
and neither drivers/net/ethernet/microsoft/mana/gdma_pci.c nor mana_ib calls
pci_enable_atomic_ops_to_root(pdev, PCI_EXP_DEVCAP2_ATOMIC_COMP64) on PF
endpoints.

On bare-metal Linux PF deployments (and SR-IOV VFs backed by a Linux PF),
this can trigger PCIe Unsupported Request or fatal AER errors if firmware
issues 64-bit AtomicOps over an unverified path, or leave atomics unusable
if firmware expects PCI_EXP_DEVCTL2_ATOMIC_REQ to be set.

[ ... ]

> diff --git a/drivers/infiniband/hw/mana/qp.c b/drivers/infiniband/hw/mana=
/qp.c
> index ae61bc3883e5f..b42fb546fa36a 100644
> --- a/drivers/infiniband/hw/mana/qp.c
> +++ b/drivers/infiniband/hw/mana/qp.c
> @@ -622,7 +622,8 @@ static int mana_ib_create_rc_qp(struct ib_qp *ibqp, s=
truct ib_pd *ibpd,
>  	doorbell =3D mana_ucontext->doorbell;
>  	flags =3D MANA_RC_FLAG_NO_MMQ;
>  	err =3D ib_copy_validate_udata_in_cm(udata, ucmd, queue_size,
> -					   MANA_IB_RC_QP_FIXED_WQE | MANA_IB_RC_MMQ_CREATE);
> +					   MANA_IB_RC_QP_FIXED_WQE | MANA_IB_RC_MMQ_CREATE |
> +					   MANA_IB_RC_QP_DARQ);
>  	if (err)
>  		return err;
> =20
> @@ -656,6 +657,9 @@ static int mana_ib_create_rc_qp(struct ib_qp *ibqp, s=
truct ib_pd *ibpd,
>  		qp->rc_qp.wqe_size_in_bu =3D wqe_size / GDMA_WQE_BU_SIZE;
>  	}
> =20
> +	if (ucmd.comp_mask & MANA_IB_RC_QP_DARQ)
> +		flags |=3D MANA_RC_FLAG_DARQ;
> +
>  	err =3D mana_ib_gd_create_rc_qp(mdev, qp, attr, doorbell, flags, &resp.=
ece_options);
>  	if (err) {
>  		ibdev_err(&mdev->ib_dev, "Failed to create rc qp  %d\n", err);

[Severity: Medium]
Can mana_ib_create_rc_qp() forward MANA_RC_FLAG_DARQ to firmware even when
MANA_IB_FEATURE_ATOMIC_ENABLED is not supported?

Unlike mana_ib_alloc_ucontext(), which gates MANA_IB_UCNTX_ATOMIC_ENABLED on
mdev->adapter_caps.feature_flags & MANA_IB_FEATURE_ATOMIC_ENABLED,
mana_ib_create_rc_qp() unconditionally accepts MANA_IB_RC_QP_DARQ and sets
MANA_RC_FLAG_DARQ.

On adapters without atomic support, an unprivileged caller can pin queue DMA
regions and pass an unsupported flag bit to firmware, risking silent ignore
or a late RPC failure with ibdev_err() log spam.  MANA_IB_RC_QP_DARQ should
only be allowed in comp_mask when MANA_IB_FEATURE_ATOMIC_ENABLED is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/DS4PR21MB590949A0FE=
97331F96D7DF6FBE58A@DS4PR21MB5909.namprd21.prod.outlook.com?part=3D1
