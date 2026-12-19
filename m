Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687742;
	b=C4HAx1kkVlxv8hboXWqNVgvOiSQV2k374v5bpa9tzLQPcilEmhH4/P2p/qp4fccpHpih
	 oJivKafw7i4sQoVlx5smaKSbS+UkvV1zeoVMP6JvVWStNcBpI9pAbOYuNJSt5XNUwA+Ja
	 mEJ6N3eFeJH1K4WThoeaUVAjQplgu0vYNopRpsoMQOPvmN+Hg0mCAi6xywSbYzR/YtYlL
	 orzasBZ9MCzUx3KyfWKNFPNy3AcJdrjJ//90TjAWAs8tH7Nv9i2j6kg5BG6tdF0lIx1fQ
	 3eCtKmqq9lDhf/mk1rNClv+bMmaT7s6GxiPF6XUgX4DE//wOG2kd0dWanBzVP3kD42A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oHiLbt+bbVoOvkhoFwUiPSgwCgm8CBEl2owvGbdNpC4=;
	b=fRwTx4map+Xxl0WyGeDJztMys06/OuNSt31QVlnYiyjjRD0I8zpFmfkuc0E7KX98jJkG
	 uQ/yQo0spGViQ0egvwbHcWyFCYL9/nMCoGSz09d02gNs5KQR7fTKtbxMn1f+T/gvHTv0+
	 fwkFrCe97aXBE2LmhE0cweyczM9/dr19z/sy4vu/U9nIDdRoT9YpYfHb3JXRMPSzpoNdI
	 P9UTQ+HfcVgdJS4ndB36zwxaLG8Mi2SRVbOIzoJjGuxWt0ZRDidpuxWfNE/PlvZPuyMOy
	 GE39AeLWPq/2269Z7J1sJrHkEMeGVqNyLuzLqjhRV2Knkqhtbpm3YCsxE0N87GklTog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6BvgJkX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA257606A33C
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 13:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6BvgJkX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4B2F1F000D9;
	Sat, 19 Dec 2026 13:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687741;
	bh=oHiLbt+bbVoOvkhoFwUiPSgwCgm8CBEl2owvGbdNpC4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N6BvgJkXyK7BHb5hb0rzIV7Qspc1ZUPDq9oCT8sFQP0jozXE8y6/JJu5dzT79mJnM
	 785TDBzuo5yuZcTyRq98Ili7lfSJfLf0FG7vmxcl6XysCI7HCZTtJlMbMOdVESp3TI
	 K/fc2ydpAZQWjkSZB/yW2rJzvof+neh7rUl12vG4MYcbpCIPkzv05IN5WGEwLv1Xv0
	 iQL6BiCsd81nge2x5ueT91vp+7nr5Vgcrh+HMz46Jc54B8dZZYf43y9Fjl0PJh90lK
	 EoU41TXPGEciomVAZZ8yki/c98M+najUuhOaB5wvPOF+68biCb4TsGgW6gG+4qc6GN
	 Ri14YWvaM7pPw==
Message-ID: <sashiko-outbox-279502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 00/15] xsk: Return UMEM chunks explicitly
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218133846.1145413-1-bjorn@kernel.org>
References: <20261218133846.1145413-1-bjorn@kernel.org>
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
Date: Sat, 19 Dec 2026 13:42:21 +0000

Sashiko has finished reviewing this 15-patch series:

- Patches 1, 2, 4, 6, 8, 10, 11, and 15: no issues found.
- Patch 3 ("page_pool: Let memory providers take back net_iovs"): 2
  potential issues (1 Medium, 1 Low)
- Patch 5 ("xsk: Back a queue's page pools with UMEM chunks"): 4
  potential issues (3 Medium, 1 Low)
- Patch 7 ("xsk: Receive with explicit chunk return"): 3 potential
  issues (2 Medium, 1 Low)
- Patch 9 ("eth: fbnic: Receive into AF_XDP memory providers"): 2
  potential issues (1 High, 1 Medium)
- Patch 12 ("net/mlx5e: Receive into AF_XDP memory providers"): 3
  potential issues (2 High, 1 Medium)
- Patch 13 ("net/mlx5e: Release AF_XDP provider pages earlier"): 1
  potential issue (1 Medium)
- Patch 14 ("selftests: net: xsk: Test explicit chunk return"): 5
  potential issues (1 Medium, 4 Low)

Detailed reviews have been sent as separate replies to patches 3, 5, 7,
9, and 12-14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218133846.1145=
413-1-bjorn@kernel.org
