Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462651;
	b=N6FWqSe05fZfXlsmyfkRn63KJ+hLF3vsI8hxh0xHcTeJzBs4IqvcoENdhGxJpqbjSBTR
	 cm/MzMEfgLR/jSa0/UfeiNbuA/I7FOfwq3lbmy7hrOADtCDnOz4zS+qeW8VlaQDW9dMel
	 RbkNibDxAQ5mdz77My69xGXJsRduhnRZS7S9GZ5qIBpkpFCmCClUNjJHi47wMKLJbQm7t
	 K3bZ7znwAX3skQjmV6GHDOhkgWdD82uHUKG2G26+Qi+w59kGsKH5Zy5Gy268lA401x592
	 UpXzfL+ImkVriMke3oWP656OivI99tfZIqCrqlzb2QF36xuFQ7rdTyUUHrgRc2ml5IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462651;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/W110xwLYWpsSEaVPMkFBAMYNmA+nqvWA5bWlGNpUfg=;
	b=mFTvVnGpydbfwKm95Rj36J3v1rlYUbILQruMTQT2NVVF1dAyN4FegNsxnhNzB86E0x2O
	 Rhpzzd8or1LkuV2m1u9OpPXAP4qhxSoDljqjNYljlzzolCSDVggzbvm0xGowUd0rTLy7n
	 jtZBLve34vSnqnr28zWtwsIWfcsAiBlL9gGr7IZFxRkikCt5dVbpzL5W+WiMSETGkrV8R
	 j99u9/LRx8BMR04euEnGf3FQWw372HtMSZlqB4o1j+5Mleemva6Dt+8rUCx+wEOXiFEII
	 IFKIXf/Po7/L4a2Yt6MjwVwGj1BntDT9ABrFInMv1NNY5TRp4AcZGKPFwJOjlEqftbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOQ9EMiB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B34F606A682
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 12:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOQ9EMiB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71B6D1F000DA;
	Mon, 28 Dec 2026 12:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462650;
	bh=/W110xwLYWpsSEaVPMkFBAMYNmA+nqvWA5bWlGNpUfg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SOQ9EMiByBIabnMCrRjMWRePIjOZvhCKnPDvYWmD9C5h4gc9NiUUj3XZFUAhw5TVA
	 beqxPz/g3ArKOI81p2g0Ehcm6ysf2TEjOmk2yJX/R5bjxSli9p9gcGb81cQqVV0D2q
	 hdSOuMJCd/jlV53DoCZSreJBvE7LU2ZpaK8/Ri5pJkD9MuYa3MFPzp0jw+8pMVqmLs
	 4LcjNyr4UPENwRnMbYO6xZMMD42QSwaDAJ/01ufyeqg7KAl+OKWYqVOatniBzNoajz
	 cowooqAOOLYwjYJKB7GAcCiOzZ78gLOC0Vsxa+BaCcL1lF1c7xItKxK1OM2J9rhdog
	 7DsX7+wTRt5fg==
Message-ID: <sashiko-outbox-290391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 0/2] net/mlx5e: Fix the error flow of opening the
 XSK queues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261228124731.1138185-1-tariqt@nvidia.com>
References: <20261228124731.1138185-1-tariqt@nvidia.com>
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
Date: Mon, 28 Dec 2026 12:57:29 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228124731.1138=
185-1-tariqt@nvidia.com
