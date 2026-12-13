Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128910;
	b=Hgq/Qtl7LG93lU67C7A7H9iBt2UlQbUmNUW96CsP53Vv7WBzJu1SsidXqP9r6Zrz6pCP
	 7z9FDJVBwCIzNv0sykXLSCiatxSta+KSh6BMUtgZzFAYckn2TXpMDKaQMKLBuldbVv40V
	 2b5GrHi7/zpchCZ/RY/e8qg6EaZ4QUOzWZmgS2UZb/a4RjL6ZrBTp+vsRcydgbgaBUf2D
	 8FEoENmHnNQOUWmb1AnvWEkQzegODwHhA3ndhynMOJ/OhWiQVsOPVowxJQm8uh9/kyMI0
	 +n7glX5Edb0T2+FHpR2Jm/SjQGI4UDakKMDY7Vr8jc1Xnds9ZblcHzGOqTDYjR8Vr1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128910;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lkFt4T8C2WmE0W9n96fSjrw31FHfb3+2vpyoMXpS1tU=;
	b=dVad46CMMqh2iHmOPZgsTNFNERgjxpyDj0NbirqUMMQMW7ykPgN9m+GDRqI61idjuYAk
	 0SaseUHt3i0G6aiveX36Jdj9JwVamSZ2ilzLAaVjW3yEixeSVCld00MIHxrTmik7P1+AI
	 Odl77zwBM18bLVAjJVseFNoMG60nVo57I/lmuy//joBjss+W7KSvhkeOpfpiPzwoLap1w
	 A4tFg39Bodfv8WRlOxFpUVh7KOBRMRHV4DOupXTk7qUpKJ9n/NQDl3q2/ySPTazWu39g/
	 21hfXRVMslUsA64j5fs+AiNZ1Cze3BgVpqWTLiwHghpSnmIGFZPv3xSM/RQifoAWO3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yf5zQN4u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518AA606A329
	for <linux-rdma@vger.kernel.org>; Sun, 13 Dec 2026 02:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yf5zQN4u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD7FB1F00936;
	Sun, 13 Dec 2026 02:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797128910;
	bh=lkFt4T8C2WmE0W9n96fSjrw31FHfb3+2vpyoMXpS1tU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yf5zQN4uu2IB/uq+udL4QcVoYNpHEKYas1RE51axpQ+SqR5SZgIxLStqhdKyQuXBB
	 6fN7v7z75DhwbhqQEaEWsTOzBXR5JCDqafGpw54/kkI2RhCiq7Ysz+IY2mowxbloDm
	 PK2kmF4PFlYsDmeryBeST0efXZ9QsDgchexhdqMuELnhXC9fsslkaNs5ec2AevWJX+
	 SBpMpPUtuImhNDIlARoqOe3ltdvjVefjrIJicrghz2WHdZKrOTvIUV5OyrRBlwAAez
	 WweNpNovzN8hrm0MkL2L1zU8G9bR0JGLFOk7CZ8aHPrdClgzUQu5/jGJ/I6vclDa86
	 mE8QdWfJIDh3A==
Message-ID: <sashiko-outbox-266221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v2 0/3] idpf, RDMA/irdma: Wait for device reset
 before releasing memory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Moroni" <jmoroni@google.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261212022755.747945-1-jmoroni@google.com>
References: <20261212022755.747945-1-jmoroni@google.com>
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
Date: Sun, 13 Dec 2026 02:28:29 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("idpf: reset the device before removing the RDMA aux..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 2 ("RDMA/irdma: Wait for reset completion before releasi..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212022755.7479=
45-1-jmoroni@google.com
