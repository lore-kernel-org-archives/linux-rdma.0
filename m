Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458213;
	b=xsZ7bNoKRmOywuCAEZrTJMHA+ESCNoGiwK3/XruqJ6fhhJ56YiARnFzWtHe2juWpAUMg
	 oz0j7y1fojIHaC77rszdTD1UveB+++vWXF6aBqDfZ9AILQJgbz/pzGl7cWvWrMUghHO/X
	 ybnZWtj+FX14Upke0GB4H2ntcyI7qIBW/uOtJVRl1ss9puHVl7KwBo6bGG7pfu1uz60p2
	 KOyGRfO+03ZII826SmU/yIkStXdpN6D6Xz5zkpT3zIQtlpeYTYa3Rq2nUhe9cJ1LWUiMB
	 qcrGOif0bEq3eT/Re1Y2aguZ0j8oVRpihTZ7zBxeuVgcVloOkveLxyKrUQ+2kKj5NLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3MwNWPuORuYyk47OLWmN1WY0wGAdTDeOJa0cdy4aw6s=;
	b=z9W/ER8tkUOKWe1vjRxBg40uIIFvRINfF3v308zJgeTPgJR89tO7eipTzVGvt1M0JwDI
	 NXUYndOIbait2+27sA84kdMp/uL5cvWxWcuL192AcjkUskTFNXE/dxhlw4sYN4G1rwnF1
	 XmrqlfgBgg25ripfnCkRyrgM0WOyoirrXlzjCvGit0B0wrBSz0QgZQGPmGaI5327cAhvU
	 zt5jEmDdQv0RHAIMg6Fodb4XNEMljD2ubFYOS5AOtVWrLj+H6n48ZzTjlJREicx17QcbT
	 RYbIX8xG7KgzTXKOw6S343S4gIATd+ejFMUy+06O8bgTFd8G8C0+HsmjriBJDtW/dmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DuebwvkK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FAB606A682
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 11:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DuebwvkK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C25D1F000D9;
	Mon, 28 Dec 2026 11:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798458213;
	bh=3MwNWPuORuYyk47OLWmN1WY0wGAdTDeOJa0cdy4aw6s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DuebwvkKVduFRFAZ8V+A+L24y3T8J2Q4yZQjgtcocHN6MrS8KDk9Qcsg1mt9Iufco
	 H77xzAkYxSad4ExNUkgFI5WZe+zhlNA9Q2URDfztkABsLuymMfVphPpJa3MKE2Ylk4
	 IRvRlLEtaN5/hd/68vYuDpuMRYeKTLCe2gMNzE5JliIVckIuY9OBERpU1LoxIKh5+b
	 /x+xQ+2PD7QphXByQsNGyiMn5+ssj0G1ZPA6nMjdlyYYGWdxMFjz1CPYVf4XM2Vdfb
	 KXkNjQkgOAT8Ie/I1BsA7UAa1KA3EC2jwuKpiJteKGn2g51oY4EZbx3MNhYsV2Bdli
	 5n5w4c1O+EYaw==
Message-ID: <sashiko-outbox-290329@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] IB/mad: Wait for agent_send_response() before
 freeing the agents
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261228113410.254235-1-omermetekaya0@gmail.com>
References: <20261228113410.254235-1-omermetekaya0@gmail.com>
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
Date: Mon, 28 Dec 2026 11:43:32 +0000

> agent_send_response() looks up the agent port and then uses it without a
> reference, sleeping in ib_create_ah_from_wc() in between.
> ib_agent_port_close() can unregister and free the agents in that time.
>=20
> Take a reference on the agent port during the lookup and wait for it to be
> dropped before unregistering the agents.
>=20
> Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228113410.2542=
35-1-omermetekaya0@gmail.com?part=3D1
