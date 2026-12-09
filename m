Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800921;
	b=brqgtSdcRL7NeSSrja+Lgkc8wGPg5wRtKVyTK+5rJLrMOD2Z5HaWqomi21Atu7OBb9fN
	 uaSsbqERa3+DBrziWhfaIKxQ6gmdz26BIvF3wE2Px/Oqc6ynno0qX8/fs2Xwbh1srSiYL
	 71HcJOA/95UpxbVXNCvV85fvqWIy0cf69bV1nmtNLTH056SUYDtKMi5l9/LwHMMHLfir2
	 HG4IdLwXfEllTA3ZjOTBhGvxKkktHmDAExhtjr+ATkhdWGQxPexNKqK3ar1HIcpcMcWmc
	 QE5zdUlars5OCpIoMq4SHI3MpY3ucc9qzoydb4CgAdvAoK5FFr/Rrx2yNbGvuiBfTpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4t642RkIpxQ3KSwWBu79M7+hzvB6Ts7OtKl8HtQCL5I=;
	b=auFuLONmudeAH36lNjkGLY4gkn9Op628YWLmRaBKzyyIVnSYQ4k1yzXy1qd+aOjWVQyW
	 r0xVlR89kXkpPyoyojQ+Yz3buAK1ZoAkPPtdEf+Qu6TDM+dvos89T7VpA6wiIVQoLeA7d
	 mp6w/t3k3JFSooGC1X/7LkQPradMT2k202uZO0V2+jvPeLfYNkizL5WOIqukikRztkTLg
	 M+1VMR7EZqU7UJl9uSqvHIz0TOw4VVfzAtsCRqXw/xuWOdtXZ7tZcC36VS6pOrBtOcQGD
	 U2MrhDpcR02q/tO6bg9z1dbrI/UVoSF1mDm2pOWORDa9nt4TIAcLlaNTDF/hxOEnh3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3VVyQ5G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66185606A330
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 07:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3VVyQ5G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E47C71F00A17;
	Wed,  9 Dec 2026 07:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800921;
	bh=4t642RkIpxQ3KSwWBu79M7+hzvB6Ts7OtKl8HtQCL5I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=L3VVyQ5G/TrYl/0EM0u9640AVMLancyngCA1Mu6x6HHoZijM6mQrFAI9NOQotFMmR
	 TPnE1ARIcuTZLQMQiLtwCCqk2zKT8uzcABclW01+R+Ut9gfBd5e90ilF+G7vGT3CZd
	 pzldlZqxcSSafYWCiPAgdQsnxSDTlGuzu+XbQkkMDGsi29HrUpM3QTfv4M+j7JZVRf
	 jnEcqGlscGk+ga4Y91alcZ5gwgdRvKmoNX2K4nfk0SrHtYGituvphWyph1FQ019LD/
	 VIwq1hIKVuoGbWBcH9OIP0qNnMgF3GKYXJEqnp7pLifHu2zcmlY5Edep++ud3dFxmn
	 il64c2FWIwezg==
Message-ID: <sashiko-outbox-258215@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3] net: mana: Add CQE polling as first level
 TX timeout recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sahil Chandna" <sahilchandna@linux.microsoft.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261209071129.681698-1-sahilchandna@linux.microsoft.com>
References: <20261209071129.681698-1-sahilchandna@linux.microsoft.com>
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
Date: Wed, 09 Dec 2026 07:22:00 +0000

> The current mana_tx_timeout() handler unconditionally schedules a full
> port queue reset (detach/attach) whenever the TX watchdog fires. This is
> unnecessary for transient stall scenarios which can occur when the TX
> completions are already in the TX CQ and only the notification for that
> CQ did not reach the driver, for example because the CQ was not
> re-armed.
>=20
> Implement a graduated recovery approach: on a queue's first TX timeout
> (or when its previous timeout was more than 2 * watchdog_timeo ago, 30
> seconds for MANA), schedule NAPI on the stalled queue's TX CQ. This
> triggers mana_poll_tx_cq() through the normal NAPI path, processing any
> pending completions and recovering the queue without a queue reset.
> However, the polling drains TX CQ once but does not recover lost MSI-X
> on parent EQ.
>=20
> If any subsequent TX timeout fires on the queue within 2 * watchdog_timeo
> of the previous one, or in case multiple queues are stalled, or without a=
ny
> new TX CQ interrupt since the last timeout, escalate to existing port-lev=
el
> detach/attach reset, as the CQE poll did not recover the queue.
>=20
> Add a tx_timeout_cqe_poll ethtool counter for the number of CQ polls.
>=20
> Co-developed-by: Dipayaan Roy <dipayanroy@linux.microsoft.com>
> Signed-off-by: Dipayaan Roy <dipayanroy@linux.microsoft.com>
> Signed-off-by: Sahil Chandna <sahilchandna@linux.microsoft.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209071129.6816=
98-1-sahilchandna@linux.microsoft.com?part=3D1
