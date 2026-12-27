Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365855;
	b=VDQgYoZ2DfjX6m0GmHCNRu0Pk8je29VITyUaB3o4HP4UbL6kleHLAIUp1VCujpLFLrlc
	 N+Miy9dOiNrVp5UXyoc5AjSs7vNn7SEBhkUQa346cUDau7mlPUccoMFvdK2WtuJfBatxj
	 mJD/A+KMrzK9oGnbxYxXYDjaGDwFxE3WagiTKbF5vzKer+O8hsqlA+fnLARy0T5BT0UPt
	 /OTnnAI/icR43Nx9XgQctQSXZi2kGT7s3tUO7+nmKmNM+N3p4uJp2X3G3vx97zMuC0akP
	 Q7b7o2rCfC0ydQfTXoQN2eFwaQfaxlNcmN4xlx7Yq+klCUtxUj6WulWx1LkEhgWmzFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365855;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EQEo9yO4pFa27vmbGaW+89FDZrr9zcraty87huZwGOA=;
	b=EfzOfca/tsDYdC6xQUpX1/SevyN1DrvB1TOfplTSZ/pq5UdgZ8KC5fMGBlJ082t/DFdj
	 MFHv3NfplNMA2eApxegFTilvgF0V8dYyJw0Qnjk7UT1dKlTdpLCAZ1J3NUVEl6w1Xs9OM
	 kKNJP1d8sduEIcDYeOPmAA8BMKmXNinn/iKfcplVZh5hEHuUWHo+gkTaYVnIf7oFx4ZVv
	 sVQ295IPunAWI31bOctmm9IxIMr6kDn3cLB2OFPngDyQ65d94HF1IUWqxYmbqfy9DYpLI
	 r4cevXgibZqUwdxuO28NsBleZkAYhEB9un47vU3bokvRyk00FjyU9C8kaFUD5DEQnJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrjqwFBk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E069606A326
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 10:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrjqwFBk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59D6F1F000DE;
	Sun, 27 Dec 2026 10:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798365855;
	bh=EQEo9yO4pFa27vmbGaW+89FDZrr9zcraty87huZwGOA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WrjqwFBkI434e/nl5qaOpL//CkH8iPEE4Ok6dq0W4/G/0iv6f3alfPTF2o98QmUBs
	 tM3ZhLxkekTtFG/51wiBLw1IfKNRWhXXdbiDpuExUmd5TDPnYSeqD9Mb2Oe+vC3vGH
	 KD9VctENmFN2O82+Xs/TUJM2zaTxDs6m2XM2oTNe8ilngA/2SZlcbLsTq2Xn7oKos0
	 o8MXr3XM26aH8viBEO6bnFpbyZBQqOpiaSoRmxlRRA6JlqtOFhyb3NcL6LR6I6xX5Y
	 2h9Bb+JIOOFpVGe6vt6zoOskhYelseuS+jpfnuYXXpNkV+GzgPbZu19f7+leniQdJ7
	 cNRAsqu4d0BWA==
Message-ID: <sashiko-outbox-289519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: Bound GENEVE TLV option length to stack
 buffer size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261227095320.1925769-1-zihengw03@163.com>
References: <20261227095320.1925769-1-zihengw03@163.com>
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
Date: Sun, 27 Dec 2026 10:04:15 +0000

> In mlx5e_tc_tun_parse_geneve_options(), opt_data_key and opt_data_mask
> are 4-byte __be32 stack variables. The function only checks
> option_key->length against max_tlv_option_data_len (a 5-bit firmware
> capability allowing up to 31 dwords, or 124 bytes) and does not check
> option_mask->length at all.
>=20
> When firmware advertises max_geneve_tlv_option_data_len > 1, a tc
> flower offload rule with a multi-dword GENEVE option key or mask
> causes the memcpy() calls into opt_data_key and opt_data_mask to
> overflow those 4-byte stack buffers, corrupting the kernel stack.
>=20
> Reject options whose key or mask data length exceeds
> sizeof(opt_data_key) or sizeof(opt_data_mask) before creating the TLV
> option object.
>=20
> Found by LLM-assisted static analysis.
> Tested in QEMU with KASAN by invoking
> mlx5e_tc_tun_parse_geneve_options() directly; not tested on real
> hardware.
>=20
> Fixes: 9272e3df3023 ("net/mlx5e: Geneve, Add support for encap/decap flow=
s offload")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227095320.1925=
769-1-zihengw03@163.com?part=3D1
