Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795976517;
	b=uNxPpTL/Nd7qX++6kUL/5slAKcTqZwqUSswiVeZVC4z1EwXsj179NywZWv3WHG5isUAf
	 7rHUDfeXJI+Tl1m8wIWLKBF81LpuN44ta8LcIUqE3/LI0SN7+YjWlACyaNm1XEeox3rwK
	 T2KCEPG/MnRI8H5LP7afXpGilLgfuk8cAYiATOWF76+6CD++KSD8aWDGBlhw/wqMHdTOy
	 hqD4xbab9wER0sQRCBHWxunZmluYxTHFLNrQiBuR+GHNFChAMhn60srYe/6009PmFab19
	 L9grqzLUIxxYNdpxh7cSRbbtwSjFg83mRBBfASNSLPhNDAFBccvFnd/KU6nGguU6nBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795976517;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Y/ZjmWHBEaJqKiF2MzktulX5wnVpLsRPPah4GYhkVPM=;
	b=NNdC9e9DmKqLw5MO/aKOl5O0EMmYYkakGwwWhddoFJLPRHtz139xET4AldalRldVuDvi
	 fhWLLspnDVUftxQGMSSfxuehuUnUKAxH0LsqfGG2pHxkM3UpbE/ulKBSM4k7+t4GwC7dk
	 DgScR0ZcejNr/Emkrn54GtX1dn+B4xbm6wYii0uFj3B+7OWyDz48+DQoETR3n8ycEr0P3
	 WZVEdgAH1R4lz3m5cRZpWlNM0DjDMRl8D9OhJaGEzDt2j3/Jef4lniGuP7ZMhsXePLEz+
	 NLE2jTKYqO7f6fFP9JBySpZ39czcY3VVjqZUEnBoMKJxrQPpABTJTxeqoTIbzfCH0BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dcU/iAFj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE7D606A329
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 18:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcU/iAFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 774931F00897;
	Sun, 29 Nov 2026 18:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795976517;
	bh=Y/ZjmWHBEaJqKiF2MzktulX5wnVpLsRPPah4GYhkVPM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dcU/iAFjpvJB9zsu8aEfi4FWRtQ/BEOBl5V/SVvcQgLKELsRc81v6mT5578Rkf5Ii
	 x0o278oS8+HAU6RADl01bFUT7unGw2yb4kRIxilKG0/kTRFpPgoY8P2vgtw3gj6Hbw
	 WSv8CdiUrUTqChyBJVxp53ETcxWxG4FejeREnKR75v432x7zhk/EysKxJa2++SqMyy
	 uqfpMPxyfEV284JX9lX1RKTMX4jiq1HYBqqq1NOCHs+jZYTxr/tl1BdxpDGlTryeQz
	 lIm0WUGWm9RZfzkC5UQLJknNAClAx2tmG8yU9UnGgRVLnQpDilcwyXc5jYHlcajKYS
	 n4DUKPnMYqPTQ==
Message-ID: <sashiko-outbox-239899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for-next 0/4] RDMA/bnxt_re: CQ and QP updates for app
 allocated queues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Selvin Xavier" <selvin.xavier@broadcom.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261129232105.358484-1-selvin.xavier@broadcom.com>
References: <20261129232105.358484-1-selvin.xavier@broadcom.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 18:21:57 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 1-3: no issues found.
- Patch 4 ("RDMA/bnxt_re: Allow user library to request STATIC W..."): 2
  potential issues (1 High, 1 Medium)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129232105.3584=
84-1-selvin.xavier@broadcom.com
