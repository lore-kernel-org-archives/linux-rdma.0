Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759287;
	b=L+zW8W95nk4NY17zmdU9UQZ2Ksyd42H9oxACFHaHRs85+7W9XtThbnlnthbQlbnK7n8x
	 UVHa5+GjcmiF6+ExpDeZACFuwcdKup0/kO/j1ovYiva9Gz9dVlV1YO7V3LVqes22ZjYgG
	 3PH+4/afuP+ujFA/q/lgeFNT12x4hmodWbbMrgyqgpLDX8qPlWgEeLjC3/IVfI+GbBzsd
	 0f1EBT4GB5m8msI4BHfC7pmuTPXnV04muhUHS07vxf/nBxWVZludaqfWwv+y/+eqaZ21s
	 wpsW6HT/aqZktGQRcnsQNsHaqnQGgsua+RVSq8/0eSGMFRoWn2hTNj0P8OCqSYJ9p/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G99NCxvobcjKDId6H1Mp7HN6mJ7A5V7RhVCZPZeh4Hk=;
	b=JdYeTRlzD3zqUqGBItOxiID/vqK4kbCiq3wJoQ0yBHVM8vZ3qce7oiOiBqHMIfLvuN+Q
	 xpr23BW9j7+JTUw9PeLTqSxSM13ZMIR1o3QlAEAVEl0YcZtg+Bw1exf070UI04lQHy4It
	 sNIMHH4l3kyy0sxydNeeuwbz/xcXcAEOKt9N5diLqw1N1irByVTrZxH4uqxyx4PlpV1yp
	 87HpS1kpUQdD6QS/AV+Y4YA6xXB8W2rg7xfvi1UTqzn1hbaFHVmyLL37nL9uaDlMu2mvw
	 xo5tvmS34Odk/S2mAmuaucCj3Cvy96ZnllAsxnzMma11pD45HuYXGTc9CT8ioVslUZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaJOSrxW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34469606A325
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 09:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaJOSrxW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A6311F000D9;
	Sun, 20 Dec 2026 09:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797759286;
	bh=G99NCxvobcjKDId6H1Mp7HN6mJ7A5V7RhVCZPZeh4Hk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QaJOSrxWz2OR5HFCPOJUQEB1ZuaiRzaHE4MlhKwstgaddyb8gsTyZdGCMqTQj/rtS
	 Ss2dpJn5V9q5fHBUFBvjXZxY3dM09hBuf2O60vR7FXtIvVhaz7Fp8/9iK01LrrFYp8
	 sMPB0PXFyPf8q+NvSUwiLzh56lfGv8hipl6IVkLkvtn5tlrptMfSchgsu1CxZEtFzA
	 u8ucQM59cd2JRHwhiMTZb9ejsE8j3UMC1JzMdcwlq7uO/LojTSVR4BOekJeKUGyLxG
	 Bd4UPEMMujgbGLT0kFrJUKltrr8xQ25CiyKCEGE3zWy0DQnom3GgFe0ufr0X+MQYBk
	 VnUCt1yaSurXw==
Message-ID: <sashiko-outbox-280223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v6] net/rds: fix FRMR use-after-free of the QP and
 cm_id at shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@presceralabs.ai>, linux-rdma@vger.kernel.org
In-Reply-To: <20261220091249.1574794-1-piyus@presceralabs.ai>
References: <20261220091249.1574794-1-piyus@presceralabs.ai>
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
Date: Sun, 20 Dec 2026 09:34:46 +0000

> The FRMR code uses the connection's QP and cm_id with nothing that makes
> the connection teardown wait for it, so rds_ib_conn_path_shutdown() can
> free them while they are in use.  Mapping memory with RDS_CMSG_RDMA_MAP
> while the connection drops posts the registration to a freed QP:
>=20
>   BUG: KASAN: slab-use-after-free in rxe_post_send.cold+0x2bd/0x385
>    rds_ib_post_reg_frmr+0x401/0x600
>    rds_ib_get_mr+0x189/0x3d0
>    __rds_rdma_map+0x5a0/0xc30
>   Freed by task 13:
>    rdma_destroy_qp+0x97/0x1f0
>    rds_ib_conn_path_shutdown+0x19c/0xaa0
>=20
> and closing a socket at that time makes the MR pool flush read the freed
> cm_id in rds_ib_post_inv() (KASAN in rds_ib_unreg_frmr()).  A local user
> [ ... ]
> Link: https://github.com/oracle/linux-uek/commit/81b038b57dee
> Suggested-by: Allison Henderson <achender@kernel.org>
> Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220091249.1574=
794-1-piyus@presceralabs.ai?part=3D1
