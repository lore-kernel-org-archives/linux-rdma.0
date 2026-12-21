Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847330;
	b=d0imnzusXPBFsrpv7cCxCdtWSbdA1MMnBAkCykDJOqfgZKGkIo3Cunj+9hZ2UNKvqLiy
	 TOasz7uArXXw2AKXxXHRMHO1r35n8vYkLnS9GlL3ol6DysWjHbWLq3LH/8A+KwV6soYzA
	 SOyeabIuwTNzibOb3/wK0qGG13aLtPr3J0Hr6fADuxlxOfcWJ98esSxB8Fa/gxh5MRAQB
	 x1UYZ0yP2ivvCsa55xv8VPjdjpRDY5pBwye6C6Aso03uJcAdr9LDjOdgJcGiOz7SFxeEa
	 6z4Q+CVKI9FUz/cY2PiQ01PPLjfm3/WOMdhwLTKJBHAh3p53TvhoHOutc1qh7w6Oggg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847330;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=owYY7ovX0MUmN2IUn+f4uAbiyl8eyaCrOhct6ST3KTw=;
	b=wAOprYqIY0rwCSMjxKbQygSVSV/xRCRHGXqxFT7XTjF5t1GeQ3O/PE2NZPAC7y4uUq3r
	 MpCn55kiYj93ICb1QnsgEO1umv0ffjgBqXtnbDUxpMhrmE+34TFpKF3kMVKa43hjy5yk5
	 BT2IKM8q9pLi6Sahwbp6aO4uAVh0cRh5UJBX9SR1QiJ4ktqvACo5qBTI8X/j1Za+Jn3PI
	 jLHa4dO2RZ6M6DHYoqMLuFwBItJPmWEBY3oaChCa2exkFotKfkpjxhSIYGcjFOQj7yORS
	 YnLuKhSMPbufHaNSNJkTQ0SyX8f+FD8yv5D2G39xIAByHdejgqvMY0xJZsjINsVp1CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TV2rgxsG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA2C606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 10:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TV2rgxsG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EC621F000D9;
	Mon, 21 Dec 2026 10:02:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847330;
	bh=owYY7ovX0MUmN2IUn+f4uAbiyl8eyaCrOhct6ST3KTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TV2rgxsGdJS65UID8dzCSqJItZD60CM11UNKFgW/6aaRFF4WUa7Vb+ag6sGtCmRYO
	 s9hLUcULDvShSpVcYgnJeSt4KwChck13jeevSlI0pnYOVRkyZ15kV8MrXvlDXS5zR6
	 2Kt36KnmHK8hDlG7z8h+7vCJO1LShaeGJLU4C7Dvpe1HuMW+YIoC8Gl5ZS9YOoXaRN
	 4JWzYmwqUcXF/hosNqdnzwH9ILotYeMHDvijrXlWtybxbZq9RajjDXQp9RBNFiZxY6
	 fy9CUmjJZ5+Zloclz7Fq6Sgcv/TqkFWBwVVd6CxiY9fIeHuAJEMONqADH7z1OKOydG
	 zRmIMZlkgNOPw==
Message-ID: <sashiko-outbox-281402@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: Fix L2 flow table index of ethtool rules
 with two DMACs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221095613.3189079-1-tariqt@nvidia.com>
References: <20261221095613.3189079-1-tariqt@nvidia.com>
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
Date: Mon, 21 Dec 2026 10:02:08 +0000

> An ethtool ETHER_FLOW rule can match on the destination MAC both in the
> ether spec and, with FLOW_MAC_EXT, in the extension. validate_flow()
> counts each of them as a tuple, while set_flow_attrs() programs both on
> the same DMAC field.
>=20
> A rule that matches on both destination MACs, the source MAC, the
> EtherType and the VLAN is counted as 5 tuples, but there are only
> ETHTOOL_NUM_L2_FTS (4) L2 flow tables, so get_flow_table() indexes
> l2_ft[] out of bounds. The index is -1, which lands on the entry of the
> last L3/L4 table, so the rule is added to that table.
>=20
> Count the destination MAC of an ETHER_FLOW rule once.
>=20
> The out-of-bounds index was reproduced on ConnectX-7 with UBSAN, and
> this patch was verified to fix it.
>=20
> Fixes: 1174fce8d141 ("net/mlx5e: Support l3/l4 flow type specs in ethtool=
 flow steering")
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221095613.3189=
079-1-tariqt@nvidia.com?part=3D1
