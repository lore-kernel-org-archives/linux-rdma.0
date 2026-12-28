Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798493875;
	b=HVmTZzGZ7l/D6py11bKbi67iZplWYSGXzycAf/x10TLLZlB0h4dEHe3CrkAyaguLTb5T
	 eFwyD5yiG1jKtkx1upp40pXCcDP/dTS0k61xkoTb+riGb083ttdotEQAi5uQqOHZEqSgi
	 5UPyND6dGDxiQS5jz/YZJ2KaFt/EJk+o7U3sXaB1rF2WelYNspLcBeaCYy0OpXImrL7oW
	 gRm053DALNUpP4wMRUj9vOePrj62T9CZR83C6d0Y9Dmmg7TmCj7cgN2/0S1RGgaFupxFc
	 GqHg+vdn0Wpnp0778cpcRHRI0TxajCe6U5CEeqMGhXIQuhBE8pVXuYH0BX+4oFQX64Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dV/vRCIG4PTAotxu0ntHB9OSGnc4cu6kg4uTxZr3FGY=;
	b=Rra2RewEhFiITKlF8L3MpC8L54LfYHqCWcJDnVEMUvAk7IxqpVlQk0SLtfL1LnViA/aT
	 23GFe2t90o2U300L9WwT8IDErtwQDs/mOzBId2MtmvjkGQ8JyoIHB7WkJb9QZitLyemjY
	 qcQiKA2bNiDLXieKRCJ4IS1STTTSm39R4jeeGl3XkzXre2YWVgRphQooqBXoJIrzJ5A7P
	 5pSuYA0LDjbi/Q5rM+HhMCLBWx/lYqiyutAxmUqZvZ1+ybMbAkFvV5kqZ8GKg19Z/WS+B
	 lQmts2INhzDc002gMWRENmmI5cLlRLlnvsX227Gc1p9GK6iQ0X8UAbAOFNCFdT1K9zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nlk0zuHj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8099F606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 21:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nlk0zuHj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F24961F000DA;
	Mon, 28 Dec 2026 21:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798493875;
	bh=dV/vRCIG4PTAotxu0ntHB9OSGnc4cu6kg4uTxZr3FGY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nlk0zuHjfwGrphI23a0p8sALgsMVR9dNr8FOpHSvynXLfNuKIXMsapzDF/iM+qlhQ
	 x091LprVZL04bsGxIiT51w2LcL9Ruz8UdWDr+Z1q06ux9fnkNOi+vterVgIBFY3aRf
	 dh5h4vasCrSpYQmbi36NUrrRssy+EIlGtVqT7fhxem+h6wEE1lukD6CRyGRllqkGmh
	 wC7xZCMtguh7Gf79vwWZkJFM6oxHI/x0jiaPiZ0+hZzbZk8BKINx7naxd0JV6XDhfa
	 Ct1ySU4MbbxhddLOauzZ2zz/VtAdDZ7aWR+DdO8gyj2XlErIKeu9lVnAtmMOsibLNX
	 1xmz+rul9OMwQ==
Message-ID: <sashiko-outbox-290898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/mlx5: Use the default P_Key on raw Ethernet ports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakub Kicinski" <kuba@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261228213101.1755690-1-kuba@kernel.org>
References: <20261228213101.1755690-1-kuba@kernel.org>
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
Date: Mon, 28 Dec 2026 21:37:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/mlx5: Fixes trailer cites unmasking commit instead of
  d6fd59e14ed2
--

commit 9c94b0751d083ad3dca4b431e173fb98e6080ef7
Author: Jakub Kicinski <kuba@kernel.org>

> RDMA/mlx5: Use the default P_Key on raw Ethernet ports
>
> The raw Ethernet profile, used when RoCE is disabled and for the uplink
> representor, installs mlx5_ib_dev_port_rep_ops to report the default
> P_Key without asking the firmware. That op never takes effect.
> The CAPS stage installs mlx5_ib_dev_ops, with mlx5_ib_query_pkey(),
> before the NON_DEFAULT_CB stage runs, and ib_set_device_ops() does not
> override ops which are already set. So the P_Key cache setup in
> ib_register_device() still sends QUERY_HCA_VPORT_PKEY.
>
> Firmware without RDMA support rejects that command, so the device fails
> to register:
>
>   mlx5_core 0000:5e:00.0: mlx5_cmd_out_err:825:(pid 1139): QUERY_HCA_VPOR=
T_PKEY(0x765) op_mod(0x0) failed, status bad operation(0x2), syndrome (0x35=
90f5), err(-22)
>   infiniband mlx5_0: ib_query_pkey failed (-22) for index 0
>   infiniband mlx5_0: Couldn't set up InfiniBand P_Key/GID cache
>   mlx5_ib.rdma mlx5_core.rdma.0: probe with driver mlx5_ib.rdma failed wi=
th error -22
>
> Until commit 4354ab7a85d1 ("RDMA/mlx5: Fix mlx5_ib_dev_res_init()
> failure when XRC cap is absent") such devices failed the probe earlier,
> in the device resources stage. Since then machines with RoCE disabled
> print the sequence of errors on each boot.
>
> Move .query_pkey to the per-profile port ops, so that each profile
> gets the op it asks for.
>
> Fixes: 4354ab7a85d1 ("RDMA/mlx5: Fix mlx5_ib_dev_res_init() failure when =
XRC cap is absent")
> Signed-off-by: Jakub Kicinski <kuba@kernel.org>

[Severity: Low]
Should the Fixes tag point to d6fd59e14ed2 ("IB/mlx5: Support default
partition key for representor port") instead of 4354ab7a85d1 ("RDMA/mlx5:
Fix mlx5_ib_dev_res_init() failure when XRC cap is absent")?

The XRC fix only unmasked this failure on XRC-less devices by letting probe
proceed past mlx5_ib_dev_res_init(), whereas the shadowed .query_pkey in
mlx5_ib_dev_port_rep_ops was introduced by the earlier commit.  Citing it
also allows stable backports to kernels without the XRC change:

  Fixes: d6fd59e14ed2 ("IB/mlx5: Support default partition key for represen=
tor port")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228213101.1755=
690-1-kuba@kernel.org?part=3D1
