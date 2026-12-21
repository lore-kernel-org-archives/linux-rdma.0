Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880148;
	b=I74vzZlspWJjvaYUjduo9+turUuhTDxyQ2DkcXjODIITC71W9efNEeIEZlhxPNV3S4Qx
	 RFhzxMqpUa6I1DC9tgTEuzvxpvRWRcY09uSEnpmEggs2x0PNkUTO67a0oeYJq8Xxyq8Il
	 TN7xdwVc+7oT7nu6Rs/eHdlb+0rBwUG9l1wcxabxgMYlYhsWseyDmSDomHNvpYK36u95/
	 SoMU0xn/X8IB2TO3+iC2juGpvYnL2CxcwT8MDT3XFWUGLXG357p3R69KDF+qcSalqpn/D
	 Z6lvNPF/vj337rIa3VFjq8HoFX0uxhUTFomGkmIrYpEg3GBRtXWvczMZLxGw1t28uRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880148;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0zt1jya2197cya/x2Tv/WrZz/Jea/u9RQUaGddR4mA8=;
	b=kHjRaYmixPco+0kPnSB4QKFZk3rrd9ZJh5TeLuD2iUQMi7XlwJX6E29xUIj52lCFJwjd
	 WCijBx7G3aKO4YDY3ul99+BkrDCQ0BIB03cFdGGO7lVUbtnaCKVkbnYEv6OdUuTtsjoeK
	 W1+nGsIwxHX0ggu2KAx4z6oje/pqD1bZag0wjTIibxsK5D1Vr74ISFR8+i0OCyxrGZBmP
	 c8RJtT6LUOvrCTlM12ytIVDjWZwFwNkdIEWv6xqUBrhsBQRrp9jOPCW4Ksft0W1X6rD3F
	 msGJvhVq8o1xSYhS8d3Q9Zga+Trxb0Jka9q6wHMgMR1+K9+mo7YNYFLL1wuYp6M2/NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lp06HbmF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA95606A644
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 19:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lp06HbmF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E9241F000DD;
	Mon, 21 Dec 2026 19:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797880147;
	bh=0zt1jya2197cya/x2Tv/WrZz/Jea/u9RQUaGddR4mA8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lp06HbmFRXFxP/SSN0LNdoaSUUUTrxcTugtGWvbU18shbhkklbBKqoqpHZQCnWtBv
	 SSan/7RtCCHgCrv2Vy+xX+t9tz67xCoAw+RK+sAynFNNhmjIyuNBTrdB0epXP/5ij6
	 X8FfYp5vyaFIGYJweQfnCyDSXQoX2atHq1s7ou0xsbvq+Q/xV3hY59pd+d0Hxw1Fxd
	 /oJDeFj1Vh+K3+rhh4G7rnlVKPd1m3VAbHxALRBdwpxPJMgHbWiREty6rjzEiJ+Cms
	 h/5ejlsI1PU98Hx3/vPJm9cqwbqiWjIx93T8d33Mc9iIo47/E6kQwv+AiijCr9iI1t
	 +vmpw8eHh5L/w==
Message-ID: <sashiko-outbox-282727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] RDMA/multicast: Fix rb-tree corruption
 on MGID reassignment in join_handler
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221171316.1184659-722-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-722-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:09:07 +0000

> From: Li RongQing <lirongqing@baidu.com>
>=20
> [ Upstream commit d1fa82ef992bc18850d27bc0bdc7a5cd0821d7b3 ]
>=20
> When the SA assigns a wildcard (mgid0) join a concrete MGID that already
> has a group in the port table, join_handler() erases the group from the
> tree and calls mcast_insert() with allow_duplicates=3Dfalse.  mcast_inser=
t()
> then finds the existing group and returns it without re-inserting, but
> join_handler() discards the return value, leaving the group erased yet
> still alive.
>=20
> When the orphaned group's refcount later drops to zero, release_group()
> calls rb_erase() on the node that is no longer in the tree, corrupting
> the rb-tree (a stale parent pointer causes a valid subtree link to be
> overwritten with NULL).
>=20
> Clear the node with RB_CLEAR_NODE() after the erase in join_handler() so
> release_group() can detect via RB_EMPTY_NODE() that it is already out of
> the tree and skip the second erase.  A successful re-insert by
> mcast_insert() restores the in-tree state via rb_link_node().
>=20
> Signed-off-by: Li RongQing <lirongqing@baidu.com>
> Link: https://patch.msgid.link/20260917052012.2181-1-lirongqing@baidu.com
> Signed-off-by: Leon Romanovsky <leon@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-722-sashal@kernel.org?part=3D1
