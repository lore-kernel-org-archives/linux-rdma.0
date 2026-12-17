Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534125;
	b=x45/P7JnBbjylIk0HfPlK2+yvMZxFd2Swb4ymMVKA8TTPFDFp4yCjnsKzO5G7y/7a/UU
	 jEdq1a2YK7Eq4CK7RBBwhoxL6edcXJ8JFdFsFxRa9oNe3Y9Joucn68tJEVKPBnhRuETbW
	 hjx6A7kcU8vzrMm6j3GNYyf3+fLjwRFe0jXlqR+/vTxAi0UA+GVqfSHO2Z2UoXFn3vxKB
	 yGt5FAcOsVOCgU3G2iu1YQruSTfA6IkcWxB9Bxb9pyL9K15mIi15VmCKaWtbTqToYzSdU
	 SR25Elxjgd8jNJfaRXPu2QhezscWgHvx0uinwsuIhaQC/3C+yKUTbwHBt20HeHTR6mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SU3Fv+NJKbdXrxR22L8dCEIyoc0XgG4Aec8B6EDsQjo=;
	b=yrYPlnlXYV9nDUY7iOIBSIZjR04Smjxdhdy/NAJacD+DJQmtu/lczBtAY/as1Qgmww+i
	 bL9F6IWvUTGY2krbX4JT2cbNmwzdnj9AJUV+N7D+JeHDnfvVa/FsngCE8LHrbAOe6EMMO
	 iAhlCuWOEII6V8FmLgazyzNkBqRcfg8dZYonaTmJ62IO6vGGYABr/T4Er2QIIMlcDZ5IY
	 P7cWdQKpoPwmWyxC3H9Owdt3gBrxyh/24sCVJeaBGjbld4xP122k9Qe4ew8KG18gw9MNF
	 Ws2VAuyWqtzgGOKd7mVhJymJBrpvo+cXk5CR8ySSvT/2C0KDkmwZh+z76jt/eI9rxTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cjj7MB8o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98141606A32C
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 19:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cjj7MB8o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 077B61F000DA;
	Thu, 17 Dec 2026 19:02:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534125;
	bh=SU3Fv+NJKbdXrxR22L8dCEIyoc0XgG4Aec8B6EDsQjo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cjj7MB8oeKHLvgQI/0Vk9T/x54xN+V01Vm9lrooDzExDoviqaNh0ocoba+tYVl/V7
	 THQ267SmuUXvRWW50sQDxd+Hu8OUnG5RTOeFFRSPI3cugoHgGn7l7/rOSHSzEZAr5M
	 /lfq10PnEqbX/BcVK8UYsAFN7hrFn0fuhdVPvkjBBbk+9NMYnACOH/G+o7IQSWyhuh
	 5/Zw5RhZd815N2WhTUm48PMvlAcw1UBXBvOJeH5FxLB4SdXwMlTThczKG9q7w4BiUz
	 DZ2vLM3w38HFu08RxtrugnE2PWYFqxrvWc5HpaDILB9kWuSBPG48rtY4zFOWANqtnc
	 QmCvzS4YHUAAg==
Message-ID: <sashiko-outbox-275977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v4 03/14] RDMA/core: add the UET GID types
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Davis" <eric.davis@broadcom.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217-uet-ib-core-v4-3-e4e3e9075b44@broadcom.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
 <20261217-uet-ib-core-v4-3-e4e3e9075b44@broadcom.com>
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
Date: Thu, 17 Dec 2026 19:02:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/core: missing sysfs ABI doc update for new UET GID type
  strings
--

commit afe1c9164432eb6fe01a9bb8154961a919f334eb
Author: Eric Davis <eric.davis@broadcom.com>

RDMA/core: add the UET GID types

This commit adds IB_GID_TYPE_UET_UDP and IB_GID_TYPE_UET_IP GID types,
introduces rdma_port_gids_from_netdev() to share netdev-backed GID table
management with RoCE, and prevents RDMA-CM from selecting UET GID types as
port defaults.

> diff --git a/drivers/infiniband/core/cache.c b/drivers/infiniband/core/ca=
che.c
> index 4e376a866715d..e5e0914892052 100644
> --- a/drivers/infiniband/core/cache.c
> +++ b/drivers/infiniband/core/cache.c
> @@ -138,6 +138,8 @@ static const char * const gid_type_str[] =3D {
>  	[IB_GID_TYPE_IB]	=3D "IB/RoCE v1",
>  	[IB_GID_TYPE_ROCE]	=3D "IB/RoCE v1",
>  	[IB_GID_TYPE_ROCE_UDP_ENCAP]	=3D "RoCE v2",
> +	[IB_GID_TYPE_UET_UDP]		=3D "UET UDP",
> +	[IB_GID_TYPE_UET_IP]		=3D "UET IP",
>  };

[Severity: Low]
Should Documentation/ABI/stable/sysfs-class-infiniband also be updated for
the new "UET UDP" and "UET IP" GID type strings?

print_gid_type() in drivers/infiniband/core/sysfs.c exposes
ib_cache_gid_type_str() via
/sys/class/infiniband/<hca>/ports/<port-number>/gid_attrs/types/<gid-index>,
where the ABI document currently states the value can only be "IB/RoCE v1"
or "RoCE v2".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-uet-ib-cor=
e-v4-0-e4e3e9075b44@broadcom.com?part=3D3
