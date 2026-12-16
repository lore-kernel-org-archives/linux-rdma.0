Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410501;
	b=uMjVWKfY6erX/v5fETdZ8JR9CJGC+/oynGoNgBI+H4Zw/3ggHC8jbbPC2i73Bs8MjgDF
	 Lroxcyab7UMZWbX4YiHbDDalfZjaZxGGtOQf81Ij2KtN9+VJPxFzp+hWjKbyyVhrDbWlT
	 hfNumnPNelltklE/RCKO2rOHHwoSO477+VIQF4dvbHSuIoTgs9vE3/cL+OJyWUltJnSE6
	 6B8BF/XWV4CsIfz0dZpZ5MYIoBBPwdJVOGZnyCY0s+YMXkE2wqzpWOZx0Ow3x90GNCiWa
	 tcJuu2xcDijX82rn7CMrU8tGM/x9sWCimlLspuPB7mnZTt3mTIyCtZHChzMVhgp8+jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A1FP/ytyF05EMYM7QPNDVAai9NHvRJbvF5apHd1Egvc=;
	b=Jp98gwb7ea26RGKkwX8mQLrhFm06vfM+nBrWn21dBh53biIvEmV3XOZlqRuz2ac+M5Vj
	 YObq2bcG/uykffD1Xvk4MtRYC/uj3A8CXJ02erkgjWSWadUzRizIvgcDhNhFQxDidASab
	 ttZ6RgybUAnNXvFnvitasv+CGQt7d7hTynX1Tkwviq+BiTj9rFCN4g4Lbz8UqIULFPavy
	 yg18N//T2M4+TowWKuRDtfdMaAgLROK/zZ5nNg6IyeOZxJUg3dFwSXp/BDQnB/sGJ3ho5
	 tNuGzkgyydZh6K2GRD62LiNBrqX0L1BGIx3HqW8kAuF7q6W2+KOl4dEZIcMbMnx50Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuPH2Kwh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF34D606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 08:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuPH2Kwh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ACE61F00936;
	Wed, 16 Dec 2026 08:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410500;
	bh=A1FP/ytyF05EMYM7QPNDVAai9NHvRJbvF5apHd1Egvc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OuPH2KwhIvWvt+pQSoguFXRt5XjbS0UTpAdcKrnWjfQRVLm8SxLfUXnyh5xwSpr4o
	 pQ+Eh514gIJBzFMhSEg3MUUPaA4d1YsDnRe3dGcNZYQwbLxYoc/H1vCYkNDYG0C/tq
	 E+Oppiy8u6EaUMYmnqITiUZ80wTF+CcJzN/8WjvqkpQEK2z+XDcpq9PKA8yUdVbRjt
	 lJ/k+H4xv2kYdKh/eVuUFYfPrmZAKMSbXxmjZZJJk09iTQrkDd1yZE3F0v2jTJLx3n
	 ycvId3xdcfva1jnQc3JKbk30UFUITYhHMxAUYXy5MIiwUJ1N94GK/m8+A/1BexFhlG
	 cJ6HDUSYHsA6Q==
Message-ID: <sashiko-outbox-272536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 0/4] net/mlx5: Prepare for Socket-Direct RDMA
 in RoCE LAG
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261215084011.817099-1-tariqt@nvidia.com>
References: <20261215084011.817099-1-tariqt@nvidia.com>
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
Date: Wed, 16 Dec 2026 08:41:40 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("net/mlx5: Export mlx5_fc_local_get()"): 1 potential issue (1
  Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084011.8170=
99-1-tariqt@nvidia.com
