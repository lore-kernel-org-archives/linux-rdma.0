Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748926;
	b=M2tJVk4ywxhrMEKxYNLjum5Pp6L2Z5Yu0OhAwppB+/Bb2hMpmDi2NV3E+cMTivbwk0Cb
	 d5yf3w0s0Opqw7elWS5wcGWPU/4LzEKEJ/kVLkVrEkZVXcdDedaP7HfcSjqIt0KyS8HxH
	 SaYiAfze9rWUE0CuMwbglf92+e1Zk4p9kjnpoYbxO4zF4weRD4wwGtCr9P0GQAKMP1Im/
	 AHIpsaAmSUMui/CtCS16Fiwra+A3EAxGe3S7JyuiPhG/VA2dTgun6Pzed+zfazQqmP1BY
	 t3RWeeYOc5lnkF+eQUkL1udXfB+RTpIlX0JS5p7a5E97S8/MVrnKc/FkoNBEK5OewUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748926;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CxynnKP3gPtcL8380v0gIEiSHyMGn24zpAMjLjW5zyc=;
	b=QMZbl1aegf/rVZO0RP0TrSTsFsdPbLPuRbdRxe3MImjiOYt7vmJWqCNcRVGV3LQynsOt
	 bdya0D623PiKWbJ05lDhZL5fZFOBADdxl4+RcGQkOGawW65EU3onRklE5lbvhrcPx7+YK
	 p+VHS6/BzOsDFRsLPGsxMNF4d5+qhy0zK1Ffgz5ElqGRW9r9aNbH/+Z2vl0mxRIF8orcx
	 Yh72eFKS12Q298+LX9IXTezFf7KJSgpNJx+gvKr+5gnqZxwqz/y6qGMj15sVZ438QPqBw
	 3RnmK7Xr8d9mKGiphYzYhPhLJqHrFxjGyAFMo294xBLsKgGVuXaccUqdvZUp6Jt7GVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxJmhHcV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28AF606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 16:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxJmhHcV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D8301F0092B;
	Tue,  8 Dec 2026 16:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748926;
	bh=CxynnKP3gPtcL8380v0gIEiSHyMGn24zpAMjLjW5zyc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dxJmhHcVeRrLzBRboQhDVrkeASY18s1FpEPF9J3hcweVRp06kvAF4onAxhVsMuUor
	 khHrxQxWmhVfd2eNT2CCCD3zxHtfJiUsbm3NrfxSbFCGDk3+6drnh/kbdP4wzBHiHm
	 +rATm7/NwDeknBa3WMNkOQWLp8QHlj/IQHhV5RYqUDhWn/tAfHmXoLD2UvIxuvdH/j
	 TdJ4nu30Wmvkh2skSoajTRuw63KwIMiIueuQnuQgZUk9zJh5I2zzzM25dVW5nadArM
	 SrSIHg3m/yFhV/EiLPZ3fQ5Nt/DoZD20K6epS1hZR8TFS9+dL+4D6m8GK+snWrZ/iJ
	 fRzlrV1ByjQ2A==
Message-ID: <sashiko-outbox-257107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for-next 1/7] RDMA/core: Rename Completion Counters
 object to Completion Actions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Margolin" <mrgolin@amazon.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261208163818.18476-2-mrgolin@amazon.com>
References: <20261208163818.18476-1-mrgolin@amazon.com>
 <20261208163818.18476-2-mrgolin@amazon.com>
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
Date: Tue, 08 Dec 2026 16:55:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/uapi: renaming shipped 7.3 UAPI identifiers breaks
  userspace builds
--

commit 85366bca0ab4421a001ad86d5e2e88f202d7a5fe
Author: Michael Margolin <mrgolin@amazon.com>

RDMA/core: Rename Completion Counters object to Completion Actions

This patch renames the Completion Counters uverbs object, driver ops, and
UAPI identifiers to Completion Actions so that counters become one action
type within a generic completion action object.

[ ... ]

