Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967110;
	b=20JYZBfFXXgFdS2Lwa9Pab+ZnES+hPTrlEhRfdK45Cp00q2KchTkQK+exL7ZZxvgp/60
	 N14mweEDpFiFYHSiZZJQN0y1nuTEntpSSiDtAjoIBIaNPdiIEZd2Cm+8R97zP0GnhMrkk
	 YKAqViH9M+taIB2B6B1nzuqDw1DM1F4cPZyGGA7m/kC2dUJG0rNKx6+u+BgdvqHXpQRnD
	 54eabFC5YLvkXS0Dr19wbrK6U5c2SkJJ+go7Oz9Z1HX4KtSfvZg+VjX3cmxg4zMoC3pge
	 eKMmtPM6zr1TIK3xZLC8rykZDO/Sf4bHYsePCcG42QaYYsCzjlLrVC+dLMxgTGWV6pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TjFC8G96on5F9oaa+VIecJRiOEc/E42U+sDppJjSToo=;
	b=cJ88yBGZKAuccAgvoWQ65qulW0B1lRFKkF+E53Hi771cV6IsoJk7j4YsuT7gvy8/w3mL
	 jWra5oQ0OBWh9LfF61TXVbBPI6bcbxyNFKC8hraer7OF0Q3xHzQhC3yHVFegRcc40Y1EZ
	 aEFFuk4ezYnugW1Q7QUAPI+9rVURrzK7njKsorOcbMQNG2m49Odh4fn8hLFo7ROxCe2U9
	 nsMict8RaJ6f96UsAIeUTvKooeR8h1cDW5T/0tr/eIsgSrGEy6psMt0qQHsdv0+o/Gba9
	 k8QiKpznnD2uchjLhsa21Zlqnfz9yB18B3k5YrMFqSdAkUz0iWaIP7r08of6oSS1nIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEum+rQq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5212D606A323
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 15:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEum+rQq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C86BC1F000C1;
	Sun, 29 Nov 2026 15:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795967109;
	bh=TjFC8G96on5F9oaa+VIecJRiOEc/E42U+sDppJjSToo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TEum+rQqXN69uVtSjg9uMRi+lLbQosyJGCdg1LPPvBSVL+x8vll7mduSq7AVmwmBS
	 NhjXdCc5b5KJcPsEb1ffdckUGcbl0FBN0uE5vC0ZB9NUNyDg6ZGM+aL9tUiPp1jnhX
	 ly8byppWOfScDnZa74/Fmj3KpAE7P1mYAf3TBnaLZ00cJs3cr5yZKkMW1a769zuiV9
	 0R4IQr/bCbSG8C7xqQQcD8CE2SRxOYMNO0us+i2wKpJCzQD+XSfoYc8JN804IzKM6s
	 omGuyj2/Dzb2Flg1nrJFwg77SwI0ia3z8BAPeObpeaQpbFQIhhCzhazKlG3U+e6So1
	 2aPcE47b9wkgg==
Message-ID: <sashiko-outbox-239771@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v2 0/3] RDMA/mlx5: Support pinned revocable
 dma-buf import
Reply-To: sashiko-reviews@lists.linux.dev
To: "Edward Srouji" <edwards@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261129-mlx5-pinned-revocable-dmabuf-v2-0-830a412a3369@nvidia.com>
References: <20261129-mlx5-pinned-revocable-dmabuf-v2-0-830a412a3369@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 15:45:08 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("RDMA/mlx5: Try pinned revocable dmabuf import by def..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129-mlx5-pinne=
d-revocable-dmabuf-v2-0-830a412a3369@nvidia.com