> diff --git a/include/uapi/rdma/efa-abi.h b/include/uapi/rdma/efa-abi.h
> index 2094b4bcc5cf2..ff927e1945f27 100644
> --- a/include/uapi/rdma/efa-abi.h
> +++ b/include/uapi/rdma/efa-abi.h
> @@ -168,8 +168,8 @@ enum efa_mr_methods {
>  };
> =20
>  enum efa_comp_cntr_create_attrs {
> -	EFA_IB_ATTR_CREATE_COMP_CNTR_COMP_BUFFER =3D (1U << UVERBS_ID_NS_SHIFT),
> -	EFA_IB_ATTR_CREATE_COMP_CNTR_ERR_BUFFER,
> +	EFA_IB_ATTR_COMP_CNTR_CREATE_COMP_BUFFER =3D (1U << UVERBS_ID_NS_SHIFT),
> +	EFA_IB_ATTR_COMP_CNTR_CREATE_ERR_BUFFER,
>  };
> =20
>  #endif /* EFA_ABI_USER_H */
> diff --git a/include/uapi/rdma/ib_user_ioctl_cmds.h b/include/uapi/rdma/i=
b_user_ioctl_cmds.h
> index 3e482a4338f9d..b8bd331e8ef9a 100644
> --- a/include/uapi/rdma/ib_user_ioctl_cmds.h
> +++ b/include/uapi/rdma/ib_user_ioctl_cmds.h
> @@ -57,7 +57,7 @@ enum uverbs_default_objects {
>  	UVERBS_OBJECT_ASYNC_EVENT,
>  	UVERBS_OBJECT_DMAH,
>  	UVERBS_OBJECT_DMABUF,
> -	UVERBS_OBJECT_COMP_CNTR,
> +	UVERBS_OBJECT_COMP_ACTION,
>  };

[ ... ]

> diff --git a/include/uapi/rdma/ib_user_ioctl_verbs.h b/include/uapi/rdma/=
ib_user_ioctl_verbs.h
> index 0abcbf1c39734..63734ca155182 100644
> --- a/include/uapi/rdma/ib_user_ioctl_verbs.h
> +++ b/include/uapi/rdma/ib_user_ioctl_verbs.h
> @@ -312,13 +312,13 @@ enum ib_uverbs_comp_cntr_modify_op {
>  	IB_UVERBS_COMP_CNTR_MODIFY_OP_INC,
>  };
> =20
> -enum ib_uverbs_qp_attach_comp_cntr_op {
> -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_SEND =3D 1 << 0,
> -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RECV =3D 1 << 1,
> -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RDMA_READ =3D 1 << 2,
> -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_READ =3D 1 << 3,
> -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RDMA_WRITE =3D 1 << 4,
> -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_WRITE =3D 1 << 5,
> +enum ib_uverbs_qp_attach_comp_action_op {
> +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_SEND =3D 1 << 0,
> +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RECV =3D 1 << 1,
> +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_READ =3D 1 << 2,
> +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ =3D 1 << 3,
> +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE =3D 1 << 4,
> +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE =3D 1 << 5,
>  };
> =20
>  #endif

[Severity: High]
Does renaming these UAPI enum tags and constants in place break userspace
builds against updated kernel headers?

Although the numeric IDs are unchanged, these UAPI names already shipped in
Linux 7.3 via b3818ea4ad1e ("RDMA/core: Add Completion Counters support"),
c1c13e596f65 ("RDMA/core: Expose Completion Counter capabilities to
userspace"), and 0e8e94c15091 ("RDMA/efa: Add Completion Counters support").

Removing UVERBS_OBJECT_COMP_CNTR, the comp_cntr method and attribute enums =
in
ib_user_ioctl_cmds.h, ib_uverbs_qp_attach_comp_cntr_op in
ib_user_ioctl_verbs.h, and EFA_IB_ATTR_CREATE_COMP_CNTR_* in efa-abi.h brea=
ks
compilation of existing userspace such as rdma-core against newer headers.

Keeping the shipped Linux 7.3 identifiers as compatibility aliases alongside
the new names would preserve source compatibility.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208163818.1847=
6-1-mrgolin@amazon.com?part=3D1
